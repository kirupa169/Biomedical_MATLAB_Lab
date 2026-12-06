## EXPERIMENT 6: Simulation of Heart Dynamics

## AIM:
  To simulate simplified cardiac activation and pressure dynamics in MATLAB.

## INPUT:
  No external dataset is required. Inputs are heart rate, time step, time constant, baseline pressure and peak
  pressure.

## INPUT FILE/PARAMETERS:
  File name/model: MATLAB variables

## THEORY / PRINCIPLE:
  A dynamic physiological system describes how a variable changes over time. A periodic cardiac 
  activation signal is used to drive a first-order pressure response. This is a simplified 
  educational model, not a clinical patient model.

## PROCESSING FLOWCHART:
<img width="1900" height="532" alt="image" src="https://github.com/user-attachments/assets/d3a0e12c-7787-4dc9-b2f2-058c88de28fd" />

## PROCEDURE:
 1.  Set heart-rate and model parameters.
 2.  Generate a periodic cardiac activation signal.
 3.  Initialize pressure.
 4.  Use a first-order difference equation to simulate pressure.
 5.  Plot activation and pressure.
 6.  Compare activation at different heart rates.
 7.  Record numerical model outputs.

## OBSERVATIONS:

1. Heart rate = 72.0 bpm
2. Time constant = 0.200 s
3. Mean pressure = 55.97 mmHg
4. Maximum pressure = 86.07 mmHg
5. Minimum pressure = 40.00 mmHg

## RESULT:
  The experiment was performed successfully using MATLAB. The input was processed according to the 
  stated method and the expected biomedical output was obtained.
