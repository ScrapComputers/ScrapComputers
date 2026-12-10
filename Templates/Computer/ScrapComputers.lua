---ScrapComputers Syntax Highlighting File (This is called a Definition File)
---This is used so you can have some syntax highlighting making coding easier!

---@meta
---@diagnostic disable

------------------------------------------------------------------------------------------------------------------------------
---  ██████╗ ██████╗ ███████╗    ██████╗ ███████╗███████╗██╗███╗   ██╗███████╗██████╗                                      ---
---  ██╔══██╗██╔══██╗██╔════╝    ██╔══██╗██╔════╝██╔════╝██║████╗  ██║██╔════╝██╔══██╗                                     ---
---  ██████╔╝██████╔╝█████╗█████╗██║  ██║█████╗  █████╗  ██║██╔██╗ ██║█████╗  ██║  ██║                                     ---
---  ██╔═══╝ ██╔══██╗██╔══╝╚════╝██║  ██║██╔══╝  ██╔══╝  ██║██║╚██╗██║██╔══╝  ██║  ██║                                     ---
---  ██║     ██║  ██║███████╗    ██████╔╝███████╗██║     ██║██║ ╚████║███████╗██████╔╝                                     ---
---  ╚═╝     ╚═╝  ╚═╝╚══════╝    ╚═════╝ ╚══════╝╚═╝     ╚═╝╚═╝  ╚═══╝╚══════╝╚═════╝                                      ---
---                                                                                                                        ---
---  ███████╗███████╗██╗██╗     ██████╗ ███████╗       ██╗        ██████╗██╗      █████╗ ███████╗███████╗███████╗███████╗  ---
---  ██╔════╝██╔════╝██║██║     ██╔══██╗██╔════╝       ██║       ██╔════╝██║     ██╔══██╗██╔════╝██╔════╝██╔════╝██╔════╝  ---
---  █████╗  █████╗  ██║██║     ██║  ██║███████╗    ████████╗    ██║     ██║     ███████║███████╗███████╗█████╗  ███████╗  ---
---  ██╔══╝  ██╔══╝  ██║██║     ██║  ██║╚════██║    ██╔═██╔═╝    ██║     ██║     ██╔══██║╚════██║╚════██║██╔══╝  ╚════██║  ---
---  ██║     ███████╗██║███████╗██████╔╝███████║    ██████║      ╚██████╗███████╗██║  ██║███████║███████║███████╗███████║  ---
---  ╚═╝     ╚══════╝╚═╝╚══════╝╚═════╝ ╚══════╝    ╚═════╝       ╚═════╝╚══════╝╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝╚══════╝  ---
---                                                                                                                        ---
------------------------------------------------------------------------------------------------------------------------------

-- DISPLAY --

---@class TouchData The touch data of a player interacting with the display.
---@field x integer The x-coordinate of the touch.
---@field y integer The y-coordinate of the touch.
---@field state integer The state of the touch: 1 for pressed, 2 for held, 3 for released.
---@field pressType integer The key used to touch: 1 for interact, 2 for tinker.
---@field name string The name of the player touching the display.

---@alias TouchTable table<string, TouchData> The touch data of every player currently touching the display. The key is the player's name.

---@class PixelTableField A pixel in a pixel table.
---@field x number The x-coordinate (rounded to the nearest integer)
---@field y number The y-coordinate (rounded to the nearest integer)
---@field color MultiColorType The color of the pixel

---@alias PointTable number[] A flat list of 2D points: { x1, y1, x2, y2, ... }. At most 64 numbers (32 points), and the length must be even.

---@alias PixelTable PixelTableField[] Pixel tables contain pixel information used to draw on the display.
---@alias MultiColorType Color|string|integer|nil A Color, a 6-digit hex string without "#" (e.g. "ff0000"), a 0xRRGGBB integer, or nil (black).
---@alias MultiColorTypeNonNil Color|string|integer A Color, a 6-digit hex string without "#" (e.g. "ff0000") or a 0xRRGGBB integer.

-- GPS --

---@class GPSData Data measured by a GPS.
---@field worldPosition Vec3 The world position. In survival this has a random drift of up to 5 meters per axis.
---@field worldRotation Quat The world rotation
---@field localPosition Vec3 The position relative to the body the GPS is placed on
---@field localRotation Quat The rotation relative to the body the GPS is placed on
---@field bearing number The compass heading of the forward direction in degrees (0-360). 0 is the world +Y axis, increasing clockwise (90 is +X)
---@field velocity Vec3 The velocity in m/s
---@field speed number The speed (length of velocity) in m/s
---@field forwardVelocity number The velocity along the GPS's forward direction
---@field horizontalVelocity number The velocity along the GPS's right direction
---@field verticalVelocity number The velocity along the GPS's up direction
---@field angularVelocity Vec3 The angular velocity of the body in rad/s
---@field rpm number The rotation speed around the GPS's up axis in revolutions per minute
---@field acceleration Vec3 The acceleration in m/s², measured over the last tick
---@field forwardAcceleration number The acceleration along the GPS's forward direction
---@field horizontalAcceleration number The acceleration along the GPS's right direction
---@field verticalAcceleration number The acceleration along the GPS's up direction
---@field degreeRotation Vec3 The world rotation as Euler angles in degrees: x = pitch, y = roll, z = yaw

-- RADAR --

---@class RadarTarget A target detected by a radar.
---@field position Vec3 The world position of the target (the center of mass for creations).
---@field velocity Vec3 The velocity of the target.
---@field mass number The mass of the target (all bodies combined for creations).
---@field isDynamic boolean False if any body of the creation is static. Always true for units.
---@field surfaceArea number The surface area of the target as seen by the radar (gets smaller with distance).
---@field type "creation"|"unit" The type of target. Players and creatures are "unit".
---@field id integer The creation ID for creations, or the unit/player ID for units.

-- SEATCONTROLLER --

---@class JointData Contains data about a joint connected to the seat.
---@field leftSpeed number The steering speed to the left.
---@field rightSpeed number The steering speed to the right.
---@field leftLimit number The steering angle limit to the left.
---@field rightLimit number The steering angle limit to the right.
---@field bearingLock boolean True if the joint is locked, false if it is unlocked.
---@field isReversed boolean Whether the joint's steering direction is reversed.
---@field bearingType "bearing"|"spring" The type of joint. "spring" is a spring bearing (suspension).

---@class SeatData Contains data about a connected seat.
---@field wsPower number The W/S input. 1 = forwards, 0 = none, -1 = backwards.
---@field adPower number The A/D input. 1 = left, 0 = none, -1 = right.
---@field sprint boolean Whether the seated character is holding the sprint key.
---@field characterName string? The name of the seated player, or nil if the seat is empty.

---@class CameraData Contains data about the camera of the player sitting in the seat. Empty until a player has sat in the seat; keeps the last values after the player leaves.
---@field position Vec3 The world position of the camera.
---@field rotation Quat The world rotation of the camera.
---@field direction Vec3 The direction the camera is looking in.
---@field fov number The field of view of the camera, in degrees.

-- LASER --

---@class LaserData Data received from a laser.
---@field directionWorld Vec3 The direction of the ray, in world space.
---@field fraction       number How far along the ray the hit is, from 0 (start) to 1 (full distance).
---@field normalLocal    Vec3 The normal of the surface that was hit, relative to the target's rotation.
---@field normalWorld    Vec3 The normal of the surface that was hit, in world space.
---@field originWorld    Vec3 The start of the ray, in world space.
---@field pointLocal     Vec3 The point that was hit, relative to the target's position.
---@field pointWorld     Vec3 The point that was hit, in world space.
---@field type           string The physics type of what was hit.
---@field valid          boolean Whether the ray cast result is valid.
---@field color          Color? The color of the hit object, or nil if it has no color (e.g. terrain) or nothing was hit.

-- COLLISIONDETECTOR --

---@class CollisionEvent A collision event.
---@field other string The type of the object that collided with the component, as returned by type() (e.g. "Shape", "Character"). "nil" for the terrain.
---@field position Vec3 The world position where the collision happened.
---@field selfPointVelocity Vec3 The velocity of the component at the point of collision.
---@field otherPointVelocity Vec3 The velocity of the other object at the point of collision.
---@field normal Vec3 The collision normal between the component and the other object.

---@class MeleeEvent A melee event.
---@field position Vec3 The world position where the component was hit.
---@field attacker string The type of the attacker, as returned by type() (e.g. "Player").
---@field damage integer The damage of the melee attack.
---@field power number The physical impact of the hit.
---@field direction Vec3 The direction of the melee attack.
---@field normal Vec3 The surface normal at the point of impact.

-- AUDIO --

---@alias AudioEffectParameterList table<string, number> Audio parameters, where the key is the parameter name and the value is its value.

---@alias AudioParamIssueCode
---| "INDEX_NOT_NUMBER" # The parameter's key is not a string
---| "PARAMETER_DOESNT_EXIST" # The audio has no parameter with that name
---| "VALUE_NOT_NUMBER" # The parameter's value is not a number
---| "VALUE_TOO_HIGH" # The value is higher than the parameter's maximum
---| "VALUE_TOO_LOW" # The value is lower than the parameter's minimum

---@class AudioParamsIssues Contains information about issues with your audio parameters
---@field hasNoParamsUsableIssue boolean Whether parameters were given for an audio that has no usable parameters
---@field issues table<string, AudioParamIssueCode[]> The issue codes of every parameter that has issues, indexed by parameter name

---@class AudioParameter Information about an audio parameter.
---@field default number The default value of the parameter
---@field maximum number The maximum value of the parameter
---@field minimum number The minimum value of the parameter

-- FONT MANAGER --

---@class SCFont An SCFont (`SCF` for short, `ScrapComputers Font` in full) is a bitmap font where EVERY character has the same fixed width and height.
---@field fontWidth integer The width of every character in pixels
---@field fontHeight integer The height of every character in pixels
---@field characters string All characters the font supports
---@field errorChar string[] The glyph drawn for characters the font doesn't have (same format as a glyph in `charset`)
---@field charset table<string, string[]> The glyphs of all characters. Each glyph is a list of rows from top to bottom, where `#` is a filled pixel and `.` an empty one

-- ASCFONT MANAGER --

---@class ASCFont Represents a font with its metadata and glyphs
---@field metadata ASCFont.Metadata The metadata of the font
---@field glyphs table<string, ASCFont.Glyph> All glyphs of the font. The key is the character

---@class ASCFont.Metadata Metadata of the font, such as its names, ascender/descender values and bounding box
---@field names table<string, string> The names of the font (e.g. fullName, fontFamily, fontSubfamily, postScriptName, version, copyright)
---@field ascender number The height of the highest point of any character, in font units
---@field descender number The depth of the lowest point of any character, in font units
---@field underLinePosition number The vertical position where the underline is drawn
---@field underLineThickness number The thickness of the underline
---@field boundingBox ASCFont.BoundingBox The bounding box that contains every glyph of the font
---@field resolution number The number of font units per em (e.g. 2048). Glyph coordinates are divided by this and multiplied by the font size

---@class ASCFont.BoundingBox A bounding box defined by its minimum and maximum x and y coordinates, in font units
---@field xMin number The minimum x-coordinate
---@field xMax number The maximum x-coordinate
---@field yMin number The minimum y-coordinate
---@field yMax number The maximum y-coordinate

---@class ASCFont.Glyph A single glyph (character) of the font
---@field advanceWidth number How far to move to the right after drawing this glyph, in font units
---@field metrics ASCFont.Metrics The bounding box and left bearing of the glyph
---@field triangles ASCFont.Triangle[] The triangles that make up the shape of the glyph

---@class ASCFont.Metrics : ASCFont.BoundingBox The metrics of a glyph: its bounding box plus its left bearing
---@field leftBearing number The horizontal distance from the origin to the left edge of the glyph's bounding box

---@class ASCFont.Triangle A triangle of a glyph's shape; a list of its 3 vertices
---@field [1] ASCFont.Coordinate The first vertex
---@field [2] ASCFont.Coordinate The second vertex
---@field [3] ASCFont.Coordinate The third vertex

---@class ASCFont.Coordinate A 2D point in font units
---@field [1] number The x-coordinate
---@field [2] number The y-coordinate

-- CONFIG API --

---@class Configuration A configuration for ScrapComputers
---@field id string The ID of the config, in the format `[MOD_NAME].[COMPONENT_NAME].[CONFIG_NAME]`
---@field name string The name of the config. For built-in configs this is the placeholder "TRANSLATABLE_TEXT_ONLY" (translated in the GUI)
---@field description string The description of the config. For built-in configs this is a placeholder (translated in the GUI)
---@field selectedOption integer The index of the currently selected option in `options`
---@field hostOnly boolean If true, only the host can change this config
---@field options string[] The options the config can be set to

-- EXAMPLE MANAGER --

---@class Example Represents an example with a name and a script
---@field name string The name of the example
---@field script string The script in the example

-- LANGUAGE MANAGER --

---@class Language Represents a language from the language manager
---Each element inside it is a translation, where the index and value are strings.
---@field [string] string A table of translations where each element is a string translation

-- AES256 Module --

---@alias AES256Mode
---| 1 # sc.aes256.ECBMODE (Electronic Codebook)
---| 2 # sc.aes256.CBCMODE (Cipher Block Chaining, default)
---| 3 # sc.aes256.OFBMODE (Output Feedback)
---| 4 # sc.aes256.CFBMODE (Cipher Feedback)

---@alias AES256KeyLength
---| 16 # sc.aes256.AES128 (128-bit key, default)
---| 24 # sc.aes256.AES192 (192-bit key)
---| 32 # sc.aes256.AES256 (256-bit key)

-- OTHER --

---@alias MultiRotationType Vec3|Quat

