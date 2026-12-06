## EXPERIMENT 9: Simulink Model for Physiological Systems

## AIM:
   To create and simulate a simple closed-loop physiological system using Simulink.
## INPUT:
   No external dataset is required. Inputs are the reference step, controller gain, transfer function, solver 
and simulation time.

## INPUT FILE / PARAMETERS:
File name / model:Simulink model / MATLAB script 

## THEORY / PRINCIPLE:
  Simulink represents dynamic systems as connected blocks. The model contains a reference input, error 
summation, proportional controller, physiological plant, sensor feedback and Scope.

## PROCESSING FLOWCHART:
<img width="1900" height="532" alt="image" src="https://github.com/user-attachments/assets/1da4c8c8-f8b1-4457-84a0-62d8fe91774b" />

## PROCEDURE:
1. Open or create the Simulink model.
2. Add Step, Sum, Gain, Transfer Function, Scope and feedback blocks.
3. Connect the forward and feedback paths.
4. Set the solver and stop time.
5. Run the simulation.
6. Inspect the Scope waveform.
7. Record response characteristics and attach the block diagram.

## OBSERVATIONS:
1. Model name = Biomedical_Physiological_Feedback
2. Controller gain = 2
3. Plant = 1/(5s+1)
4. Simulation time = 30 s

## RESULT:
   The experiment was performed successfully using MATLAB. The input was processed according to the 
stated method and the expected biomedical output was obtained.
