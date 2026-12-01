# --- front-matter:toml ---
model = "HouseHeating.slx"
component = "HouseHeating/Thermostat"
[inputs]
Tupper = "Tupper"
Tlower = "Tlower"
Thouse = "Thouse"
[outputs]
HeaterSwitch = "HeaterSwitch"
# --- end front-matter ---

Feature: Thermostat boundary response
  The thermostat should command heat without delay when the room temperature crosses the lower bound.

Scenario: Heater enables immediately below the lower bound
  The room temperature steps from within the deadband to below the lower bound at one second.
  Given inputs
    * Tupper = const(22)
    * Tlower = const(18)
    * Thouse = step(19 -> 17 @ 1s)
  When simulate for 2s in Normal mode
  Then outputs
    * HeaterCommandsOnImmediately: HeaterSwitch == 1 when t > 1s