------------------------------------------------------------------------------------------------------------------------------------
---                                                                                                                              ---
---   ██████╗ ██╗      ██████╗ ██████╗  █████╗ ██╗         ██╗   ██╗ █████╗ ██████╗ ██╗ █████╗ ██████╗ ██╗     ███████╗███████╗  ---
---  ██╔════╝ ██║     ██╔═══██╗██╔══██╗██╔══██╗██║         ██║   ██║██╔══██╗██╔══██╗██║██╔══██╗██╔══██╗██║     ██╔════╝██╔════╝  ---
---  ██║  ███╗██║     ██║   ██║██████╔╝███████║██║         ██║   ██║███████║██████╔╝██║███████║██████╔╝██║     █████╗  ███████╗  ---
---  ██║   ██║██║     ██║   ██║██╔══██╗██╔══██║██║         ╚██╗ ██╔╝██╔══██║██╔══██╗██║██╔══██║██╔══██╗██║     ██╔══╝  ╚════██║  ---
---  ╚██████╔╝███████╗╚██████╔╝██████╔╝██║  ██║███████╗     ╚████╔╝ ██║  ██║██║  ██║██║██║  ██║██████╔╝███████╗███████╗███████║  ---
---   ╚═════╝ ╚══════╝ ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝      ╚═══╝  ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝╚═╝  ╚═╝╚═════╝ ╚══════╝╚══════╝╚══════╝  ---
---                                                                                                                              ---
------------------------------------------------------------------------------------------------------------------------------------

---Prints a message to the chat of every player. Every argument is converted with `tostring` (tables show their contents) and joined with spaces.
---Literal `\n` and `\t` escape sequences in the text are turned into a newline and tab. Nothing is shown if printing is disabled in the computer's settings.
---@param ... any The values to print
function print(...) end

---Prints the values to the game's log/console (not the chat and not the computer's console), prefixed with `[SC]:`.
---Use `sc.console` to print to the computer's console.
---@param ... any The values to print
function debug(...) end

---Shows an alert message (text in the middle of the screen) to every player, or only to `player` if given.
---Nothing is shown if alerts are disabled in the computer's settings.
---@param message string The message to show
---@param duration number? How long the message is shown in seconds. Defaults to 5
---@param player Player? The player to show the alert to. UNSAFE ENV ONLY: errors with "Cannot use Player argument in safe-env!" in safe env
function alert(message, duration, player) end

---DEPRECATED: Will be removed in a future update. Does NOT pause your code; it only prints a deprecation warning to the computer's console.
---@deprecated
---@param ... any Ignored
function sleep(...) end

---Converts a value to a string! This function is modified by ScrapComputers to be more advanced.
---It allows you to convert tables to strings, for example.
---@param value any The value to convert to a string
---@return string str The converted string
function tostring(value) end

---Compiles Lua code (or bytecode) into a function that runs with the given environment.
---Loading bytecode only works when unsafe env is enabled in the world's configuration; otherwise it errors with "Cannot execute bytecode in safe env!".
---@param code string The code (or bytecode) to load
---@param env table The environment (global variables) the code can use
---@param bytecodeMode boolean? If true, `code` is treated as bytecode. Defaults to false
---@return function? func The loaded function, or nil if loading failed
---@return string message The compiled bytecode on success, or the error message on failure
function loadstring(code, env, bytecodeMode) end

---Runs another file from the computer's file system and returns what that file returns. The file shares the same environment (globals).
---The result is cached per file until the computer is reset. Relative paths are resolved from the folder of the calling file; paths starting with `/` are absolute.
---The file extension is NOT added automatically. Errors if the file doesn't exist or errors while running.
---@param path string The path to the file, e.g. "utils.lua"
---@return any result The value the file returned
function require(path) end

---Reimplementation of Lua's setmetatable.
---Unlike Lua's version this does NOT modify `tbl` the first time: it returns a NEW table containing a copy of `tbl`'s contents with the metatable applied, so always use the returned value.
---Calling it on a table returned by this function changes its metatable in place. Errors with "cannot change a protected metatable" if the current metatable has `__metatable`.
---@param tbl table The table to apply the metatable to
---@param metatable table? The metatable. If nil, the metatable is removed
---@return table tbl The table with the metatable applied
function setmetatable(tbl, metatable) end

---Reimplementation of Lua's getmetatable. Only works for tables returned by `setmetatable`.
---@param tbl table The table to get the metatable from
---@return table? metatable The metatable (or its `__metatable` field if set), or nil if it has none
function getmetatable(tbl) end

---Gets a value without triggering `__index`.
---@param tbl table The table to read from
---@param key string|number The key
---@return any value The raw value
function rawget(tbl, key) end

---Sets a value without triggering `__newindex`.
---@param tbl table The table to write to
---@param key string|number The key
---@param value any The value
---@return table tbl The table
function rawset(tbl, key, value) end

---Gets the length of a table without triggering `__len`.
---@param tbl table The table
---@return integer length The raw length
function rawlen(tbl) end

---Checks if two tables are equal without triggering `__eq`.
---@param tbl1 table The first table
---@param tbl2 table The second table
---@return boolean equal True if they are the same table
function rawequal(tbl1, tbl2) end

---Creates a PID process with the given ID (resets it if it already exists). PID processes are global, so every computer can access them.
---@param processID number The ID of the PID process
function math.createpid(processID) end

---Removes the PID process with the given ID.
---@param processID number The ID of the PID process
function math.removepid(processID) end

