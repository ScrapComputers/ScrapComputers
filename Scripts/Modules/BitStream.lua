sm.scrapcomputers.bitstream = {}

---@return BitStream
function sm.scrapcomputers.bitstream.new(data)
    local self = {}
    for k, v in pairs(sm.scrapcomputers.bitstream) do
        self[k] = v
    end

    self.data = {}

    if data then
        for char in data:gmatch(".") do
            table.insert(self.data, string.byte(char))
        end
    end

    self.bitPos = 0

    return self
end

function sm.scrapcomputers.bitstream:writeBits(value, numBits)
    for i = numBits - 1, 0, -1 do
        local byteIndex = math.floor(self.bitPos / 8) + 1
        local bitOffset = self.bitPos % 8
        local bitToWrite = math.floor(value / 2^i) % 2

        self.data[byteIndex] = self.data[byteIndex] or 0
        self.data[byteIndex] = bit.bor(self.data[byteIndex], bit.lshift(bitToWrite, 7 - bitOffset))

        self.bitPos = self.bitPos + 1
    end
end

function sm.scrapcomputers.bitstream:readBits(numBits)
    local value = 0
    for i = numBits - 1, 0, -1 do
        local byteIndex = math.floor(self.bitPos / 8) + 1
        local bitOffset = self.bitPos % 8
        local bitValue = bit.band(bit.rshift(self.data[byteIndex], 7 - bitOffset), 1)

        value = value + bitValue * 2^i
        self.bitPos = self.bitPos + 1
    end
    return value
end


-- Writing an unsigned integer
function sm.scrapcomputers.bitstream:writeUIntBE(value, numBits)
    local numBytes = math.floor(numBits / 8)
    for i = 0, numBytes - 1 do
        local shift = (numBytes - i - 1) * 8
        self:writeByte(math.floor(value / 2^shift) % 256)
    end
end

function sm.scrapcomputers.bitstream:writeUIntLE(value, numBits)
    local numBytes = math.floor(numBits / 8)
    for i = 0, numBytes - 1 do
        local shift = i * 8
        self:writeByte(math.floor(value / 2^shift) % 256)
    end
end

-- Reading an unsigned integer
function sm.scrapcomputers.bitstream:readUIntBE(numBits)
    local value = 0
    local numBytes = math.floor(numBits / 8)
    for i = 0, numBytes - 1 do
        value = value * 256 + self:readByte()
    end
    return value
end

function sm.scrapcomputers.bitstream:readUIntLE(numBits)
    local value = 0
    local numBytes = math.floor(numBits / 8)
    for i = 0, numBytes - 1 do
        value = value + self:readByte() * 2^(i * 8)
    end
    return value
end

-- Writing a signed integer
function sm.scrapcomputers.bitstream:writeIntBE(value, numBits)
    if value < 0 then value = value + 2^numBits end
    self:writeUIntBE(value, numBits)
end

function sm.scrapcomputers.bitstream:writeIntLE(value, numBits)
    if value < 0 then value = value + 2^numBits end
    self:writeUIntLE(value, numBits)
end

-- Reading a signed integer
function sm.scrapcomputers.bitstream:readIntBE(numBits)
    local value = self:readUIntBE(numBits)
    if value >= 2^(numBits - 1) then value = value - 2^numBits end
    return value
end

function sm.scrapcomputers.bitstream:readIntLE(numBits)
    local value = self:readUIntLE(numBits)
    if value >= 2^(numBits - 1) then value = value - 2^numBits end
    return value
end

function sm.scrapcomputers.bitstream:writeByte(value)
    self:writeBits(value, 8)
end

function sm.scrapcomputers.bitstream:readByte()
    return self:readBits(8)
end

function sm.scrapcomputers.bitstream:writeBytes(bytes)
    for i = 1, #bytes do
        self:writeByte(bytes:byte(i))
    end
end

function sm.scrapcomputers.bitstream:readBytes(numBytes)
    local bytes = {}
    for i = 1, numBytes do
        table.insert(bytes, string.char(self:readByte()))
    end
    return table.concat(bytes)
end

