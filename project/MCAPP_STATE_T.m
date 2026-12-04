%% File: MCAPP_STATE_T.m
classdef MCAPP_STATE_T < Simulink.IntEnumType
    %MCAPP_STATE_T Application-level state machine states
    %   Used by the top-level Stateflow chart to control system behavior
    
    enumeration
        MCAPP_INIT                  (0)   % Power-on initialization
        MCAPP_CMD_WAIT              (1)   % Waiting for run command
        MCAPP_OFFSET                (2)   % ADC offset measurement
        MCAPP_LOAD_START_READY_CHECK(3)   % Verify load ready for start
        MCAPP_RUN                   (4)   % Motor running (FOC active)
        MCAPP_LOAD_STOP_READY_CHECK (5)   % Verify load ready for stop
        MCAPP_STOP                  (6)   % Motor stopping
        MCAPP_FAULT                 (7)   % Fault condition active
    end
    
    methods (Static)
        function retVal = getDefaultValue()
            retVal = MCAPP_STATE_T.MCAPP_INIT;
        end
        
        function retVal = getDescription()
            retVal = 'Application state machine states for AN1292 FOC-PLL';
        end
        
        function retVal = getDataScope()
            retVal = 'Exported';  % Visible in generated code
        end
        
        function retVal = getHeaderFile()
            retVal = 'an1292_types.h';
        end
    end
end