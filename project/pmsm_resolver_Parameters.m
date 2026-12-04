%% pmsm_resolver_Parameters.m - Motor and Control Parameters
% Called from pmsm_resolver_Init.m

%% ========== Timing Parameters ==========
Ts = 50e-6;               % Sample time (50 us = 20 kHz)
pwmFrequency = 20000;     % PWM frequency (Hz)
%% Set data type for controller & code-gen
dataType        = 'single'; 

%% ========== Motor Parameters (NiLAB MBM22-4098) ==========
Motor.polePairs    = 4;       % Number of pole pairs
Motor.Rs           = 0.215;   % Stator resistance (Ohms)
Motor.Ls           = 0.000385; % Stator inductance (H) - Ld = Lq
Motor.Ke           = 14.14;  % BEMF constant (V/(rad/s electrical))
Motor.NominalSpeed = 1250;    % Nominal speed (RPM)
Motor.MaxSpeed     = 1600;    % Maximum speed (RPM)
Motor.MaxOLSpeed   = 600;     % Max open-loop speed threshold (RPM)
Motor.MinSpeed     = 0;     % Minimum operational speed (RPM)
Motor.RatedCurrent = 8.5;    % Rated peak current (A)
Motor.J            = 0.0000032; % Rotor inertia (kg*m^2) - for plant model
Motor.B            = 0.000001;  % Viscous friction (N*m*s/rad) - for plant model
%% ========== Board/Hardware Parameters ==========
MC1_PEAK_VOLTAGE = single(75.9);     % Peak measurable voltage (V)
MC1_PEAK_CURRENT = single(22.0);     % Peak measurable current (A)
DC_LINK_VOLTAGE  = single(24.0);     % Nominal DC bus voltage (V)
MAX_ADC_COUNT    = single(4095);     % 12-bit ADC max count
ADC_MIDPOINT     = single(2048);     % ADC midpoint for bipolar signals

% Current sensing scaling
CURRENT_SCALE = MC1_PEAK_CURRENT / MAX_ADC_COUNT;  % A/count
VOLTAGE_SCALE = MC1_PEAK_VOLTAGE / MAX_ADC_COUNT;  % V/count

%% ========== PI Controller Gains NiLAB MBM22-4098==========
% D-axis current controller
PI_Id.kp     = single(2.0);
PI_Id.ki     = single(0.0559);
PI_Id.outMax = single(12.47);     % Maximum Vd output (V)
PI_Id.outMin = single(-12.47);    % Minimum Vd output (V)

% Q-axis current controller
PI_Iq.kp     = single(2.0);
PI_Iq.ki     = single(0.0559);
PI_Iq.outMax = single(12.47);     % Dynamic limit applied in real-time
PI_Iq.outMin = single(-12.47);

% Speed controller
PI_Speed.kp     = single(0.00348);
PI_Speed.ki     = single(0.0001);
PI_Speed.outMax = single(5.0);    % Max Iq reference (A)
PI_Speed.outMin = single(-5.0);   % Min Iq reference (A)

%% ========== Control Parameters ==========
ctrlParam.lockCurrent     = 2;             % Rotor Locking Current (A)
ctrlParam.lockVoltage     = single((ctrlParam.lockCurrent*Motor.Rs)*2) ;     % Rotor lock D-axis voltage (V)
ctrlParam.lockTimeLimit   = uint16(20000);    % Lock time: 2000 counts = 100ms at 50us
ctrlParam.CLSpeedRampRate = single(0.5);     % Closed-loop speed ramp (RPM/sample)
ctrlParam.MaxVoltageSquare = single(12.47^2);  % (12.47V)^2 - voltage circle limit

%% ========== Open-Loop Startup Parameters ==========
startup.OLSpeedRampRate = single(0.05);      % Open-loop speed ramp rate (RPM/sample)
startup.OLCurrentMax    = single(1);       % Open-loop current magnitude (A)
startup.qDeltaT         = int16(7158); % for NiLAB(7158);% Hurst300(8948)        % Q15 scaled delta-T for angle integration

% Derived: RPM to electrical rad/s conversion
% omega_elec = speed_RPM * (2*pi/60) * polePairs
RPM_TO_ELEC_RAD_S = single(2 * pi / 60 * single(Motor.polePairs));

%% ========== Mathematical Constants ==========
SQRT_3       = single(1.732050808);
SQRT3_BY2    = single(0.866025403788);
ONE_BY_SQRT3 = single(0.5773502691);
TWO_BY_SQRT3 = single(1.154700538);     % 2/sqrt(3)
Q15_TO_RADIAN = single(pi / 32767.0);   % Convert Q15 angle to radians
INV_SQRT3    = single(0.5773502691);     % 1/sqrt(3)

%% ========== Offset Measurement Parameters ==========
OFFSET_NUM_SAMPLES = uint16(1024);       % Number of samples for offset calibration
OFFSET_SHIFT_BITS  = uint8(10);          % log2(1024) for averaging by shift


%% ========== RDC Calibration Parameters ==========
% The calibration FSM runs inside FOC_StateMachine at TID0 = 20 kHz, so the
% (RDCCAL_STEP_RATE_KHZ = 20).