-- IEEE 754 binary32
local function floatToBytes(value)
    local bits

    if value ~= value then
        bits = 0x7FC00000
    else
        local sign = (value < 0 or (value == 0 and 1 / value < 0)) and 1 or 0
        value = math.abs(value)

        local exponent, mantissa

        if value == math.huge then
            exponent, mantissa = 255, 0
        elseif value == 0 then
            exponent, mantissa = 0, 0
        else
            local m, e = math.frexp(value)
            exponent = e + 126

            if exponent <= 0 then
                -- Denormal
                exponent = 0
                mantissa = math.floor(math.ldexp(value, 149) + 0.5)
            else
                mantissa = math.floor((m * 2 - 1) * 2^23 + 0.5)
            end
        end

        -- A mantissa that rounded up to 2^23 carries into the exponent, which is correct (including overflow to infinity)
        bits = sign * 2^31 + exponent * 2^23 + mantissa
    end

    return math.floor(bits / 2^24), math.floor(bits / 2^16) % 256, math.floor(bits / 2^8) % 256, bits % 256
end

local function bytesToFloat(b1, b2, b3, b4)
    local sign = b1 >= 128 and -1 or 1
    local exponent = (b1 % 128) * 2 + math.floor(b2 / 128)
    local mantissa = (b2 % 128) * 65536 + b3 * 256 + b4

    if exponent == 255 then
        if mantissa == 0 then return sign * math.huge end
        return 0 / 0
    elseif exponent == 0 then
        return sign * math.ldexp(mantissa, -149)
    end

    return sign * math.ldexp(mantissa + 2^23, exponent - 150)
end

function sm.scrapcomputers.bitstream:writeFloatBE(value)
    local b1, b2, b3, b4 = floatToBytes(value)
    self:writeByte(b1)
    self:writeByte(b2)
    self:writeByte(b3)
    self:writeByte(b4)
end

function sm.scrapcomputers.bitstream:writeFloatLE(value)
    local b1, b2, b3, b4 = floatToBytes(value)
    self:writeByte(b4)
    self:writeByte(b3)
    self:writeByte(b2)
    self:writeByte(b1)
end

function sm.scrapcomputers.bitstream:readFloatBE()
    local b1 = self:readByte()
    local b2 = self:readByte()
    local b3 = self:readByte()
    local b4 = self:readByte()
    return bytesToFloat(b1, b2, b3, b4)
end

function sm.scrapcomputers.bitstream:readFloatLE()
    local b4 = self:readByte()
    local b3 = self:readByte()
    local b2 = self:readByte()
    local b1 = self:readByte()
    return bytesToFloat(b1, b2, b3, b4)
end

function sm.scrapcomputers.bitstream:writeUIntVBE(value)
    local bytes = {}
    repeat
        local byte = bit.band(value, 0x7F)
        value = bit.rshift(value, 7)
        if #bytes > 0 then
            byte = bit.bor(byte, 0x80)
        end
        table.insert(bytes, 1, byte) -- insert at front for big-endian
    until value == 0

    for _, b in ipairs(bytes) do
        self:writeByte(b)
    end
end

function sm.scrapcomputers.bitstream:writeUIntVLE(value)
    repeat
        local byte = bit.band(value, 0x7F)
        value = bit.rshift(value, 7)
        if value > 0 then
            byte = bit.bor(byte, 0x80)
        end
        self:writeByte(byte)
    until value == 0
end

function sm.scrapcomputers.bitstream:readUIntVLE()
    local result = 0
    local shift = 0
    local byte
    repeat
        byte = self:readByte()
        result = result + bit.band(byte, 0x7F) * 2^shift
        shift = shift + 7
    until bit.band(byte, 0x80) == 0
    return result
end

function sm.scrapcomputers.bitstream:readUIntVBE()
    local bytes = {}
    local byte
    repeat
        byte = self:readByte()
        table.insert(bytes, byte)
    until bit.band(byte, 0x80) == 0

    local result = 0
    local shift = 0
    for i = #bytes, 1, -1 do
        local b = bit.band(bytes[i], 0x7F)
        result = result + b * 2^shift
        shift = shift + 7
    end
    return result
end

function sm.scrapcomputers.bitstream:readIntVBE()
    local zz = self:readUIntVBE()
    return bit.bxor(bit.rshift(zz, 1), -bit.band(zz, 1))
end

function sm.scrapcomputers.bitstream:readIntVLE()
    local zz = self:readUIntVLE()
    return bit.bxor(bit.rshift(zz, 1), -bit.band(zz, 1))
end

-- ZigZag encode and write VLE
function sm.scrapcomputers.bitstream:writeIntVLE(value)
    local zz = bit.bxor(bit.lshift(value, 1), bit.arshift(value, 31))
    self:writeUIntVLE(zz)
end

