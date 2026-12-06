
%% EXPERIMENT 9 - SIMULINK PHYSIOLOGICAL SYSTEM
% Automatic creation of physiological feedback model

clear;
close all;
clc;

%% MODEL NAME
mdl = 'Biomedical_Physiological_Feedback';

%% CREATE NEW MODEL
if bdIsLoaded(mdl)
    close_system(mdl,0);
end

new_system(mdl);
open_system(mdl);

%% REFERENCE INPUT
add_block('simulink/Sources/Step', ...
    [mdl '/Reference'], ...
    'Position',[30 90 65 120], ...
    'Time','0', ...
    'Before','0', ...
    'After','1');

%% ERROR SUMMING JUNCTION
add_block('simulink/Math Operations/Sum', ...
    [mdl '/Error'], ...
    'Inputs','+-', ...
    'Position',[110 88 140 122]);

%% CONTROLLER
add_block('simulink/Math Operations/Gain', ...
    [mdl '/Controller'], ...
    'Gain','2', ...
    'Position',[180 90 245 120]);

%% PHYSIOLOGICAL PLANT
add_block('simulink/Continuous/Transfer Fcn', ...
    [mdl '/PhysiologicalPlant'], ...
    'Numerator','1', ...
    'Denominator','[5 1]', ...
    'Position',[285 85 390 125]);

%% SCOPE
add_block('simulink/Sinks/Scope', ...
    [mdl '/Scope'], ...
    'Position',[430 88 465 118]);

%% FEEDBACK SENSOR
add_block('simulink/Math Operations/Gain', ...
    [mdl '/Sensor'], ...
    'Gain','1', ...
    'Position',[305 170 365 200]);

%% CONNECT FORWARD PATH
add_line(mdl,'Reference/1','Error/1','autorouting','on');

add_line(mdl,'Error/1','Controller/1','autorouting','on');

add_line(mdl,'Controller/1','PhysiologicalPlant/1','autorouting','on');

add_line(mdl,'PhysiologicalPlant/1','Scope/1','autorouting','on');

%% CONNECT FEEDBACK PATH
add_line(mdl,'PhysiologicalPlant/1','Sensor/1','autorouting','on');

add_line(mdl,'Sensor/1','Error/2','autorouting','on');

%% SIMULATION SETTINGS
set_param(mdl,'StopTime','30');
set_param(mdl,'Solver','ode45');

%% SAVE MODEL
save_system(mdl);

%% OPEN SCOPE
open_system([mdl '/Scope']);

%% RUN SIMULATION
sim(mdl);

%% DISPLAY OBSERVATIONS
fprintf('\n===== SIMULINK OBSERVATIONS =====\n');

fprintf('Model name = %s\n',mdl);
fprintf('Controller gain = 2\n');
fprintf('Plant = 1/(5s+1)\n');
fprintf('Simulation time = 30 s\n');

disp('Simulink simulation completed successfully.');

%% OPEN MODEL
open_system(mdl);