---Updates the inputs of a PID process and returns its output. The process must be created with `math.createpid` first, otherwise this errors.
---The output is calculated once per tick in the background (so this returns last tick's output) and is clamped between -4096 and 4096.
---@param processID number The ID of the PID process
---@param processValue number? The current (measured) value. Defaults to 0
---@param setValue number? The value to reach (setpoint). Defaults to 0
---@param proportional number? The proportional gain. Defaults to 0
---@param integral number? The integral gain. Defaults to 0
---@param derivative number? The derivative gain. Defaults to 0
---@param integralTime number? Ticks the integral averages over, clamped 1-4096. Defaults to 1
---@param derivativeTime number? Ticks back the derivative compares against, clamped 1-4096. Defaults to 1
---@return number output The PID output
function math.pid(processID, processValue, setValue, proportional, integral, derivative, integralTime, derivativeTime) end

-- The main area containing all ScrapComputers-related components and functions
sc = {}

---Gets all connected Displays and returns them
---@return Display[] Displays All connected Displays
function sc.getDisplays() end

---Gets all connected Drives and returns them
---@return Harddrive[] Drives All connected Drives
function sc.getDrives() end

---Gets all connected Holograms and returns them
---@return Hologram[] Holograms All connected Holograms
function sc.getHolograms() end

---Gets all connected Terminals and returns them
---@return Terminal[] Terminals All connected Terminals
function sc.getTerminals() end

---Gets all connected Radars and returns them
---@return Radar[] Radars All connected Radars
function sc.getRadars() end

---Gets all connected Network Ports and returns them
---@return NetworkPort[] NetworkPorts All connected Network Ports
function sc.getNetworkPorts() end

---Gets all connected Cameras and returns them
---@return Camera[] Cameras All connected Cameras
function sc.getCameras() end

---Gets all connected Speakers and returns them
---@return Speaker[] Speakers All connected Speakers
function sc.getSpeakers() end

---Gets all connected Keyboards and returns them
---@return Keyboard[] Keyboards All connected Keyboards
function sc.getKeyboards() end

---Gets all connected Motors and returns them
---@return Motor[] Motors All connected Motors
function sc.getMotors() end

---Gets all connected Lasers and returns them
---@return Laser[] Lasers All connected Lasers
function sc.getLasers() end

---Gets all connected GPSs and returns them
---@return GPS[] GPSs All connected GPSs
function sc.getGPSs() end

---Gets all connected Seat Controllers and returns them
---@return SeatController[] SeatControllers All connected Seat Controllers
function sc.getSeatControllers() end

---Gets all connected Lights and returns them
---@return Light[] Lights All connected Lights
function sc.getLights() end

---Gets all connected Gravity Controllers and returns them
---@return GravityController[] GravityControllers All connected Gravity Controllers
function sc.getGravityControllers() end

---Gets all connected Radar Warning Receivers and returns them
---@return RadarWarningReceiver[] RadarWarningReceivers All connected Radar Warning Receivers
function sc.getRadarWarningReceivers() end

---Gets all connected Collision Detectors and returns them
---@return CollisionDetector[] CollisionDetectors All connected Collision Detectors
function sc.getCollisionDetectors() end

---Gets all connected power components (batteries, breakers, generators and solar panels) and returns them
---@return PowerSource[] PowerSources All connected power components
function sc.getPowerSources() end

---@enum ComponentType A list of all built-in component types that ScrapComputers can detect (addons can add more)
---| "Displays"
---| "Harddrives"
---| "Holograms"
---| "Terminals"
---| "Radars"
---| "NetworkPorts"
---| "Cameras"
---| "Speakers"
---| "Keyboards"
---| "Motors"
---| "Lasers"
---| "GPSs"
---| "SeatControllers"
---| "Lights"
---| "GravityControllers"
---| "RadarWarningReceivers"
---| "CollisionDetectors"
---| "PowerComponents"

---Gets all connected components of the given type and returns them. Errors if the type isn't available.
---@param componentType ComponentType|string The component type to get, use `sc.component.getComponentTypes` to see all available ones
---@return Component[] components All connected components of that type
function sc.getComponents(componentType) end

---Gets every connected component, grouped by component type. Every available type is included, even if none are connected.
---@return table<ComponentType|string, Component[]> components The key is the component type and the value is a list of its connected components
function sc.getAllComponents() end

---Gets the value a connected Input Register is receiving. Errors with "Input Register not found!" if there is none with that name.
---@param registerName string The name of the input register
---@return number power The value it is receiving (for logic: 0 is off, 1 is on)
function sc.getReg(registerName) end

---Sets the value of a connected Output Register. Errors with "Output Register not found!" if there is none with that name.
---@param registerName string The name of the output register
---@param power number|boolean The value to output. `true` becomes 1 and `false` becomes 0
function sc.setReg(registerName, power) end

---Returns true if the computer is running in unsafe env, false if it runs in safe env.
---@return boolean isUnsafeENV True if unsafe env is enabled
function sc.isUnsafeEnvEnabled() end

----------------------------------------------------------------------
---                                                                ---
--- ███╗   ███╗ ██████╗ ██████╗ ██╗   ██╗██╗     ███████╗███████╗  ---
--- ████╗ ████║██╔═══██╗██╔══██╗██║   ██║██║     ██╔════╝██╔════╝  ---
--- ██╔████╔██║██║   ██║██║  ██║██║   ██║██║     █████╗  ███████╗  ---
--- ██║╚██╔╝██║██║   ██║██║  ██║██║   ██║██║     ██╔══╝  ╚════██║  ---
--- ██║ ╚═╝ ██║╚██████╔╝██████╔╝╚██████╔╝███████╗███████╗███████║  ---
--- ╚═╝     ╚═╝ ╚═════╝ ╚═════╝  ╚═════╝ ╚══════╝╚══════╝╚══════╝  ---
---                                                                ---
----------------------------------------------------------------------

---The component api for ScrapComputers
sc.component = {}

---Returns all component types that ScrapComputers can detect (including ones added by addons). Hidden component types (registers, antennas) are not included.
---@return (ComponentType|string)[] componentTypes A table of all component types
function sc.component.getComponentTypes() end

---A lookup of every component type by its singular, lowercase name. For example `sc.component.types.display` is `"Displays"`, which you can pass into `sc.getComponents`.
---@enum
sc.component.types = {
    gps = "GPSs",
    camera = "Cameras",
    motor = "Motors",
    laser = "Lasers",
    seatcontroller = "SeatControllers",
    harddrive = "Harddrives",
    gravitycontroller = "GravityControllers",
    radarwarningreceiver = "RadarWarningReceivers",
    hologram = "Holograms",
    collisiondetector = "CollisionDetectors",
    terminal = "Terminals",
    light = "Lights",
    powercomponent = "PowerComponents",
    radar = "Radars",
    display = "Displays",
    networkport = "NetworkPorts",
    speaker = "Speakers",
    keyboard = "Keyboards",
}

---The example module for ScrapComputers
sc.example = {}

---Gets the loaded examples
---@return Example[] examples A table of all loaded examples
function sc.example.getExamples() end

---Gets the total number of examples currently loaded
---@return integer totalExamples The total number of loaded examples
function sc.example.getTotalExamples() end

---The syntax highlighting module for Lua code
sc.syntax = {}

---Adds syntax highlighting to the source and returns it
---You can also mark exception lines, with the first line being where the actual error happened,
---and the rest are code that leads to that error. If you don't want this, set the exceptionLines to an empty table.
---@param source string The Lua source code to highlight
---@param exceptionLines integer[]? A table of line numbers where exceptions occurred (empty table or nil if none)
---@param theme table? A custom theme. Defaults to the built-in theme
---@param simpleMode boolean? Disables the more expensive highlighting (variable and function tracking). Defaults to true
---@return string highlightedCode The source code with syntax highlighting applied
function sc.syntax.highlightCode(source, exceptionLines, theme, simpleMode) end

---Highlights a single Lua comment line, including EmmyLua annotations like `---@param name type description`.
---@param line string The comment line to highlight
---@param theme table The theme to use, same format as the `theme` of `sc.syntax.highlightCode`
---@return string highlightedComment The comment with syntax highlighting applied
function sc.syntax.highlightComments(line, theme) end

---Splits Lua source code into tokens.
---@param source string The Lua source code to tokenize
---@return { type: string, value: string, line: integer }[] tokens The tokens, including whitespace, newlines and comments
function sc.syntax.tokenize(source) end

---The language manager module for ScrapComputers
sc.language = {}

---Gets all loaded languages. The key is the language's name (e.g. "English") and the value is its translations.
---@return table<string, Language> languages All loaded languages
function sc.language.getLanguages() end

---Gets the total number of loaded languages.
---@return integer totalLanguages The total number of loaded languages
function sc.language.getTotalLanguages() end

---Gets the currently selected language
---@return string selectedLanguage The selected language
function sc.language.getSelectedLanguage() end

---Translates a translation key into the selected language. If extra arguments are given, the translation is formatted with them using `string.format`.
---@param text string The translation key to translate
---@param ... any The values to format the translation with
---@return string translatedText The translated text, or `text` itself if there is no translation for it
function sc.language.translatable(text, ...) end

---The configuration module for ScrapComputers
sc.config = {}

---Gets the IDs of all configurations. NOTE: Despite the name, this returns the IDs, not the names.
---@return string[] ids The IDs of all configurations
function sc.config.getConfigNames() end

---Converts a name to an id
---@param name string The name of the config
---@return string? id The id of the config, or nil if not found
function sc.config.nameToId(name) end

---Gets a configuration by index (not id!). The returned table is a copy.
---Will error if not found
---@param index integer The index to search for
---@return Configuration config The configuration found at the index
function sc.config.getConfigByIndex(index) end

---Gets the total number of configurations
---@return integer totalConfigurations The total amount of configurations
function sc.config.getTotalConfigurations() end

---Gets a configuration by ID (not case-sensitive). The returned table is a copy.
---Will error if not found
---@param id string The ID of the config
---@return Configuration config The configuration found with the given id
function sc.config.getConfig(id) end

---Returns true if a configuration exists via ID
---@param id string The ID of the configuration
---@return boolean exists Whether the configuration exists or not
function sc.config.configExists(id) end

-- Extended JSON Library
sc.json = {}

---Returns true if the table is safe for JSON conversion.
---A table is unsafe if it (or a table inside it) has keys that aren't strings or numbers, or mixes key types.
---@param root table The table to check
---@return boolean jsonSafe Whether the table is safe for JSON usage or not
function sc.json.isSafe(root) end

---Converts a value to a JSON string. Errors if `root` is a table that isn't safe (see `sc.json.isSafe`).
---Sequential tables become arrays, every other table (including empty ones) becomes an object. NaN and infinite numbers become null.
---@param root table|string|number|boolean|nil The value to convert
---@param prettify boolean? If true, the output is formatted over multiple lines. Defaults to false
---@param indent string? The indentation used when prettifying. Defaults to "\t"
---@return string jsonString The converted JSON string
function sc.json.toString(root, prettify, indent) end

---Converts a JSON string to a Lua value. Same as `sm.json.parseJsonString` (kept for backwards compatibility).
---@param jsonString string The JSON string to convert
---@return any value The converted value
function sc.json.toTable(jsonString) end

-- Functions for printing to the computer's console. All arguments are passed into `string.format`.
sc.console = {}

---Prints an info message to the console with a blue `[ INFO ]` tag. A newline is added at the end. Arguments are passed into `string.format`.
---@param format string The format string of the message.
---@param ... any Values to pass into the format.
function sc.console.info(format, ...) end

---Prints a warning message to the console with a yellow `[ WARN ]` tag. A newline is added at the end. Arguments are passed into `string.format`.
---@param format string The format string of the message.
---@param ... any Values to pass into the format.
function sc.console.warn(format, ...) end

---Prints an error message to the console with a red `[ ERROR ]` tag. A newline is added at the end. Does NOT throw an error. Arguments are passed into `string.format`.
---@param format string The format string of the message.
---@param ... any Values to pass into the format.
function sc.console.error(format, ...) end

---Prints raw text to the console without a tag and WITHOUT a newline at the end. Arguments are passed into `string.format`.
---@param format string The format string of the message.
---@param ... any Values to pass into the format.
function sc.console.log(format, ...) end

-- Lets you get information about Scrap Mechanic's built-in audio effects (does not include custom audio from the SM-CustomAudioExtension DLL mod)
sc.audio = {}

---Gets the names of all built-in audio effects
---@return string[] audioNames All audio names
function sc.audio.getAudioNames() end

---Returns true if an audio effect with the given name exists
---@param name string The name of the audio
---@return boolean audioExists Whether the audio exists
function sc.audio.audioExists(name) end

---Gets all usable parameters of an audio effect. Errors if the audio doesn't exist.
---@param name string The name of the audio
---@return table<string, AudioParameter> audioParameters All parameters of the audio, indexed by name. Empty if it has none.
function sc.audio.getAvailableParams(name) end

---Checks the parameters you want to use with an audio effect for issues. Errors if the audio doesn't exist.
---@param name string The name of the audio
---@param params AudioEffectParameterList The parameters to check
---@return AudioParamsIssues? issues The issues with the parameters, or nil if there are none
function sc.audio.getIssuesWithParams(name, params) end

-- Base64 encoding and decoding library
sc.base64 = {}

---Encodes a string to Base64 (without `=` padding)
---@param data string The string to encode
---@return string data The encoded string
function sc.base64.encode(data) end

---Decodes a Base64 string, padded (ending in `=`) or unpadded. `=` marks the end of the data. Errors on characters outside the Base64 alphabet.
---@param data string The string to decode
---@return string data The decoded string
function sc.base64.decode(data) end

-- Base91 encoding and decoding library
sc.base91 = {}

---Encodes a string to Base91
---@param data string The string to encode
---@return string data The encoded string
function sc.base91.encode(data) end

---Decodes a Base91 string. Characters outside the Base91 alphabet are ignored.
---@param data string The string to decode
---@return string data The decoded string
function sc.base91.decode(data) end

---A stream of bits for reading and writing binary data. Reading and writing share one position (`bitPos`).
---Writing combines (bitwise OR) with bits already at the position instead of overwriting them. Reading past the end errors.
---All integer methods use 32-bit `bit` operations.
---@class BitStream
---@field data integer[] The bytes of the stream
---@field bitPos integer The current read/write position in bits (starts at 0)
local BitStream = {}

---Writes a sequence of bits to the stream.
---@param value integer The value to write.
---@param numBits integer The number of bits to write from the value.
function BitStream:writeBits(value, numBits) end

---Reads a sequence of bits from the stream.
---@param numBits integer The number of bits to read.
---@return integer The extracted value.
function BitStream:readBits(numBits) end

---Writes an unsigned integer in Little Endian format.
---@param value integer The unsigned integer value to write.
---@param numBits integer The size of the integer in bits. Must be a multiple of 8 (rounded down to whole bytes).
function BitStream:writeUIntLE(value, numBits) end

---Reads an unsigned integer in Little Endian format.
---@param numBits integer The size of the integer in bits. Must be a multiple of 8 (rounded down to whole bytes).
---@return integer The extracted unsigned integer.
function BitStream:readUIntLE(numBits) end

---Writes an unsigned integer in Big Endian format.
---@param value integer The unsigned integer value to write.
---@param numBits integer The size of the integer in bits. Must be a multiple of 8 (rounded down to whole bytes).
function BitStream:writeUIntBE(value, numBits) end

---Reads an unsigned integer in Big Endian format.
---@param numBits integer The size of the integer in bits. Must be a multiple of 8 (rounded down to whole bytes).
---@return integer The extracted unsigned integer.
function BitStream:readUIntBE(numBits) end

---Writes a signed (two's complement) integer in Little Endian format.
---@param value integer The signed integer value to write.
---@param numBits integer The size of the integer in bits. Must be a multiple of 8 (rounded down to whole bytes).
function BitStream:writeIntLE(value, numBits) end

---Reads a signed integer in Little Endian format.
---@param numBits integer The size of the integer in bits. Must be a multiple of 8 (rounded down to whole bytes).
---@return integer The extracted signed integer.
function BitStream:readIntLE(numBits) end

---Writes a signed (two's complement) integer in Big Endian format.
---@param value integer The signed integer value to write.
---@param numBits integer The size of the integer in bits. Must be a multiple of 8 (rounded down to whole bytes).
function BitStream:writeIntBE(value, numBits) end

---Reads a signed integer in Big Endian format.
---@param numBits integer The size of the integer in bits. Must be a multiple of 8 (rounded down to whole bytes).
---@return integer The extracted signed integer.
function BitStream:readIntBE(numBits) end

---Writes a single byte (8 bits) to the stream.
---@param value integer The byte value to write (0-255).
function BitStream:writeByte(value) end

---Reads a single byte (8 bits) from the stream.
---@return integer The extracted byte value.
function BitStream:readByte() end

---Writes a sequence of bytes to the stream.
---@param bytes string The byte sequence to write.
function BitStream:writeBytes(bytes) end

---Reads a sequence of bytes from the stream.
---@param numBytes integer The number of bytes to read.
---@return string The extracted byte sequence.
function BitStream:readBytes(numBytes) end

---Writes a 32-bit float in Little Endian format (IEEE 754). Does not support 0, infinity, NaN or denormals (use writeDoubleLE for 0).
---@param value number The float value to write.
function BitStream:writeFloatLE(value) end

---Reads a 32-bit float in Little Endian format (IEEE 754).
---@return number The extracted float value.
function BitStream:readFloatLE() end

---Writes a 32-bit float in Big Endian format (IEEE 754). Does not support 0, infinity, NaN or denormals (use writeDoubleBE for 0).
---@param value number The float value to write.
function BitStream:writeFloatBE(value) end

---Reads a 32-bit float in Big Endian format (IEEE 754).
---@return number The extracted float value.
function BitStream:readFloatBE() end

---Writes a 64-bit double in Big Endian format (IEEE 754).
---@param value number The double value to write.
function BitStream:writeDoubleBE(value) end

---Reads a 64-bit double in Big Endian format (IEEE 754).
---@return number The extracted double value.
function BitStream:readDoubleBE() end

---Writes a 64-bit double in Little Endian format (IEEE 754).
---@param value number The double value to write.
function BitStream:writeDoubleLE(value) end

---Reads a 64-bit double in Little Endian format (IEEE 754).
---@return number The extracted double value.
function BitStream:readDoubleLE() end

---Writes an unsigned variable-length integer (Big Endian encoded).
---@param value number The unsigned integer to write. Must be >= 0.
function BitStream:writeUIntVBE(value) end

---Reads an unsigned variable-length integer (Big Endian encoded).
---@return number The unsigned integer that was read.
function BitStream:readUIntVBE() end

---Writes an unsigned variable-length integer (Little Endian encoded).
---@param value number The unsigned integer to write. Must be >= 0.
function BitStream:writeUIntVLE(value) end

---Reads an unsigned variable-length integer (Little Endian encoded).
---@return number The unsigned integer that was read.
function BitStream:readUIntVLE() end

---Writes a signed variable-length integer (Big Endian encoded with ZigZag).
---@param value number The signed integer to write.
function BitStream:writeIntVBE(value) end

---Reads a signed variable-length integer (Big Endian encoded with ZigZag).
---@return number The signed integer that was read.
function BitStream:readIntVBE() end

---Writes a signed variable-length integer (Little Endian encoded with ZigZag).
---@param value number The signed integer to write.
function BitStream:writeIntVLE(value) end

---Reads a signed variable-length integer (Little Endian encoded with ZigZag).
---@return number The signed integer that was read.
function BitStream:readIntVLE() end

---Clears all data and resets the read/write position to 0.
function BitStream:reset() end

---Moves the read/write position to the start of the next byte (does nothing if already aligned).
function BitStream:align() end

---Moves the read/write position by a number of bits (negative values move backwards).
---@param bits integer The number of bits to skip
function BitStream:skipBits(bits) end

---Converts the stream's data to a string of bytes.
---@return string data The stream's data
function BitStream:tostring() end

-- Lets you create bit streams for reading and writing binary data
sc.bitstream = {}

---Creates a new BitStream. The read/write position starts at 0.
---@param data string? Binary data to load into the stream
---@return BitStream bitStream The created bit stream
function sc.bitstream.new(data) end

---Additional helper functions for colors
sc.color = {}

---Generates a color where each channel is a random integer between `from` and `to` (0-255, scaled to 0-1 for `sm.color.new`). Errors if `from` or `to` is outside 0-255.
---@param from integer The starting range (0-255)
---@param to integer The ending range (0-255)
---@return Color color The generated color
function sc.color.random(from, to) end

---Generates a color where each channel is a random number between 0 and 1.
---@return Color color The generated color
function sc.color.random0to1() end

---Generates a grayscale color, using one value (clamped between 0 and 1) for the red, green and blue channels.
---@param rgbNumber number The value for every channel (0-1)
---@return Color color The generated grayscale color
function sc.color.newSingular(rgbNumber) end

---Generates a gradient that linearly interpolates between the given colors, spread evenly across `numColors` steps.
---@param colors Color[] The colors to generate the gradient from
---@param numColors integer The total number of colors in the gradient (must be at least 2)
---@return Color[] colorGradient The generated gradient
function sc.color.generateGradient(colors, numColors) end

---Creates a fully transparent black color (`sm.color.new(0, 0, 0, 0)`)
---@return Color color The blank color
function sc.color.blank() end

---Mixes two colors using the alpha of colorB, letting you fake transparency (colorA lerped towards colorB by colorB.a).
---@param colorA Color The background color
---@param colorB Color The color to mix on top; its alpha is the mix factor
---@return Color color The mixed color
function sc.color.mixColorsTransparency(colorA, colorB) end

---An MD5 stream for calculating an MD5 hash from data added in multiple parts.
---@class MD5Stream
---@field a number Internal MD5 state (starts at 0x67452301)
---@field b number Internal MD5 state (starts at 0xefcdab89)
---@field c number Internal MD5 state (starts at 0x98badcfe)
---@field d number Internal MD5 state (starts at 0x10325476)
---@field pos integer The total number of bytes added so far
---@field buf string Added data that hasn't been processed yet (less than 64 bytes)
local MD5Stream = {}

---Adds data to the MD5 stream.
---@param str string The data to add
---@return MD5Stream self The stream itself, for chaining
function MD5Stream:update(str) end

---Finishes the MD5 stream and returns the hash. Don't use the stream afterwards.
---@return string md5Bytes The MD5 hash as 16 raw bytes (use sc.md5.tohex to convert it)
function MD5Stream:finish() end

-- MD5 hashing library
sc.md5 = {}

---Creates a new MD5 stream.
---@return MD5Stream md5Stream The new MD5 stream
function sc.md5.new() end

---Converts a raw 16-byte MD5 hash to a hexadecimal string.
---@param rawBytes string The raw MD5 hash
---@return string hexData The hash as a 32-character lowercase hexadecimal string
function sc.md5.tohex(rawBytes) end

---Calculates the MD5 hash of a string.
---@param str string The string to hash
---@return string md5Bytes The MD5 hash as 16 raw bytes
function sc.md5.sum(str) end

---Calculates the MD5 hash of a string as a hexadecimal string.
---@param str string The string to hash
---@return string md5Hex The MD5 hash as a 32-character lowercase hexadecimal string
function sc.md5.sumhexa(str) end

-- SHA256 hashing library
sc.sha256 = {}

---Calculates the SHA-256 hash of a string.
---@param str string The string to hash
---@return string sha256Hex The hash as a 64-character lowercase hexadecimal string
function sc.sha256.encode(str) end

---Generates a random, hard to predict SHA-256 hash (based on math.random and time; not cryptographically secure).
---@return string sha256Hex The random hash as a 64-character lowercase hexadecimal string
function sc.sha256.random() end

-- Additional features for strings
sc.string = {}

---Splits a string into chunks of `chunkSize` bytes. The last chunk may be shorter.
---@param inputString string The string to split
---@param chunkSize integer The size of each chunk in bytes
---@return string[] chunks The chunks of the input string
function sc.string.splitString(inputString, chunkSize) end

---Splits a string into its UTF-8 characters. Each character is stored at the byte index of its LAST byte,
---so strings with multi-byte characters produce a table with gaps (iterate it with pairs).
---@param str string The string to split
---@return table<integer, string> characters The characters of the string
function sc.string.toCharacters(str) end

-- Additional functionality for tables
sc.table = {}

---Merges two tables into a new table (table1 is cloned first). For every key of table2:
---    - If the key doesn't exist in table1, or fullOverwrite is true, table2's value is used.
---    - If both values are tables, they are merged recursively.
---    - If only table1's value is a table, it is kept.
---    - Otherwise, table2's value is used.
---@param table1 table The first table
---@param table2 table The second table
---@param fullOverwrite boolean? If true, table2 overwrites anything in table1. Defaults to false.
---@return table mergedTable The merged table
function sc.table.merge(table1, table2, fullOverwrite) end

---Deep-clones a table (nested tables included, metatables are not copied)
---@param tbl table The table to clone
---@return table clonedTable The cloned table
function sc.table.clone(tbl) end

---Converts a table to a string in the form `{["key"] = "value", [1] = 2}`
---@param tbl table The table to convert
---@return string str The table as a string
function sc.table.toString(tbl) end

---Gets the value at the n-th position when iterating the table with pairs, ignoring its actual keys
---@param tbl table The table to read
---@param index integer The position of the value
---@return any? value The value, or nil if the table has fewer entries
function sc.table.getItemAt(tbl, index) end

---Gets the number of entries in a table. Unlike `#`, this also counts non-numeric keys (works with dictionaries).
---@param tbl table The table
---@return integer size The number of entries
function sc.table.getTableSize(tbl) end

---Creates a new table where every (numeric) key is shifted by shiftAmount. Returns the original table if it's empty.
---@param tbl table The table to shift
---@param shiftAmount integer The amount to shift the keys by
---@return table shiftedTable The shifted table
function sc.table.shiftTableIndexes(tbl, shiftAmount) end

---Returns true if the table is a dictionary (has at least one non-number key)
---@param tbl table The table to check
---@return boolean isDict Whether the table is a dictionary
function sc.table.isDictonary(tbl) end

---Creates a new array with all values of the table (keys are discarded), indexed from 1 without gaps
---@param tbl table The table
---@return table array The values as an array
function sc.table.numberlyOrderTable(tbl) end

---Returns true if a value exists in the table
---@param tbl table The table
---@param item any The value to find
---@return boolean valueExists Whether the value exists
---@return any? valueKey The key where the value was found
function sc.table.valueExistsInList(tbl, item) end

---Merges two lists into a new array; tbl2's values are appended after tbl1's (keys are discarded)
---@param tbl1 table The first table
---@param tbl2 table The second table
---@return table mergedList The merged list
function sc.table.mergeLists(tbl1, tbl2) end

---Reverses a sequence: returns a new table with the values of tbl at 1..#tbl in reverse order. Keys outside the sequence are dropped.
---@param tbl table The table to reverse
---@return table reversedTable A new table with the values in reverse order
function sc.table.reverse(tbl) end

---Copies every key and value from source into dest (shallow, modifies dest)
---@param dest table The destination
---@param source table The source
function sc.table.transferTable(dest, source) end

---Hashes a table with FNV-1a (keys are sorted first, so equal contents give equal hashes)
---@param tbl table The table to hash
---@return string hash The hash as an 8-character hexadecimal string
function sc.table.hashTable(tbl) end

-- Time formatting features
sc.time = {}

---Converts a Unix epoch timestamp (seconds since 1970-01-01 UTC) into a date and time
---@param epoch number The epoch time in seconds
---@return number seconds, number minutes, number hours, number day, number month, number year
function sc.time.formatEpoch(epoch) end

---Splits an amount of hours into seconds, minutes and whole hours
---@param hours number The hours to format
---@return number seconds, number minutes, number hours
function sc.time.formatHours(hours) end

---Splits an amount of minutes into seconds, minutes and hours
---@param minutes number The minutes to format
---@return number seconds, number minutes, number hours
function sc.time.formatMinutes(minutes) end

---Splits an amount of seconds into seconds, minutes and hours
---@param seconds number The seconds to format
---@return number seconds, number minutes, number hours
function sc.time.formatSeconds(seconds) end

-- Utility functions
sc.util = {}

---Reimplementation of sm.util.positiveModulo: returns `x % n`, adding n if the result is negative while n isn't.
---@param x number The dividend
---@param n number The divisor
---@return number remainder The remainder
function sc.util.positiveModulo(x, n) end

---Generates a gradient that linearly interpolates between the given numbers, spread evenly across numNumbers steps.
---@param numbers number[] The numbers to generate the gradient from
---@param numNumbers integer The total number of values in the gradient (must be at least 2)
---@return number[] numberGradient The generated gradient
function sc.util.generateNumberGradient(numbers, numNumbers) end

---Maps a value from one range (fromMin to fromMax) to another range (toMin to toMax). The value is not clamped.
---@param value number The number to map
---@param fromMin number The minimum of the old range
---@param fromMax number The maximum of the old range
---@param toMin number The minimum of the new range
---@param toMax number The maximum of the new range
---@return number mappedValue The mapped value
function sc.util.mapValue(value, fromMin, fromMax, toMin, toMax) end

---@deprecated Use the global setmetatable instead.
---Applies a metatable to a table. Returns a NEW table with the metatable applied; always use the returned value.
---@param tbl table The table to apply the metatable to
---@param metatable table? The metatable. If nil, the metatable is removed.
---@return table tbl The table with the metatable applied
function sc.util.setmetatable(tbl, metatable) end

---@deprecated Use the global getmetatable instead.
---Gets the metatable of a table (or its `__metatable` field if set).
---@param tbl table The table to get the metatable from
---@return table? metatable The metatable, or nil if it has none
function sc.util.getmetatable(tbl) end

---Creates an iterator that recursively walks through a table and all nested tables, returning every non-table value (values only, no keys).
---@param tbl table The table to iterate over
---@return fun(): any iterator The iterator function
function sc.util.rpairs(tbl) end

---Rounds a number to a given amount of decimal places (halves round up).
---@param number number The number to round
---@param dp number The amount of decimal places (1 is 0.1, 2 is 0.01, etc.); rounded down to an integer
---@return number rounded The rounded number
function sc.util.round(number, dp) end

-- Additional features that `sm.vec3` does not have
sc.vec3 = {}

---Creates a vector where x, y and z are all the same value. Equivalent to `sm.vec3.new(xyzNum, xyzNum, xyzNum)`.
---@param xyzNum number The value for x, y and z
---@return Vec3 vector3 The created vector
function sc.vec3.newSingular(xyzNum) end

---Converts every component of a vector from degrees to radians
---@param vec3 Vec3 The vector in degrees
---@return Vec3 vec3 The vector in radians
function sc.vec3.toRadians(vec3) end

---Converts every component of a vector from radians to degrees
---@param vec3 Vec3 The vector in radians
---@return Vec3 vec3 The vector in degrees
function sc.vec3.toDegrees(vec3) end

---Creates a vector with a random direction (all components 0 or higher before scaling) and a length of magnitude
---@param magnitude number The length of the output vector
---@return Vec3 vec3 The random vector
function sc.vec3.randomNoise(magnitude) end

---A 2D vector. This is a plain table: operators (+, -, *, /, ==) are NOT supported, use the methods instead.
---@class Vector2
---@field x number The X value
---@field y number The Y value
local Vector2 = {}

---Sets the X and Y values of the vector (modifies the vector itself).
---@param x number The new X value
---@param y number The new Y value
---@return Vector2 self The vector itself
function Vector2:set(x, y) end

---Adds another vector to this vector.
---@param other Vector2 The vector to add
---@return Vector2 vector The resulting vector
function Vector2:add(other) end

---Subtracts another vector from this vector.
---@param other Vector2 The vector to subtract
---@return Vector2 vector The resulting vector
function Vector2:sub(other) end

---Multiplies this vector by another vector element-wise.
---@param other Vector2 The vector to multiply by
---@return Vector2 vector The resulting vector
function Vector2:mul(other) end

---Divides this vector by another vector element-wise.
---@param other Vector2 The vector to divide by
---@return Vector2 vector The resulting vector
function Vector2:div(other) end

---Normalizes the vector to a length of 1 (a zero vector results in NaN; use safeNormalize).
---@return Vector2 vector The normalized vector
function Vector2:normalize() end

---Normalizes the vector to a length of 1, or returns (0, 0) for a zero vector.
---@return Vector2 vector The normalized vector
function Vector2:safeNormalize() end

---Calculates the length (magnitude) of the vector.
---@return number length The length
function Vector2:length() end

---Calculates the squared length of the vector (faster than length).
---@return number length2 The squared length
function Vector2:length2() end

---Calculates the dot product with another vector.
---@param other Vector2 The other vector
---@return number dotProduct The dot product
function Vector2:dot(other) end

---Calculates the 2D cross product with another vector (`self.x * other.y - self.y * other.x`).
---@param other Vector2 The other vector
---@return number crossProduct The cross product
function Vector2:cross(other) end

---Returns the larger of x and y.
---@return number max The larger component
function Vector2:max() end

---Returns the smaller of x and y.
---@return number min The smaller component
function Vector2:min() end

---Returns `(x, y * cos(angle) - x * sin(angle))` ("rotation" around the X axis). Not a true 2D rotation.
---@param angle number The angle in degrees
---@return Vector2 vector The resulting vector
function Vector2:rotateX(angle) end

---Returns `(x * cos(angle) + y * sin(angle), y)` ("rotation" around the Y axis). Not a true 2D rotation.
---@param angle number The angle in degrees
---@return Vector2 vector The resulting vector
function Vector2:rotateY(angle) end

---Converts the vector to a string in the form "(x, y)".
---@return string str The vector as a string
function Vector2:tostring() end

---Creates a copy of the vector.
---@return Vector2 vector The copy
function Vector2:clone() end

---Calculates the distance to another vector.
---@param other Vector2 The other vector
---@return number distance The distance
function Vector2:distance(other) end

---Same as sc.vec2.convertIfNeeded (call with `.`).
---@param input Vector2|number[]|nil The input to convert
---@param nilAllowed boolean? Whether nil is allowed
---@return Vector2? vector The vector, or nil if nilAllowed and input is nil
function Vector2.convertIfNeeded(input, nilAllowed) end

-- 2D vectors
sc.vec2 = {}

---Creates a new 2D vector
---@param x number The X value
---@param y number The Y value
---@return Vector2 vector The new vector
function sc.vec2.new(x, y) end

---Converts an input into a Vector2 if needed: a table with x and y (and no array part) is returned as-is,
---an array `{x, y}` of two numbers is converted, and nil is returned if nilAllowed is true. Anything else errors with "Not a valid Vec2!".
---@param input Vector2|number[]|nil The input to convert
---@param nilAllowed boolean? Whether nil is allowed as input. Defaults to false.
---@return Vector2? vector The vector, or nil if nilAllowed and input is nil
function sc.vec2.convertIfNeeded(input, nilAllowed) end

-- Functions for handling UTF-8 encoded strings
sc.utf8 = {}

---Gets the UTF-8 character starting at the given byte index. Errors with "Index out of bounds" if index < 1 or index > #str.
---@param str string The UTF-8 encoded string
---@param index integer The byte index where the character starts (1-based)
---@return string character The full UTF-8 character
---@return integer byteCount The number of bytes in the character
function sc.utf8.getCharacterAt(str, index) end

---Gets the number of UTF-8 characters in a string.
---@param str string The UTF-8 encoded string
---@return integer size The number of characters
function sc.utf8.getStringSize(str) end

---Creates an iterator over every UTF-8 character of a string. Each call returns the byte index of the character's last byte and the character.
---@param str string The UTF-8 encoded string
---@return fun(): integer?, string? iterator The iterator function
function sc.utf8.loopCharacters(str) end

-- Lets you get the bitmap fonts used by displays
sc.font = {}

---Gets a font by name. The returned table is a copy.
---@param fontName string The name of the font
---@return SCFont? font The font, or nil if not found
---@return string? errorMessage "Font not found!" if the font wasn't found, otherwise nil
function sc.font.getFont(fontName) end

---Gets the names of all loaded fonts
---@return string[] fontNames The names of all loaded fonts
function sc.font.getFontNames() end

---Gets the name of the default font ("Lexis")
---@return string defaultFontName The name of the default font
function sc.font.getDefaultFontName() end

---Gets the default font. The returned table is a copy.
---@return SCFont font The default font
function sc.font.getDefaultFont() end

---An emulated display that draws into memory. Use render() to get a PixelTable for a real display. Coordinates start at (1, 1) and are not clipped.
---@class VirtualDisplay
local VirtualDisplay = {}

---Draws a pixel
---@param x number The x-coordinate
---@param y number The y-coordinate
---@param color MultiColorType|integer The color
function VirtualDisplay.drawPixel(x, y, color) end

---Draws every pixel of a PixelTable. Errors if an entry is missing x, y or color, or if x/y isn't a number.
---@param tbl PixelTable The pixels to draw
function VirtualDisplay.drawFromTable(tbl) end

---Clears the virtual display and resets the render cache
---@param color MultiColorType|integer The clear color (nil = black)
function VirtualDisplay.clear(color) end

---Draws a line
---@param x number The x-coordinate of the start
---@param y number The y-coordinate of the start
---@param x1 number The x-coordinate of the end
---@param y1 number The y-coordinate of the end
---@param color MultiColorType|integer The color
function VirtualDisplay.drawLine(x, y, x1, y1, color) end

---Draws the outline of a circle
---@param x number The x-coordinate of the center
---@param y number The y-coordinate of the center
---@param radius number The radius
---@param color MultiColorType|integer The color
function VirtualDisplay.drawCircle(x, y, radius, color) end

---Draws a filled circle.
---@param x number The x-coordinate of the center
---@param y number The y-coordinate of the center
---@param radius number The radius
---@param color MultiColorType|integer The color
function VirtualDisplay.drawFilledCircle(x, y, radius, color) end

---Draws the outline of a triangle
---@param x1 number The 1st point on the x-axis
---@param y1 number The 1st point on the y-axis
---@param x2 number The 2nd point on the x-axis
---@param y2 number The 2nd point on the y-axis
---@param x3 number The 3rd point on the x-axis
---@param y3 number The 3rd point on the y-axis
---@param color MultiColorType|integer The color
function VirtualDisplay.drawTriangle(x1, y1, x2, y2, x3, y3, color) end

---Draws a filled triangle
---@param x1 number The 1st point on the x-axis
---@param y1 number The 1st point on the y-axis
---@param x2 number The 2nd point on the x-axis
---@param y2 number The 2nd point on the y-axis
---@param x3 number The 3rd point on the x-axis
---@param y3 number The 3rd point on the y-axis
---@param color MultiColorType|integer The color
function VirtualDisplay.drawFilledTriangle(x1, y1, x2, y2, x3, y3, color) end

---Draws the outline of a rectangle
---@param x number The x-coordinate of the top-left corner
---@param y number The y-coordinate of the top-left corner
---@param rWidth number The width
---@param rHeight number The height
---@param color MultiColorType|integer The color
function VirtualDisplay.drawRect(x, y, rWidth, rHeight, color) end

---Draws a filled rectangle
---@param x number The x-coordinate of the top-left corner
---@param y number The y-coordinate of the top-left corner
---@param rWidth number The width
---@param rHeight number The height
---@param color MultiColorType|integer The color
function VirtualDisplay.drawFilledRect(x, y, rWidth, rHeight, color) end

---Draws a filled polygon from a flat list {x1, y1, x2, y2, ...} (max 64 numbers, even count; values are rounded in place).
---@param points number[] The points
---@param color MultiColorType|integer The color
function VirtualDisplay.drawWithPoints(points, color) end

---Draws text with a bitmap font.
---@param x number The x-coordinate
---@param y number The y-coordinate
---@param text string|number The text
---@param color MultiColorType The color (nil = black)
---@param fontName string? The font name (defaults to the default font)
---@param maxWidth integer? The x-coordinate at which the text wraps (defaults to the virtual display's width)
---@param wordWrappingEnabled boolean? Whether the text should wrap (default true)
function VirtualDisplay.drawText(x, y, text, color, fontName, maxWidth, wordWrappingEnabled) end

---Draws text with an ASCF font (same as Display.drawASCFText)
---@param x number The x-coordinate
---@param y number The y-coordinate
---@param text string The text
---@param fontName string The ASCF font name
---@param color MultiColorTypeNonNil The color
---@param rotation number? The rotation in degrees (default 0)
---@param fontSize number The font size in pixels
---@param colorToggled boolean? Whether color codes are applied (default true)
function VirtualDisplay.drawASCFText(x, y, text, fontName, color, rotation, fontSize, colorToggled) end

---Calculates the size of bitmap-font text.
---@param text string The text
---@param font string? The font name (defaults to the default font)
---@param maxWidth integer? The width before the text wraps (defaults to the virtual display's width)
---@param wordWrappingEnabled boolean? Whether the text wraps (default true)
---@param dynamicHeight boolean? Use the tallest character's height (only without word wrapping, default false)
---@return integer width The width of the text
---@return integer height The height of the text
function VirtualDisplay.calcTextSize(text, font, maxWidth, wordWrappingEnabled, dynamicHeight) end

---Calculates the size of ASCF text (same as sc.ascfont.calcTextSize)
---@param fontName string The ASCF font name
---@param text string The text
---@param fontSize number The font size
---@param rotation number? The rotation in degrees
---@param maxWidth number? The width before the text wraps
---@param coloredMode boolean? Whether color codes are stripped before measuring
---@return number width The width of the text
---@return number height The height of the text
function VirtualDisplay.calcASCFTextSize(fontName, text, fontSize, rotation, maxWidth, coloredMode) end

---@param width integer The width of the image
---@param height integer The height of the image
---@param path string The image file name
---@param customSearch boolean? If true, path is used as-is instead of inside the mod's DisplayImages folder
function VirtualDisplay.loadImage(width, height, path, customSearch) end

---Renders the virtual display into a PixelTable (colors are Color objects). Offsets are added to every pixel.
---With cacheBased, only pixels drawn and changed since the last cache-based render are returned (only if the offsets match the previous render).
---@param xOffset number? The x offset (default 0)
---@param yOffset number? The y offset (default 0)
---@param cacheBased boolean? Only return changed pixels (default false)
---@return PixelTable pixelTable The rendered pixels
function VirtualDisplay.render(xOffset, yOffset, cacheBased) end

---Gets the resolution of the virtual display
---@return integer width The width
---@return integer height The height
function VirtualDisplay.getDimensions() end

---Changes the resolution of the virtual display (existing pixels are kept where possible)
---@param newWidth integer The new width
---@param newHeight integer The new height
function VirtualDisplay.setDimensions(newWidth, newHeight) end

---Gets the unique (negative) ID of the virtual display
---@return integer id The ID
function VirtualDisplay.getId() end

---Sets how different a pixel's color must be from its cached color to be returned by a cache-based render (default 0.02)
---@param threshold number The threshold (0-1)
function VirtualDisplay.setOptimizationThreshold(threshold) end

---Gets the optimization threshold
---@return number threshold The threshold
function VirtualDisplay.getOptimizationThreshold() end

---Clears the render cache, so the next cache-based render returns every drawn pixel again
function VirtualDisplay.clearCache() end

---Virtual displays let you emulate displays of any resolution without a physical display.
sc.virtualdisplay = {}

---Creates a virtual display
---@param displayWidth integer The width of the virtual display
---@param displayHeight integer The height of the virtual display
---@return VirtualDisplay virtualDisplay The created virtual display
function sc.virtualdisplay.new(displayWidth, displayHeight) end

---A multidisplay: a VirtualDisplay that draws onto multiple real displays.
---@class MultiDisplay : VirtualDisplay
local MultiDisplay = {}

---Draws every pixel changed since the last update onto the real displays, then updates them
function MultiDisplay.update() end

---Clears the multidisplay and all real displays
---@param color MultiColorType|integer The clear color
function MultiDisplay.clear(color) end

---Does nothing on a multidisplay; use update() instead
function MultiDisplay.render() end

---Enables or disables the touch screen of every display
---@param bool boolean Whether touch is enabled
function MultiDisplay.enableTouchScreen(bool) end

---Hides every display
function MultiDisplay.hide() end

---Shows every display
function MultiDisplay.show() end

---Sets the render distance of every display
---@param distance number The render distance
function MultiDisplay.setRenderDistance(distance) end

---Sets the optimization threshold of every display
---@param threshold number The threshold
function MultiDisplay.setOptimizationThreshold(threshold) end

---Gets the optimization threshold of the first display
---@return number threshold The threshold
function MultiDisplay.getOptimizationThreshold() end

---Gets the touch data of the first display being touched, converted to multidisplay coordinates
---@return TouchData? touchData The touch data, or nil if nothing is touched
function MultiDisplay.getTouchData() end

---Gets the touch tables of all displays merged, converted to multidisplay coordinates
---@return TouchTable touchTable The merged touch table
function MultiDisplay.getTouchTable() end

-- Lets you combine multiple displays into one big display
sc.multidisplay = {}

---Creates a multidisplay. Displays are ordered row by row (left to right, top to bottom).
---Errors if columns * rows ~= #displays, if no displays are given, or if any display has a different resolution or size than the first.
---@param displays Display[] The displays
---@param columns integer The number of displays horizontally
---@param rows integer The number of displays vertically
---@return MultiDisplay multidisplay The multidisplay
function sc.multidisplay.new(displays, columns, rows) end

---Draws outline (TTF/OTF) fonts on displays. Text can contain color codes like "#ff0000" ("##" draws a single "#").
sc.ascfont = {}

---Gets the names of all available fonts (including fonts that are not loaded yet)
---@return string[] fontNames The names of all available fonts
function sc.ascfont.getFontNames() end

---Gets the data of a font. The returned table is a copy.
---Fonts are only loaded the first time they are used to draw or measure text; until then this returns nil, "Font is not loaded!".
---@param fontName string The name of the font
---@return ASCFont? fontData The font data, or nil if not found / not loaded
---@return string? error "Font not found!" or "Font is not loaded!", or nil on success
function sc.ascfont.getFontInfo(fontName) end

---Calculates the size text would take up when drawn. Errors if the font doesn't exist.
---@param fontName string The name of the font
---@param text string The text to measure
---@param fontSize number The font size
---@param rotation number? The rotation of the text in degrees. Defaults to 0
---@param maxWidth number? The width at which the text wraps. Defaults to no wrapping
---@param coloredMode boolean? If true, color codes are removed before measuring. Defaults to false
---@return number width The width of the text
---@return number height The height of the text
function sc.ascfont.calcTextSize(fontName, text, fontSize, rotation, maxWidth, coloredMode) end

---Draws text on a display. Wraps at the display's right edge and rotates around the text's center. Errors if the font doesn't exist.
---@param display Display The display to draw on
---@param xOffset number The x-coordinate of the top-left corner of the text
---@param yOffset number The y-coordinate of the top-left corner of the text
---@param text string The text to draw
---@param fontName string The font name to use
---@param color string|Color The color of the text
---@param rotation number The rotation of the text in degrees (passing nil currently errors)
---@param fontSize number The size of the font to use
---@param colorToggled boolean? If true, color codes in the text are used. Defaults to true
function sc.ascfont.drawText(display, xOffset, yOffset, text, fontName, color, rotation, fontSize, colorToggled) end

---Adds `drawASCFText` and `calcASCFTextSize` to a display-like table (modified in place). Real displays already have them.
---The table must have `getDimensions` and `drawFilledTriangle` functions (e.g. a VirtualDisplay).
---@param display table The display-like table
function sc.ascfont.applyDisplayFunctions(display) end

-- Lets you generate QR codes
sc.qrcode = {}

---Generates a QR code. The version (size) is chosen automatically. Errors if errorCorrection is outside 1-4 or the data is too long.
---The result starts at (1, 1), is `version * 4 + 17` pixels wide/high, has no quiet zone, and uses "000000" (dark) / "FFFFFF" (light).
---@param string string The data to put in the QR code
---@param errorCorrection integer The error correction level 1-4 (L, M, Q, H)
---@return PixelTable pixelTable The QR code
function sc.qrcode.generate(string, errorCorrection) end

---@class NBSData Parsed NBS song data
---@field header table The song header (songLength, layerCount, songName, songAuthor, songOriginalAuthor, songDescription, songTempo, ...)
---@field noteBlocks table[] All note blocks ({tick, layer, instrument, key, ...})
---@field isOpenNBS boolean Whether the file uses the OpenNBS format

---@class NBSPlayer A player for NBS songs.
local NBSPlayer = {}

---Plays the notes at the current position and advances based on the song's tempo. Call every tick.

function NBSPlayer:update() end

---Starts the player from the beginning. Errors if already playing.
function NBSPlayer:start() end

---Stops the player. Errors if the player isn't playing.
function NBSPlayer:stop() end

---Returns true if the player is playing.
---@return boolean isPlaying Whether the player is playing
function NBSPlayer:isPlaying() end

---Gets the current playback position (starts at 1, scaled to 40 TPS, may be fractional)
---@return number tick The current position
function NBSPlayer:getCurrentTick() end

---Returns true if the song loops.
---@return boolean isLooped Whether the song loops
function NBSPlayer:isLooped() end

---Sets whether the song loops.
---@param looped boolean The new looped state
function NBSPlayer:setLooped(looped) end

-- A library that lets you play songs in the NBS (Note Block Studio) format.
sc.nbs = {}

---Parses an NBS file (classic or OpenNBS, detected automatically). Errors on invalid data.
---@param nbsData string The raw NBS data
---@return NBSData data The parsed song
function sc.nbs.loadNBS(nbsData) end

---Creates a player that plays a parsed song on a speaker (only instruments 0-9 are played).
---@param nbsData NBSData The parsed song from loadNBS
---@param speaker Speaker The speaker to play on
---@return NBSPlayer nbsPlayer The player
function sc.nbs.createPlayer(nbsData, speaker) end

---The LZ4 module lets you compress/decompress data with the LZ4 block format (no frame header).
sc.lz4 = {}

---Decompresses LZ4 block data
---@param input string The compressed data
---@return string data The decompressed data
function sc.lz4.decode(input) end

---Compresses data with LZ4 (can be slow for large inputs)
---@param input string The data to compress
---@return string data The compressed data
function sc.lz4.encode(input) end

---@class MIDIData Song data generated by the MIDI converter (Python/MIDIConverter)
---@field notes table[][] The notes per tick (40 TPS); each note is {pitch (0-1), instrument, durationTicks}
---@field instrumentMap table<string, integer> Maps MIDI instruments to Scrap Mechanic instruments (missing = 3, negative = muted)

---@class MIDIPlayer A MIDI player instance
---@field currentTick integer The current tick (starts at 0)
---@field playing boolean Whether the player is playing
---@field looped boolean Whether the song loops
---@field songData MIDIData The song data
---@field speakerId integer The ID of the speaker
local MIDIPlayer = {}

---Starts the song from the beginning. Errors with "Already playing!" if already playing.
function MIDIPlayer:start() end

---Stops the song and resets it. Errors with "Already not playing!" if not playing.
function MIDIPlayer:stop() end

---Returns true if it is playing.
---@return boolean isPlaying Whether it is playing
function MIDIPlayer:isPlaying() end

---Sets whether the song loops.
---@param loop boolean Whether it should loop
function MIDIPlayer:toggleLoop(loop) end

---Returns true if the song loops.
---@return boolean isLooped Whether it loops
function MIDIPlayer:isLooped() end

---Plays the notes of the current tick and advances one tick. Call every tick.
function MIDIPlayer:update() end

---Library that lets you play MIDI songs (converted with the MIDI converter)
sc.midi = {}

---Creates a MIDI player
---@param data MIDIData Song data generated by the converter
---@param speaker Speaker The speaker to play on
---@return MIDIPlayer midiPlayer The MIDI player
function sc.midi.createPlayer(data, speaker) end

-- AES encryption library (supports 128, 192 and 256-bit keys)
sc.aes256 = {}

---Key length lookup: 128-bit key (16 bytes). Default.
sc.aes256.AES128 = 16
---Key length lookup: 192-bit key (24 bytes).
sc.aes256.AES192 = 24
---Key length lookup: 256-bit key (32 bytes).
sc.aes256.AES256 = 32

---Mode lookup: Electronic Codebook.
sc.aes256.ECBMODE = 1
---Mode lookup: Cipher Block Chaining. Default.
sc.aes256.CBCMODE = 2
---Mode lookup: Output Feedback.
sc.aes256.OFBMODE = 3
---Mode lookup: Cipher Feedback.
sc.aes256.CFBMODE = 4

---Encrypts data with a password. Random padding is added, so the output differs each time. The output is raw bytes.
---@param password string The password
---@param data string The data to encrypt
---@param keyLength AES256KeyLength? The key length (default sc.aes256.AES128)
---@param mode AES256Mode? The cipher mode (default sc.aes256.CBCMODE)
---@return string? encryptedData The encrypted data, or nil if mode is invalid
function sc.aes256.encrypt(password, data, keyLength, mode) end

---Decrypts data from sc.aes256.encrypt (keyLength and mode must match the ones used for encrypting).
---@param password string The password
---@param data string The encrypted data
---@param keyLength AES256KeyLength? The key length (default sc.aes256.AES128)
---@param mode AES256Mode? The cipher mode (default sc.aes256.CBCMODE)
---@return string? decryptedData The decrypted data, or nil if decryption failed (e.g. wrong password)
function sc.aes256.decrypt(password, data, keyLength, mode) end

-- Functions related to the computer's power consumption and input
sc.power = {}

---Gets the total power the computer needs (its own usage plus its connected components), in kW.
---NOTE: The name is spelled `getConsumtion` in the API.
---@return number consumption Total power needed in kW
function sc.power.getConsumtion() end

---Gets the total power the computer is receiving, in kW.
---@return number receivingPower Total receiving power in kW
function sc.power.getReceivingPower() end

----------------------------------------------------------------------------------------------------
---                                                                                              ---
---   ██████╗ ██████╗ ███╗   ███╗██████╗  ██████╗ ███╗   ██╗███████╗███╗   ██╗████████╗███████╗  ---
---  ██╔════╝██╔═══██╗████╗ ████║██╔══██╗██╔═══██╗████╗  ██║██╔════╝████╗  ██║╚══██╔══╝██╔════╝  ---
---  ██║     ██║   ██║██╔████╔██║██████╔╝██║   ██║██╔██╗ ██║█████╗  ██╔██╗ ██║   ██║   ███████╗  ---
---  ██║     ██║   ██║██║╚██╔╝██║██╔═══╝ ██║   ██║██║╚██╗██║██╔══╝  ██║╚██╗██║   ██║   ╚════██║  ---
---  ╚██████╗╚██████╔╝██║ ╚═╝ ██║██║     ╚██████╔╝██║ ╚████║███████╗██║ ╚████║   ██║   ███████║  ---
---   ╚═════╝ ╚═════╝ ╚═╝     ╚═╝╚═╝      ╚═════╝ ╚═╝  ╚═══╝╚══════╝╚═╝  ╚═══╝   ╚═╝   ╚══════╝  ---
---                                                                                              ---
----------------------------------------------------------------------------------------------------

---Base class for all components. Every function of a component errors with "Cannot find component!" once the component is no longer connected to anything.
---@class Component
local Component = {}

---Returns the ID of the component (the ID of its shape).
---@return integer id The ID of the component.
function Component.getId() end

---The camera lets you take pictures of the world or render live video to a display. It casts a ray (as a multicast)
---for every pixel instead of doing real raytracing.
---
---Frames are drawn starting at pixel (1, 1) plus the offsets from setOffsetX/setOffsetY. Call display.update() afterwards.
---@class Camera : Component
local Camera = {}

---A function that decides the color of each pixel for customFrame/customVideo.
---result is a RaycastResult in the unsafe environment, or a table with directionWorld, fraction, normalLocal, normalWorld,
---originWorld, pointLocal, pointWorld, type, valid, material and color in the safe environment.
---x and y are the pixel coordinates in the frame (without the camera's offset). Return a Color, or nil for black.
---@alias CameraDrawer fun(hit: boolean, result: RaycastResult|table, x: integer, y: integer): Color?

---Takes a picture and draws it on the display.
---@param display Display The display to draw on
---@param width   integer? The width of the frame (defaults to the display's width)
---@param height  integer? The height of the frame (defaults to the display's height)
function Camera.frame(display, width, height) end

---Takes a picture with shadows, a visible sun and smoother terrain colors, and draws it on the display. Much heavier on the CPU.
---@param display Display The display to draw on
---@param width   integer? The width of the frame (defaults to the display's width)
---@param height  integer? The height of the frame (defaults to the display's height)
function Camera.advancedFrame(display, width, height) end

---Takes a depth picture and draws it on the display. Pixel brightness is focalLength / distance, so everything closer than focalLength meters is white. Pixels that hit nothing are black.
---@param display     Display The display to draw on
---@param focalLength integer The distance in meters up to which pixels are fully bright
---@param width       integer? The width of the frame (defaults to the display's width)
---@param height      integer? The height of the frame (defaults to the display's height)
function Camera.depthFrame(display, focalLength, width, height) end

---Takes a masked picture and draws it on the display. Hits of a type in the mask are white, other hits are dark gray (both shaded), and pixels that hit nothing are black.
---@param display Display The display to draw on
---@param mask    string|string[] The sm.physics.types value(s) to highlight
---@param width   integer? The width of the frame (defaults to the display's width)
---@param height  integer? The height of the frame (defaults to the display's height)
function Camera.maskedFrame(display, mask, width, height) end

---Takes a picture using a custom drawer function that decides the color of every pixel.
---@param display Display The display to draw on
---@param drawer  CameraDrawer The drawer function
---@param width   integer? The width of the frame (defaults to the display's width)
---@param height  integer? The height of the frame (defaults to the display's height)
function Camera.customFrame(display, drawer, width, height) end

---Like frame, but each call only renders one vertical slice that is sliceWidth pixels wide, moving left to right. Call it every tick for live video.
---@param display    Display The display to draw on
---@param sliceWidth integer The width of each slice in pixels. Bigger slices refresh faster but cost more performance.
---@param width      integer? The width of the video (defaults to the display's width)
---@param height     integer? The height of the video (defaults to the display's height)
function Camera.video(display, sliceWidth, width, height) end

---Like video, but rendered like advancedFrame (with shadows). Much heavier on the CPU.
---@param display    Display The display to draw on
---@param sliceWidth integer The width of each slice in pixels. Bigger slices refresh faster but cost more performance.
---@param width      integer? The width of the video (defaults to the display's width)
---@param height     integer? The height of the video (defaults to the display's height)
function Camera.advancedVideo(display, sliceWidth, width, height) end

---Like video, but uses a custom drawer function that decides the color of every pixel.
---@param display    Display The display to draw on
---@param drawer     CameraDrawer The drawer function
---@param sliceWidth integer The width of each slice in pixels. Bigger slices refresh faster but cost more performance.
---@param width      integer? The width of the video (defaults to the display's width)
---@param height     integer? The height of the video (defaults to the display's height)
function Camera.customVideo(display, drawer, sliceWidth, width, height) end

---Sets how far the camera can see in meters. Defaults to 250.
---@param range integer The range in meters (must be above 0)
function Camera.setRange(range) end

---Sets how far away objects can be to still cast shadows in the advanced functions. Defaults to 100. Higher values cost more performance.
---@param shadowRange integer The shadow range in meters
function Camera.setShadowRange(shadowRange) end

---Sets the horizontal field of view of the camera in degrees. Defaults to 50.
---@param fov integer The FOV in degrees (above 0, at most 120)
function Camera.setFov(fov) end

---Sets the x offset that is added to every pixel the camera draws. Defaults to 0.
---@param xOffset integer The x offset
function Camera.setOffsetX(xOffset) end

---Sets the y offset that is added to every pixel the camera draws. Defaults to 0.
---@param yOffset integer The y offset
function Camera.setOffsetY(yOffset) end

---Sets the raycast filter used for every ray of the camera, including shadow rays. Defaults to sm.physics.filter.all.
---@param raycastFilter integer The raycast filter (see sm.physics.filter)
function Camera.setFilter(raycastFilter) end

---@class Display : Component The display works like a monitor in Scrap Mechanic, letting you draw anything on it with a computer. Drawing is queued until you call update().
local Display = {}

---Draws a pixel.
---@param x number The x-coordinate
---@param y number The y-coordinate
---@param color MultiColorType The color
function Display.drawPixel(x, y, color) end

---Draws pixels from a table. Errors if an entry is missing x, y or color, or if x or y is not a number.
---@param tbl PixelTable The table of pixels
function Display.drawFromTable(tbl) end

---Clears the display and fills it with a color. Also removes all drawing instructions queued before it.
---@param color MultiColorType The new background color (defaults to black)
function Display.clear(color) end

---Draws a line from point A to point B.
---@param x number The first point on the x-axis
---@param y number The first point on the y-axis
---@param x1 number The second point on the x-axis
---@param y1 number The second point on the y-axis
---@param color MultiColorType The color of the line
function Display.drawLine(x, y, x1, y1, color) end

---Draws the outline of a circle.
---@param x number The x-coordinate of the center
---@param y number The y-coordinate of the center
---@param radius number The radius of the circle
---@param color MultiColorType The color of the circle
function Display.drawCircle(x, y, radius, color) end

---Draws a filled circle.
---@param x number The x-coordinate of the center
---@param y number The y-coordinate of the center
---@param radius number The radius of the circle
---@param color MultiColorType The color of the filled circle
function Display.drawFilledCircle(x, y, radius, color) end

---Draws the outline of a rectangle.
---@param x number The x-coordinate of the top-left corner
---@param y number The y-coordinate of the top-left corner
---@param width number The width of the rectangle
---@param height number The height of the rectangle
---@param color MultiColorType The color of the rectangle
function Display.drawRect(x, y, width, height, color) end

---Draws a filled rectangle.
---@param x number The x-coordinate of the top-left corner
---@param y number The y-coordinate of the top-left corner
---@param width number The width of the rectangle
---@param height number The height of the rectangle
---@param color MultiColorType The color of the filled rectangle
function Display.drawFilledRect(x, y, width, height, color) end

---Draws the outline of a triangle.
---@param x1 number The 1st point on the x-axis
---@param y1 number The 1st point on the y-axis
---@param x2 number The 2nd point on the x-axis
---@param y2 number The 2nd point on the y-axis
---@param x3 number The 3rd point on the x-axis
---@param y3 number The 3rd point on the y-axis
---@param color MultiColorType The color of the triangle
function Display.drawTriangle(x1, y1, x2, y2, x3, y3, color) end

---Draws a filled triangle.
---@param x1 number The 1st point on the x-axis
---@param y1 number The 1st point on the y-axis
---@param x2 number The 2nd point on the x-axis
---@param y2 number The 2nd point on the y-axis
---@param x3 number The 3rd point on the x-axis
---@param y3 number The 3rd point on the y-axis
---@param color MultiColorType The color of the triangle
function Display.drawFilledTriangle(x1, y1, x2, y2, x3, y3, color) end

---Draws text using a bitmap font. "\n" starts a new line; a character that would pass the x-coordinate maxWidth moves to the next line.
---@param x number The x-coordinate
---@param y number The y-coordinate
---@param text any The text to draw (converted with tostring)
---@param color MultiColorType The color of the text (defaults to "EEEEEE")
---@param fontName string? The name of the font (defaults to the default font). Errors if the font doesn't exist.
---@param maxWidth integer? The x-coordinate at which the text wraps (defaults to the display's width)
---@param wordWrappingEnabled boolean? Whether the text should wrap
function Display.drawText(x, y, text, color, fontName, maxWidth, wordWrappingEnabled) end

---Draws a filled shape through the given points. The values in points are rounded in place.
---Errors if there are more than 64 numbers, an odd amount of numbers, or a non-number value.
---@param points PointTable The points of the shape
---@param color MultiColorType The color of the shape
function Display.drawWithPoints(points, color) end

---Projects a world position onto the display as seen from a camera position. The result is not rounded or clamped.
---@param cameraPosition Vec3 The position of the viewer in world space
---@param worldPosition Vec3 The world position to project
---@return number x The x-coordinate on the display
---@return number y The y-coordinate on the display
function Display.screenCoordinateFromWorldPosition(cameraPosition, worldPosition) end

---Draws an image on the display starting at (1, 1). Images are loaded from the DisplayImages folder of the mod; you can make your own with the PNG to pixel data converter included in the mod.
---The image file is a JSON list of colors ordered column by column (top to bottom, then the next column).
---@param width integer The width of the image
---@param height integer The height of the image
---@param path string The path of the image. Use "example.json" to load the example image (256x256). Errors if the file doesn't exist.
---@param customSearch boolean? If true, path is a full file path instead of a path inside the DisplayImages folder
function Display.loadImage(width, height, path, customSearch) end

---Returns the resolution of the display in pixels.
---@return integer width The width of the display
---@return integer height The height of the display
function Display.getDimensions() end

---Returns the size of the display in blocks. The height is the display's scale; the width is the height multiplied by width / height.
---@return number width The width of the display
---@return number height The height of the display
function Display.getSize() end

---Hides the display for all players.
function Display.hide() end

---Shows the display again after it was hidden.
function Display.show() end

---Sets the render distance of the display. Players further away than this don't see it. Defaults to 10.
---@param distance number The render distance in meters
function Display.setRenderDistance(distance) end

---Enables or disables the touch screen. Errors on aircraft displays.
---@param bool boolean If true, players can touch the display with the interact or tinker key
function Display.enableTouchScreen(bool) end

---Returns the latest touch data from any player. Becomes nil one tick after the touch is released.
---@return TouchData? touchData The latest touch data, or nil if nobody is touching the display
function Display.getTouchData() end

---Returns the touch data of every player currently touching the display.
---@return TouchTable touchTable The touch data of every player, keyed by player name
function Display.getTouchTable() end

---Sends all queued drawing instructions to the display. Nothing is sent if nothing changed since the last update.
function Display.update() end

---Automatically updates the display every tick. Not recommended, as it can be very laggy.
---@param bool boolean Whether auto-update is enabled
function Display.autoUpdate(bool) end

---@deprecated
---Does nothing. The display optimizes itself automatically.
function Display.optimize() end

---@deprecated
---Does nothing. Only kept so old code doesn't break.
---@param buffer integer Ignored
function Display.setMaxBuffer(buffer) end

---Sets the optimization threshold (0 - 1). Lower values give better quality but less optimization, higher values give better optimization at the cost of quality. Defaults to 0.01.
---@param threshold number The new threshold
function Display.setOptimizationThreshold(threshold) end

---Returns the current optimization threshold (0 - 1).
---@return number threshold The current optimization threshold
function Display.getOptimizationThreshold() end

---Calculates the size of text drawn with drawText.
---@param text string The text to measure
---@param font string? The font to use (defaults to the default font). Errors if the font doesn't exist.
---@param maxWidth integer? The width before the text wraps (defaults to the display's width)
---@param wordWrappingEnabled boolean? Whether the text wraps (defaults to true)
---@param dynamicHeight boolean? If true, the height is the tallest character in the text instead of the font's height. Only works if word wrapping is disabled. Defaults to false.
---@return integer width The width of the text
---@return integer height The height of the text
function Display.calcTextSize(text, font, maxWidth, wordWrappingEnabled, dynamicHeight) end

---Draws text with a scalable ASCF font. Wraps at the right edge of the display and stops at the bottom edge.
---@param x number The x-coordinate
---@param y number The y-coordinate
---@param text string The text to draw
---@param fontName string The name of the ASCF font (see sc.ascfont.getFontNames). Errors if the font doesn't exist.
---@param color string|Color The color of the text
---@param rotation number The rotation in degrees around the text's center. Passing nil errors; use 0 for no rotation.
---@param fontSize number The size of the font in pixels
---@param colorToggled boolean? Whether color codes like "#ff0000" in the text are applied ("##" draws a literal "#"). Defaults to true.
function Display.drawASCFText(x, y, text, fontName, color, rotation, fontSize, colorToggled) end

---Calculates the size of text drawn with drawASCFText. Same as sc.ascfont.calcTextSize.
---@param fontName string The name of the ASCF font. Errors if the font doesn't exist.
---@param text string The text to measure
---@param fontSize number The size of the font in pixels
---@param rotation number? The rotation in degrees (defaults to 0)
---@param maxWidth number? The width before the text wraps (defaults to no wrapping)
---@param coloredMode boolean? Whether color codes are removed from the text before measuring (defaults to false)
---@return number width The width of the text
---@return number height The height of the text
function Display.calcASCFTextSize(fontName, text, fontSize, rotation, maxWidth, coloredMode) end

---Requests a snapshot of the pixels currently shown on the display. The snapshot is taken on the next tick; getPixel reads from it.
function Display.takeSnapshot() end

---Returns the color of a pixel from the last snapshot taken with takeSnapshot.
---@param x integer The x-coordinate
---@param y integer The y-coordinate
---@return Color? color The color of the pixel, or nil if the snapshot has no data for it
function Display.getPixel(x, y) end

---@class GPS : Component A GPS gives you position, rotation, velocity, acceleration and more.
local GPS = {}

---Returns the current GPS data.
---@return GPSData gpsData The GPS data
function GPS.getGPSData() end

---@class Harddrive : Component A drive stores data permanently. You can also interact with it in-game to edit its data as JSON.
local Harddrive = {}

---Loads the data stored on the drive. A new drive contains an empty table.
---@return table|string|number|boolean|nil contents A copy of the drive's contents
function Harddrive.load() end

---Saves data to the drive, replacing its contents. Tables must be JSON-safe, otherwise it errors with "Cannot save data! Data contains invalid value types!".
---@param data table|string|number|boolean|nil The data to save
function Harddrive.save(data) end

---@class HologramObject A 3D object rendered by a hologram. Once deleted, every function except isDeleted errors.
local HologramObject = {}

---Gets the ID of the object.
---@return integer id The ID of the object
function HologramObject.getId() end

---Gets the UUID of the shape the object is rendered as.
---@return Uuid uuid The UUID of the object
function HologramObject.getUUID() end

---Gets the position of the object, in blocks relative to the hologram.
---@return Vec3 position The position of the object
function HologramObject.getPosition() end

---Gets the rotation of the object.
---@return Quat rotation The rotation of the object
function HologramObject.getRotation() end

---Gets the scale of the object.
---@return Vec3 scale The scale of the object
function HologramObject.getScale() end

---Gets the color of the object. Colors are stored as hex strings, even when set with a Color.
---@return string color The color of the object as a hex string
function HologramObject.getColor() end

---Changes the shape the object is rendered as. Errors if the UUID is nil or isn't assigned to any shape.
---@param value string|Uuid The new UUID
function HologramObject.setUUID(value) end

---Sets the position of the object.
---@param value Vec3 The new position
function HologramObject.setPosition(value) end

---Sets the rotation of the object. A Vec3 is treated as Euler angles in degrees.
---@param value MultiRotationType The new rotation
function HologramObject.setRotation(value) end

---Sets the scale of the object.
---@param value Vec3 The new scale
function HologramObject.setScale(value) end

---Sets the color of the object.
---@param value MultiColorTypeNonNil The new color
function HologramObject.setColor(value) end

---Deletes this hologram object. You will no longer be able to use any of its functions, except `isDeleted`. Errors if the object is already deleted.
function HologramObject.delete() end

---Returns true if the object has been deleted.
---@return boolean isDeleted If true, the object is deleted. Otherwise, it is not deleted.
function HologramObject.isDeleted() end

---@class Hologram : Component A hologram that lets you show 3D objects! Positions and scales are in blocks, relative to the hologram (Y is up).
local Hologram = {}

---Creates a cube object. Errors if the maximum number of objects (Configurator) has been reached.
---@param position Vec3 The position of the object
---@param rotation MultiRotationType The rotation of the object (a Vec3 is Euler angles in degrees)
---@param scale Vec3 The scale of the object
---@param color MultiColorTypeNonNil The color of the object
---@return integer id The ID of the object
function Hologram.createCube(position, rotation, scale, color) end

---Creates a sphere object. Errors if the maximum number of objects (Configurator) has been reached.
---@param position Vec3 The position of the object
---@param rotation MultiRotationType The rotation of the object (a Vec3 is Euler angles in degrees)
---@param scale Vec3 The scale of the object
---@param color MultiColorTypeNonNil The color of the object
---@return integer id The ID of the object
function Hologram.createSphere(position, rotation, scale, color) end

---Creates an object rendered as any shape (from the game or any loaded mod) by UUID.
---Errors if the UUID is nil, isn't a shape, or the maximum number of objects has been reached.
---@param uuid Uuid|string The UUID of the shape
---@param position Vec3 The position of the object
---@param rotation MultiRotationType The rotation of the object (a Vec3 is Euler angles in degrees)
---@param scale Vec3 The scale of the object
---@param color MultiColorTypeNonNil The color of the object
---@return integer id The ID of the object
function Hologram.createCustomObject(uuid, position, rotation, scale, color) end

---Creates objects for every block, part and joint of a blueprint, centered on top of the hologram.
---Errors if the blueprint can't be parsed into a table.
---@param blueprintJson table|string The blueprint, as a JSON string or a parsed table
---@param scale number? The scale relative to the real size, 1 is 1:1. Defaults to 0.25
---@param offsetPosition Vec3? An offset added to every object's position. Defaults to sm.vec3.zero()
---@param offsetRotation MultiRotationType? The rotation of the whole blueprint. Defaults to no rotation
---@return integer[] ids The IDs of all created objects
function Hologram.createBlueprint(blueprintJson, scale, offsetPosition, offsetRotation) end

---Gets an object by its ID.
---@param index integer The ID of the object
---@return HologramObject? object The object, or nil if it doesn't exist
function Hologram.getObject(index) end

---@class Keyboard : Component A virtual keyboard that allows you to type. The computer can read one character at a time.
local Keyboard = {}

---Returns the latest keystroke. If it returns "backSpace" (capitalization matters!), the user pressed the backspace key.
---Returns an empty string if no key has been pressed yet. Note that ScrapComputers cannot detect all characters!
---@return "backSpace"|string keystroke The latest keystroke
function Keyboard.getLatestKeystroke() end

---Returns true if a key has just been pressed. This stays true for about 2 ticks after each keystroke.
---@return boolean isPressed Whether a key has just been pressed
function Keyboard.isPressed() end

---@class Laser : Component A laser is like a sensor in Scrap Mechanic, but it works with a computer and has more features than a normal one.
local Laser = {}

---Sets the laser's maximum distance in meters (1000 by default). Must be greater than 0 and less than 100000.
---@param distance number The distance to set for the laser
function Laser.setDistance(distance) end

---Gets the result of the laser's latest ray cast.
---@return boolean hit If the laser has hit something
---@return LaserData data The laser data
function Laser.getLaserData() end

---Shows or hides the laser's beam. The laser keeps detecting either way.
---@param bool boolean True to show the beam, false to hide it
function Laser.toggleLaser(bool) end

---Returns true if the laser beam is visible, false if invisible.
---@return boolean bool If the laser beam is visible
function Laser.isBeamEnabled() end

---Sets whether the laser ignores the body it is placed on (off by default).
---@param bool boolean If true, the laser will ignore the current body
function Laser.ignoreCurrentBody(bool) end

---@class Motor : Component Allows you to control velocities and lengths of bearings and pistons!
local Motor = {}

---Sets the speed of the bearing(s). With a target angle set, this is the speed used to reach it.
---@param speed number The speed to set for the bearing(s), in degrees per second. Cannot be infinite.
function Motor.setBearingSpeed(speed) end

---Sets the target angle of the bearing(s). Set it to nil to make the bearing(s) spin continuously at the bearing speed.
---@param angle number? The angle to set for the bearing(s), in degrees, or nil. Cannot be infinite.
function Motor.setBearingAngle(angle) end

---Sets the speed of the piston(s).
---@param speed number The speed to set for the piston(s). Negative values are treated as positive. Cannot be infinite.
function Motor.setPistonSpeed(speed) end

---Sets the torque of the bearing(s).
---@param torque number The torque to set for the bearing(s). Cannot be negative or infinite, or else an error is thrown.
function Motor.setTorque(torque) end

---Sets the target length of the piston(s).
---@param length number The length to set for the piston(s). Cannot be negative or infinite, or else an error is thrown.
function Motor.setLength(length) end

---Sets the force of the piston(s).
---@param force number The force to set for the piston(s). Negative values are treated as positive. Cannot be infinite.
function Motor.setForce(force) end

---Gets the bearing's current angle. Errors unless exactly 1 bearing is connected (spring bearings count as bearings too).
---@return number angle The current angle, in degrees.
function Motor.getCurrentAngle() end

---Gets the piston's current length. Errors unless exactly 1 piston is connected.
---@return number length The current length
function Motor.getCurrentLength() end

---@class Radar : Component The radar allows you to scan for creations, players and units in front of it.
local Radar = {}

---Scans for targets and returns them.
---@return RadarTarget[] targets The list of detected targets (empty if none)
function Radar.getTargets() end

---Sets the vertical scan angle (30 by default). Errors if it is not between 10 and 90 degrees (inclusive).
---@param angle number The vertical scan angle, in degrees
function Radar.setVerticalScanAngle(angle) end

---Sets the horizontal scan angle (30 by default). Errors if it is not between 10 and 90 degrees (inclusive).
---@param angle number The horizontal scan angle, in degrees
function Radar.setHorizontalScanAngle(angle) end

---@class RadarWarningReceiver : Component Allows you to detect radars that are actively targeting your creation.
local RadarWarningReceiver = {}

---Gets the world positions of the radars that are actively targeting the creation (detected it within the last 2 seconds).
---In survival (or with Survival Behaviors enabled), every position is offset by 10 meters in a random direction.
---@return Vec3[]? radarPositions The positions of the targeting radars, or nil if none
function RadarWarningReceiver.getTargets() end

---@class SeatController : Component Allows you to read and control a connected seat.
local SeatController = {}

---Gets the seat data and returns it.
---@return SeatData? data The seat data. Nil if no seat has been connected
function SeatController.getSeatData() end

---Gets the seated character's camera data.
---@return CameraData? data The seated character's camera data. Nil if no seat has been connected
function SeatController.getCameraData() end

---Gets data for all joints connected to the seat (only joints with their bearing enabled; no pistons).
---@return JointData[]? data The connected joints' data. Nil if no seat has been connected
function SeatController.getJointData() end

---Gets the current angles of the joints connected to the seat, in the same order as getJointData.
---@return number[]? angles The current joint angles, in radians. Nil if no seat has been connected
function SeatController.getSteeringAngles() end

---Presses a button (hotbar slot) of the seat. Errors if the index is negative.
---@param index integer The index of the button to press, starting at 0.
---@return true? success True if the press succeeded, otherwise nil (also if no seat has been connected)
function SeatController.pressButton(index) end

---Releases a button (hotbar slot) of the seat. Errors if the index is negative.
---@param index integer The index of the button to release, starting at 0.
---@return true? success True if the release succeeded, otherwise nil (also if no seat has been connected)
function SeatController.releaseButton(index) end

---@class Speaker : Component The speaker allows you to play any kind of sound, and we mean anything!
local Speaker = {}

---Plays a short beep (10 ticks).
function Speaker.beep() end

---Plays a long beep (25 ticks).
function Speaker.longBeep() end

---Plays a note with one of the 10 built-in instruments.
---0 = Dance bass, 1 = Dance drum, 2 = Dance lead, 3 = Dance pad, 4 = Piano,
---5 = Retro bass, 6 = Retro drum, 7 = Retro FM blip, 8 = Retro voice, 9 = Retro wild blip.
---@param pitch number The pitch of the note.
---@param note integer The instrument, from 0 to 9.
---@param durationTicks integer The duration of the note in ticks. Must be greater than 0.
function Speaker.playNote(pitch, note, durationTicks) end

---Plays any audio effect supported by ScrapComputers (see sc.audio.getAudioNames).
---Errors if the audio doesn't exist or the parameters are invalid.
---@param name string The name of the audio effect.
---@param params AudioEffectParameterList? The parameters for the audio effect. Defaults to none.
---@param durationTicks integer? The duration the sound will play in ticks. Defaults to 40.
function Speaker.playSound(name, params, durationTicks) end

---Stops all currently playing audio.
function Speaker.stopAllAudio() end

---@class Terminal : Component A terminal is like a display but with a keyboard attached. It is an easy method for creating consoles.
local Terminal = {}

---Adds a line to the terminal's output. Supports color codes like #ff0000; every "##" is replaced by "#".
---@param message any The message to send. Non-string values are converted to a string.
function Terminal.send(message) end

---Clears the terminal's output.
function Terminal.clear() end

---@deprecated This function does nothing.
function Terminal.clearInputHistory() end

---Checks if there are any unread inputs.
---@return boolean hasReceivedInputs Whether there are unread inputs.
function Terminal.receivedInputs() end

---Gets and removes the most recent unread input (newest first). Errors if there are no inputs.
---@return string input The user's inputted message.
function Terminal.getInput() end

---@class Antenna : Component Connected to a network port, it lets you send data wirelessly to other antennas with the same name. Get it with NetworkPort.getAntenna.
local Antenna = {}

---Gets the name of the antenna.
---@return string name The name of the antenna.
function Antenna.getName() end

---Sets (and saves) the name of the antenna. Errors if the name is not a string.
---@param name string The new name of the antenna.
function Antenna.setName(name) end

---Returns true if any other antenna in the world has the same name (the survival range limit is not checked).
---@return boolean hasConnection Whether another antenna with the same name exists.
function Antenna.hasConnection() end

---Gets the names of all other antennas in the world. In survival, only antennas within 2000 meters are listed.
---@return string[] discoveredAntennas The names of all discovered antennas (may contain duplicates).
function Antenna.scanAntennas() end

---@class NetworkPort : Component The network port is used to send and receive data. Connect it to another network port (wired) or an antenna (wireless).
local NetworkPort = {}

---Gets the connected antenna and returns it.
---@return Antenna? antenna The connected antenna, or nil if no antenna is connected.
function NetworkPort.getAntenna() end

---Returns true if the network port is connected to another network port or an antenna. Note that if an antenna is connected, this always returns true. For antenna connections, use `Antenna.hasConnection` instead.
---@return boolean hasConnection Whether a network port or antenna is connected.
function NetworkPort.hasConnection() end

---Sends a packet to the connected network port, or (through the connected antenna) to the network ports of all other antennas with the same name.
---Tables are copied unless the "Network Table References" setting is enabled. Errors if nothing is connected.
---@param data any The data to send.
function NetworkPort.sendPacket(data) end

---Sends a packet to the first antenna found with the given name. The name does not have to match the connected antenna's name.
---Errors if no antenna is connected or no antenna with that name exists.
---@param name string The name of the antenna to send the packet to.
---@param data any The data to send.
function NetworkPort.sendPacketToAntenna(name, data) end

---Returns the total number of unread packets in the buffer.
---@return integer totalPackets The number of unread packets.
function NetworkPort.getTotalPackets() end

---Reads and removes the oldest packet from the buffer. Errors if there are no packets.
---@return any data The received packet data.
function NetworkPort.receivePacket() end

---Clears all unread packets from the buffer.
function NetworkPort.clearPackets() end

---@class Light : Component A component which lets you set and get its own color.
local Light = {}

---Gets the color of the light.
---@return Color color The current color
function Light.getColor() end

---Sets the color of the light. Strings and numbers are converted with sm.color.new (e.g. "ff0000" or 0xff0000ff).
---@param color Color|string|number The new color
function Light.setColor(color) end

---@class GravityController : Component
---A component that changes the gravity of the creation it is placed on. Disabled with a multiplier of 1 by default; resets to that on power loss.
local GravityController = {}

---Sets whether the gravity multiplier is applied.
---@param bool boolean Whether the gravity multiplier is applied.
function GravityController.setGravityEnabled(bool) end

---Sets the gravity multiplier for the creation. Only has an effect while enabled with setGravityEnabled.
---@param multiplier number The gravity multiplier. 0 is no gravity, 1 is normal gravity, negative values make the creation fall upwards.
function GravityController.setMultiplier(multiplier) end

---Returns the current gravity multiplier.
---@return number multiplier The current gravity multiplier.
function GravityController.getMultiplier() end

---Returns the mass of the body the gravity controller is placed on, divided by 10.
---@return number mass The body mass divided by 10.
function GravityController.getBodyMass() end

---Returns the total mass of the creation the gravity controller is placed on, divided by 10.
---@return number mass The creation mass divided by 10.
function GravityController.getCreationMass() end

---@class CollisionDetector : Component Detects collisions and melee hits on the component.
local CollisionDetector = {}

---Returns the latest collision event.
---@return CollisionEvent? collisionEvent The latest collision event, or nil if there has been none yet.
function CollisionDetector.getLastCollisionEvent() end

---Returns the latest melee event.
---@return MeleeEvent? meleeEvent The latest melee event, or nil if there has been none yet.
function CollisionDetector.getLastMeleeEvent() end

---Returns true if the component collided with something this tick.
---@return boolean isColliding Whether the component is colliding.
function CollisionDetector.isColliding() end

---Returns true if the component was hit by a melee attack this tick.
---@return boolean isMeleeing Whether the component is being hit.
function CollisionDetector.isMeleeing() end

-----------------------------------------------------------------------------------------------------------------
---                                                                                                           ---
--- ██████╗  ██████╗ ██╗    ██╗███████╗██████╗     ███████╗ ██████╗ ██████╗ ██╗   ██╗ ██████╗███████╗███████╗ ---
--- ██╔══██╗██╔═══██╗██║    ██║██╔════╝██╔══██╗    ██╔════╝██╔═══██╗██╔══██╗██║   ██║██╔════╝██╔════╝██╔════╝ ---
--- ██████╔╝██║   ██║██║ █╗ ██║█████╗  ██████╔╝    ███████╗██║   ██║██████╔╝██║   ██║██║     █████╗  ███████╗ ---
--- ██╔═══╝ ██║   ██║██║███╗██║██╔══╝  ██╔══██╗    ╚════██║██║   ██║██╔══██╗██║   ██║██║     ██╔══╝  ╚════██║ ---
--- ██║     ╚██████╔╝╚███╔███╔╝███████╗██║  ██║    ███████║╚██████╔╝██║  ██║╚██████╔╝╚██████╗███████╗███████║ ---
--- ╚═╝      ╚═════╝  ╚══╝╚══╝ ╚══════╝╚═╝  ╚═╝    ╚══════╝ ╚═════╝ ╚═╝  ╚═╝ ╚═════╝  ╚═════╝╚══════╝╚══════╝ ---
---                                                                                                           ---
-----------------------------------------------------------------------------------------------------------------

---A PowerSource class that serves as the base for all power source types. Power is in kW, energy in kWh.
---@class PowerSource : Component
local PowerSource = {}

---Retrieves the name of the power source type.
---@return "Generator"|"Battery"|"Breaker"|"Solar Panel" name The name of the power source type
function PowerSource.getName() end

---Returns the statistics of the power source, which vary between power sources. A breaker returns an empty table.
---See GeneratorStats, BatteryStats and SolarPanelStats.
---@return GeneratorStats|BatteryStats|SolarPanelStats|table stats The statistics of the power source
function PowerSource.getStats() end

---@class GeneratorStats A table containing the statistics of a generator power source.
---@field efficiency number The fraction of mechanical power turned into electricity (0 to 1)
---@field maxResistance number The resistance when the handle is at 1

---A PowerSource component that generates power from the RPM of a connected bearing.
---@class Generator : PowerSource
local Generator = {}

---Returns the power currently being generated.
---@return number power The generated power (kW)
function Generator.getPower() end

---Returns how much of the generated power is being used.
---@return number power The used power (kW)
function Generator.getUsedPower() end

---Sets the handle position, which sets the generator's resistance. Applied on the next tick.
---Note: Higher values require more torque to maintain RPM, but produce more power.
---@param handlePosition number A value between 0 (minimum) and 1 (maximum). Values outside are clamped.
function Generator.setHandlePosition(handlePosition) end

---Retrieves the current handle position of the generator. Errors if the handle has never been moved.
---@return number handlePosition A value between 0 and 1 representing the current handle position.
function Generator.getHandlePosition() end

---A PowerSource component that lets power through only while it is active (on).
---@class Breaker : PowerSource
local Breaker = {}

---Returns the current state of the breaker.
---@return boolean isActive True if the breaker is active (on), false if inactive (off).
function Breaker.isActive() end

---Returns the power currently being transferred through the breaker.
---@return number power The transferred power (kW)
function Breaker.getPowerTransfer() end

---@class BatteryStats A table containing the statistics of a battery power source.
---@field dischargeRate number The power the battery supplies while it has charge (kW)
---@field chargeRate number The maximum power the battery charges with (kW)
---@field maxCapacity number The maximum capacity of the battery (kWh)

---A PowerSource component that stores energy and can be charged or discharged.
---@class Battery : PowerSource
local Battery = {}

---Returns the power the battery can supply: its discharge rate while it has charge, 0 when empty.
---@return number power The available power (kW)
function Battery.getPower() end

---Returns how much power is being drawn from the battery.
---@return number power The used power (kW)
function Battery.getUsedPower() end

---Returns the energy currently stored in the battery.
---@return number charge The current charge (kWh, 0 to maxCapacity)
function Battery.getCharge() end

---Returns the received power minus the drawn power, rounded to 1 decimal. Positive while charging.
---@return number chargeDelta The current charge delta of the battery (kW)
function Battery.getChargeDelta() end

---@class SolarPanelStats A table containing the statistics of a solar panel power source.
---@field maxOutput number The maximum power output of the solar panel (kW)

---A PowerSource component that generates power based on sunlight exposure.
---@class SolarPanel : PowerSource
local SolarPanel = {}

---Returns the current power output of the solar panel.
---@return number power The current power output (kW) of the solar panel
function SolarPanel.getPower() end

---Returns how much of the produced power is being used.
---@return number power The used power (kW)
function SolarPanel.getUsedPower() end

---Gets the current efficiency of the solar panel based on sunlight exposure.
---@return number efficiency The current efficiency (0 to 100%) of the solar panel
function SolarPanel.getEfficiency() end