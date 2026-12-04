%% an1292_Init.m - Model Initialization Function
% This script is called by the model's InitFcn callback
% It loads all workspace variables needed by the model

% Load data type definitions (Bus objects and enumerations)
pmsm_resolver_DataTypes;

% Load motor and control parameters
pmsm_resolver_Parameters;

% Display confirmation
disp('AN1292 FOC-PLL Standard Blocks model initialized.');