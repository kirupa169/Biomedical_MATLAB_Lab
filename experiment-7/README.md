## EXPERIMENT 7: Blood Pressure Regulation Models

## AIM:
  To simulate simplified negative-feedback regulation of blood pressure and study disturbance rejection.

## INPUT:
  No external dataset is required. Inputs are reference BP, initial BP, controller gain, time constant and 
  disturbance.

## INPUT FILE / PARAMETERS:
  File name / model:MATLAB variables

## THEORY / PRINCIPLE:
  A feedback controller compares measured pressure with a desired reference. The controller produces 
  a compensatory signal. A temporary disturbance demonstrates how the closed loop responds
  and returns toward the reference.

## PROCESSING FLOWCHART:
<img width="1900" height="532" alt="image" src="https://github.com/user-attachments/assets/6eb15ece-6571-4120-b2fc-a9b2ab8f9277" />

## PROCEDURE
1. Set reference and initial pressure.
2. Create a temporary disturbance.
3. Calculate pressure error.
4. Generate a proportional control signal.
5. Simulate the physiological plant.
6. Plot reference and controlled pressure.
7. Compare several controller gains.

## OBSERVATIONS:
1. Reference BP = 100.0 mmHg
2. Feedback gain = 2.00
3. Minimum BP during disturbance = 95.01 mmHg
4. Final BP = 100.00 mmHg

## RESULT:
  The experiment was performed successfully using MATLAB. The input was processed according to the 
  stated method and the expected biomedical output was obtained.