RDCCAL.stepRateKHz      = uint16(20);          % must equal 1/(Ts*1000)
RDCCAL.setupTimeMs      = uint16(500);         % rotor-lock settling
RDCCAL.settlingTimeMs   = uint16(300);         % settle before min/max capture
RDCCAL.minRotationMs    = uint16(2000);        % minimum rotation time
RDCCAL.timeoutMs        = uint16(3000);        % abort threshold

% Coast-down dwell in CAL_COMPLETE before anything may re-lock the rotor
RDCCAL.coastTimeMs      = uint16(500);

% Derived TID0 sample counts. DERIVED FROM THE FIELDS ABOVE, NOT RE-TYPED, so that
% editing a timing field or the step rate actually changes what the chart compares
% against. Cast via double() because uint16*uint16 saturates at 65535 in MATLAB.
RDCCAL.setupCounts    = uint16(double(RDCCAL.setupTimeMs)    * double(RDCCAL.stepRateKHz)); % 10000 -> 500 ms
RDCCAL.settlingCounts = uint16(double(RDCCAL.settlingTimeMs) * double(RDCCAL.stepRateKHz)); %  6000 -> 300 ms
RDCCAL.minTotalCounts = uint16((double(RDCCAL.settlingTimeMs) + double(RDCCAL.minRotationMs)) ...
    * double(RDCCAL.stepRateKHz)); % 46000 -> 2.30 s
RDCCAL.timeoutCounts  = uint16(double(RDCCAL.timeoutMs)      * double(RDCCAL.stepRateKHz)); % 60000 -> 3.00 s
RDCCAL.coastCounts    = uint16(double(RDCCAL.coastTimeMs)    * double(RDCCAL.stepRateKHz)); % 10000 -> 500 ms

% The chart's millisecond constants are only meaningful if the step rate really is
% the TID0 rate. Fail loudly rather than silently mis-timing the calibration.
assert(double(RDCCAL.stepRateKHz) == 1/(Ts*1000), ...
    'RDCCAL.stepRateKHz (%d) must equal 1/(Ts*1000) = %g', ...
    RDCCAL.stepRateKHz, 1/(Ts*1000));

% Electrical quantities (reference RDCCAL values, see guide section 1.3)
RDCCAL.lockCurrentA     = single(1.0);                        % calibration lock current
RDCCAL.lockVoltage      = single(RDCCAL.lockCurrentA * Motor.Rs * 2);  % 0.43 V
RDCCAL.rotationCurrentA = single(0.8);                        % Q-axis during rotation
RDCCAL.rotationSpeedRPM = single(150.0);                      % forced rotation speed
RDCCAL.requiredCycles   = uint16(3);                          % electrical cycles needed

% Detector and Q14 gain limits
RDCCAL.zcThreshold      = int16(24000);        % ~44 deg hysteresis each side of wrap
RDCCAL.q14Unity         = int16(16384);        % 1.0 in Q14
RDCCAL.gainClampLow     = int16(8192);         % 0.5 in Q14
RDCCAL.gainClampHigh    = int16(32767);        % 1.99994 in Q14 -- NOT 32768, see guide 4.5
RDCCAL.maxRetries       = uint8(2);            % CALIB_MAX_RETRIES

%% ========== Resolver Signal-Chain Parameters ==========
% CICOUT (TID5) runs at 20 kHz, T_cic = Ts = 50 us.

% CICOUT (TID5) rate is 1/Ts = 20 kHz; speed updates at 1/(speedDecim*Ts) = 2 kHz.
% Both are stated as comments rather than variables because no block references them.
resolver.speedDecim        = uint16(10);                      % SPEED_UPDATE_DECIMATION
% RPM per count of mechanical-angle delta over one decimation window:
%   60 / (65536 * speedDecim * Ts) = 60 / (65536 * 500e-6) = 1.8310547
resolver.speedGain         = single((1/65536)*60/(double(resolver.speedDecim)*Ts));

% Velocity low-pass filter, backward Euler: y += (u - y) * K
resolver.velFilterCutoffHz = single(50);                      % VELOCITY_FILTER_CUTOFF_FREQUENCY
resolver.tauVelEstim       = single(1/(2*pi*double(resolver.velFilterCutoffHz)));  % 3.1831e-3 s
resolver.kFilterVel        = single(Ts/(Ts + double(resolver.tauVelEstim)));       % 0.0154651

% Voltage-limit consistency: sqrt(MaxVoltageSquare) must not be below the Id/Iq
% PI output limit, or a saturated D-axis loop drives the Vq ceiling to zero.
assert(double(PI_Id.outMax) <= sqrt(double(ctrlParam.MaxVoltageSquare)) + 1e-6, ...
    'PI_Id.outMax (%g) exceeds sqrt(MaxVoltageSquare) (%g)', ...
    PI_Id.outMax, sqrt(double(ctrlParam.MaxVoltageSquare)));

%% ========== Closed-Loop Enable Gate ==========
% false -> FOC_RTR_LOCK goes to FOC_OPEN_LOOP 
% true  -> FOC_RTR_LOCK goes to FOC_CLOSE_LOOP (resolver commutation)
enableClosedLoop = true;

%% ========== Confirm Load ==========
disp('  Motor and control parameters loaded successfully.');