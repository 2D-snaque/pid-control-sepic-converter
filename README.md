# PID Control of a SEPIC Converter

Simulation of a SEPIC DC-DC converter with closed-loop PID control, comparing a classical tuning method against MATLAB's automatic tools.

![SEPIC simulation](sepic.png)

## Overview
I modelled a SEPIC converter in MATLAB and LTspice and designed a PID controller for it. The converter was designed with an operating point of 15V at 2A. I tuned the controller two ways and compared the results:
1. **Ziegler-Nichols closed-loop method**
2. **MATLAB's built-in plant identification and PID tuning tools**

## Results
Z-N tuning performed poorly because of the converter's RHP zero , while MATLAB's tuner gave a more conservative result

## What I learned
- I learned state space modelling and how converters are linearized
- Deriving the transfer function from the state space model and applying the Ziegler Nichols closed loop.
- Ziegler Nichols returned very poor results. I learned that Ziegler Nichols works best for simpler plants. In addition to that the converter has a RHP zero.

## Status
Simulation only. Not yet built in hardware.

## Tools
MATLAB, Simulink, LTspice

## Next steps
- Exploring Fuzzy PID for a stepped load and designing hardware.
