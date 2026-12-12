# Clombo CNC – PlanetCNC TNG profile

PlanetCNC TNG profile for a DIY CNC mill: custom toolbars, user commands and Modbus spindle monitoring.

## Hardware
- Controller: PlanetCNC MK3/9 + ExtInOut board
- Spindle: Siemens SINAMICS V20 VFD (Modbus RTU)
- Drives: StepperOnline A6 AC servos (step/dir)

## What's customized
| File / folder | Purpose |
|---|---|
| `BtnTop.txt` | Top toolbar: E-stop, open, start/stop/pause, views, mist/flood (M7/M8/M9), air blast (ExtOut 7), home, gantry square, G30, TC POS, tool change, warmup |
| `BtnBottom.txt` | Bottom toolbar: G54–G59 (active one highlighted), probing (protrusion, hole, outside corner, measure height) |
| `Icons/clb_*.svg` | Toolbar icons (white line art, recolored by TNG) |
| `UserCmd/1_TCPos.gcode` | Move to tool change position (Z first, G53) |
| `UserCmd/2_ToolChange.gcode` | Tool change dialog: lists T1–T99 from the tool table, runs `T<n> M6` |
| `UserCmd/3_Warmup.gcode` | Spindle warmup, 3 stages (time + rpm) via dialog |
| State tab file | Spindle/tool panel: VFD status, set/actual rpm, load %, power, tool, WCS |

Required settings (`Settings > User Interface > Toolbars`): **Buttons = Hide**, **Size Left = 0**, **Size Top/Bottom = 50**.

## Spindle control via Modbus RTU (PlanetCNC TNG + Siemens V20)

The spindle (Siemens SINAMICS V20, 5.5 kW) is controlled directly from PlanetCNC TNG over Modbus RTU through a USB-RS485 adapter (9600 baud, 8E1).

V20 parameters: `P0700 = 5`, `P1000 = 5`, `P2023 = 2`, `P2014` as watchdog.

| File | Purpose |
|---|---|
| `Expr_V20_Spindle.txt` | All Modbus logic (TNG profile folder) |
| `M3.gcode`, `M4.gcode`, `M5.gcode` | Start/stop and wait for spindle at speed |
| `State1_Spindel.txt` | State tab with spindle and tool panel |

### Control

- Control word and setpoint are written cyclically (`#Loop`, about every 83 ms, and on every change) with function 16 to registers 40100/40101
- Speed setpoint is derived from the S word and the spindle override, scaled to `P2000` (400 Hz = 24000 rpm)
- Every telegram is checked for length, CRC, address and function code
- An E-stop sends a stop command. The hardware E-stop stays independent of Modbus

### Spindle at speed

- M3, M4 and M5 wait for the actual speed from the V20 (registers 40110/40111) instead of a fixed spin-up delay
- The spindle counts as at speed when it stays within a tolerance for several consecutive readings. On stop, the speed must fall below a threshold
- The expression polls in the background. The M script waits with `G4`/`G09` in a `while` loop on a status variable
- On timeout (30 s spin-up, 60 s spin-down), communication loss or drive fault, the expression stops the spindle. The script then shows a `(msg,...)` message and ends the program with `M2`

### Communication and faults

- After three failed telegrams in a row the link counts as lost (`NO COMM`) and is retried every 2 s
- The MDI shows only one line on loss and one on recovery
- The V20 fault number is read from register 40055
- F72 (telegram timeout, for example after closing TNG) is acknowledged automatically, only with a stop command active and no E-stop, so the spindle never starts by itself

### State tab

- Status line: `READY`, `ACCELERATING`, `AT SPEED`, `DECELERATING`, `ERROR ...`, `FAULT ...`, `NO COMM`
- Set and actual rpm
- Load in percent with a text bar, and power in watts. Load is the apparent power √3·U·I from output voltage and motor current, referenced to the 5.5 kW rating of the V20
- Tool number, tool name, Z length and active work coordinate system (G54 to G59.3)