-- ZigZag encode and write VBE
function sm.scrapcomputers.bitstream:writeIntVBE(value)
    local zz = bit.bxor(bit.lshift(value, 1), bit.arshift(value, 31))
    self:writeUIntVBE(zz)
end

-- IEEE 754 binary64
local function doubleToBytes(value)
    if value ~= value then
        return 0x7F, 0xF8, 0, 0, 0, 0, 0, 0
    end

    local sign = (value < 0 or (value == 0 and 1 / value < 0)) and 1 or 0
    value = math.abs(value)

    local exponent, mantissa

    if value == math.huge then
        exponent, mantissa = 2047, 0
    elseif value == 0 then
        exponent, mantissa = 0, 0
    else
        local m, e = math.frexp(value)
        exponent = e + 1022

        if exponent <= 0 then
            -- Denormal
            exponent = 0
            mantissa = math.ldexp(value, 1074)
        else
            mantissa = (m * 2 - 1) * 2^52
        end
    end

    local hiMant = math.floor(mantissa / 2^32)
    local loMant = mantissa - hiMant * 2^32

    return
        sign * 128 + math.floor(exponent / 16),
        (exponent % 16) * 16 + math.floor(hiMant / 65536),
        math.floor(hiMant / 256) % 256,
        hiMant % 256,
        math.floor(loMant / 2^24),
        math.floor(loMant / 65536) % 256,
        math.floor(loMant / 256) % 256,
        loMant % 256
end

local function bytesToDouble(b1, b2, b3, b4, b5, b6, b7, b8)
    local sign = b1 >= 128 and -1 or 1
    local exponent = (b1 % 128) * 16 + math.floor(b2 / 16)
    local hiMant = (b2 % 16) * 65536 + b3 * 256 + b4
    local loMant = b5 * 2^24 + b6 * 65536 + b7 * 256 + b8
    local mantissa = hiMant * 2^32 + loMant

    if exponent == 2047 then
        if mantissa == 0 then return sign * math.huge end
        return 0 / 0
    elseif exponent == 0 then
        return sign * math.ldexp(mantissa, -1074)
    end

    return sign * math.ldexp(mantissa + 2^52, exponent - 1075)
end

function sm.scrapcomputers.bitstream:writeDoubleBE(value)
    local b1, b2, b3, b4, b5, b6, b7, b8 = doubleToBytes(value)
    self:writeByte(b1)
    self:writeByte(b2)
    self:writeByte(b3)
    self:writeByte(b4)
    self:writeByte(b5)
    self:writeByte(b6)
    self:writeByte(b7)
    self:writeByte(b8)
end

function sm.scrapcomputers.bitstream:writeDoubleLE(value)
    local b1, b2, b3, b4, b5, b6, b7, b8 = doubleToBytes(value)
    self:writeByte(b8)
    self:writeByte(b7)
    self:writeByte(b6)
    self:writeByte(b5)
    self:writeByte(b4)
    self:writeByte(b3)
    self:writeByte(b2)
    self:writeByte(b1)
end

function sm.scrapcomputers.bitstream:readDoubleBE()
    local b1 = self:readByte()
    local b2 = self:readByte()
    local b3 = self:readByte()
    local b4 = self:readByte()
    local b5 = self:readByte()
    local b6 = self:readByte()
    local b7 = self:readByte()
    local b8 = self:readByte()
    return bytesToDouble(b1, b2, b3, b4, b5, b6, b7, b8)
end

function sm.scrapcomputers.bitstream:readDoubleLE()
    local b8 = self:readByte()
    local b7 = self:readByte()
    local b6 = self:readByte()
    local b5 = self:readByte()
    local b4 = self:readByte()
    local b3 = self:readByte()
    local b2 = self:readByte()
    local b1 = self:readByte()
    return bytesToDouble(b1, b2, b3, b4, b5, b6, b7, b8)
end

function sm.scrapcomputers.bitstream:reset()
    self.data = {}
    self.bitPos = 0
end

function sm.scrapcomputers.bitstream:align()
    local bitOffset = self.bitPos % 8

    if bitOffset > 0 then
        local bitsToAlign = 8 - bitOffset
        self.bitPos = self.bitPos + bitsToAlign
    end
end

function sm.scrapcomputers.bitstream:tostring()
    local output = {}
    for _, byte in ipairs(self.data) do
        table.insert(output, string.char(byte))
    end
    return table.concat(output)
end

function sm.scrapcomputers.bitstream:skipBits(bits)
    self.bitPos = self.bitPos + bits
end