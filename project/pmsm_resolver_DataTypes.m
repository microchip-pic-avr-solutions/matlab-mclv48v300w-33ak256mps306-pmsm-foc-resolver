% %% an1292_DataTypes.m - Bus Object Definitions for AN1292 FOC-PLL Model
% % Creates all Simulink.Bus objects needed by the standard-blocks implementation
% % Run this script before opening the model (called from an1292_Init.m)
% 
% %% ========== Signal Bus Types ==========
% 
% % Three-phase currents/voltages (ABC frame)
% MC_ABC_Bus = Simulink.Bus;
% MC_ABC_Bus.Description = 'Three-phase ABC signals';
% elems = Simulink.BusElement.empty(3,0);
% elems(1) = Simulink.BusElement; elems(1).Name = 'a'; elems(1).DataType = 'single';
% elems(2) = Simulink.BusElement; elems(2).Name = 'b'; elems(2).DataType = 'single';
% elems(3) = Simulink.BusElement; elems(3).Name = 'c'; elems(3).DataType = 'single';
% MC_ABC_Bus.Elements = elems;
% 
% % Stationary frame (Alpha-Beta)
% MC_ALPHABETA_Bus = Simulink.Bus;
% MC_ALPHABETA_Bus.Description = 'Stationary alpha-beta frame signals';
% elems = Simulink.BusElement.empty(2,0);
% elems(1) = Simulink.BusElement; elems(1).Name = 'alpha'; elems(1).DataType = 'single';
% elems(2) = Simulink.BusElement; elems(2).Name = 'beta';  elems(2).DataType = 'single';
% MC_ALPHABETA_Bus.Elements = elems;
% 
% % Rotating frame (D-Q)
% MC_DQ_Bus = Simulink.Bus;
% MC_DQ_Bus.Description = 'Rotating d-q frame signals';
% elems = Simulink.BusElement.empty(2,0);
% elems(1) = Simulink.BusElement; elems(1).Name = 'd'; elems(1).DataType = 'single';
% elems(2) = Simulink.BusElement; elems(2).Name = 'q'; elems(2).DataType = 'single';
% MC_DQ_Bus.Elements = elems;
% 
% % Sine/Cosine pair
% MC_SINCOS_Bus = Simulink.Bus;
% MC_SINCOS_Bus.Description = 'Sin/Cos of electrical angle';
% elems = Simulink.BusElement.empty(2,0);
% elems(1) = Simulink.BusElement; elems(1).Name = 'sinVal'; elems(1).DataType = 'single';
% elems(2) = Simulink.BusElement; elems(2).Name = 'cosVal'; elems(2).DataType = 'single';
% MC_SINCOS_Bus.Elements = elems;
% 
% %% ========== PI Controller State Bus ==========
% PI_State_Bus = Simulink.Bus;
% PI_State_Bus.Description = 'PI controller state for external reset';
% elems = Simulink.BusElement.empty(2,0);
% elems(1) = Simulink.BusElement; elems(1).Name = 'integrator'; elems(1).DataType = 'single';
% elems(2) = Simulink.BusElement; elems(2).Name = 'output';     elems(2).DataType = 'single';
% PI_State_Bus.Elements = elems;
% 
% %% ========== Estimator Output Bus ==========
% Estimator_Out_Bus = Simulink.Bus;
% Estimator_Out_Bus.Description = 'PLL Estimator outputs';
% elems = Simulink.BusElement.empty(3,0);
% elems(1) = Simulink.BusElement; elems(1).Name = 'theta_rad';     elems(1).DataType = 'single';
% elems(2) = Simulink.BusElement; elems(2).Name = 'omega_filt';    elems(2).DataType = 'single';
% elems(3) = Simulink.BusElement; elems(3).Name = 'qTheta_counts'; elems(3).DataType = 'int16';
% Estimator_Out_Bus.Elements = elems;
% 
% %% ========== FOC Signals Bus (inter-subsystem) ==========
% FOC_Signals_Bus = Simulink.Bus;
% FOC_Signals_Bus.Description = 'FOC algorithm intermediate signals';
% elems = Simulink.BusElement.empty(8,0);
% elems(1) = Simulink.BusElement; elems(1).Name = 'Ialpha';    elems(1).DataType = 'single';
% elems(2) = Simulink.BusElement; elems(2).Name = 'Ibeta';     elems(2).DataType = 'single';
% elems(3) = Simulink.BusElement; elems(3).Name = 'Id';        elems(3).DataType = 'single';
% elems(4) = Simulink.BusElement; elems(4).Name = 'Iq';        elems(4).DataType = 'single';
% elems(5) = Simulink.BusElement; elems(5).Name = 'Vd';        elems(5).DataType = 'single';
% elems(6) = Simulink.BusElement; elems(6).Name = 'Vq';        elems(6).DataType = 'single';
% elems(7) = Simulink.BusElement; elems(7).Name = 'Valpha';    elems(7).DataType = 'single';
% elems(8) = Simulink.BusElement; elems(8).Name = 'Vbeta';     elems(8).DataType = 'single';
% FOC_Signals_Bus.Elements = elems;
% 
% %% ========== Control References Bus ==========
% CtrlRef_Bus = Simulink.Bus;
% CtrlRef_Bus.Description = 'Control reference signals from state machine';
% elems = Simulink.BusElement.empty(6,0);
% elems(1) = Simulink.BusElement; elems(1).Name = 'speedRef';     elems(1).DataType = 'single';
% elems(2) = Simulink.BusElement; elems(2).Name = 'idRef';        elems(2).DataType = 'single';
% elems(3) = Simulink.BusElement; elems(3).Name = 'iqRef';        elems(3).DataType = 'single';
% elems(4) = Simulink.BusElement; elems(4).Name = 'commAngle';    elems(4).DataType = 'single';
% elems(5) = Simulink.BusElement; elems(5).Name = 'focMode';      elems(5).DataType = 'uint8';
% elems(6) = Simulink.BusElement; elems(6).Name = 'enableFOC';    elems(6).DataType = 'boolean';
% CtrlRef_Bus.Elements = elems;
% 
% %% ========== Assign to base workspace ==========
% assignin('base', 'MC_ABC_Bus', MC_ABC_Bus);
% assignin('base', 'MC_ALPHABETA_Bus', MC_ALPHABETA_Bus);
% assignin('base', 'MC_DQ_Bus', MC_DQ_Bus);
% assignin('base', 'MC_SINCOS_Bus', MC_SINCOS_Bus);
% assignin('base', 'PI_State_Bus', PI_State_Bus);
% assignin('base', 'Estimator_Out_Bus', Estimator_Out_Bus);
% assignin('base', 'FOC_Signals_Bus', FOC_Signals_Bus);
% assignin('base', 'CtrlRef_Bus', CtrlRef_Bus);
% 
% disp('  Bus objects created successfully.');