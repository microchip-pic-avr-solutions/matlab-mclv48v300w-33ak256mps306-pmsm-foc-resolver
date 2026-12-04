%% File: LOAD_STATE_T.m
classdef LOAD_STATE_T < Simulink.IntEnumType
    %LOAD_STATE_T Load state machine states
    %   Manages external load interface readiness
    
    enumeration
        GENERIC_LOAD_WAIT  (0)   % Waiting for command
        GENERIC_LOAD_RUN   (1)   % Load active / running
        GENERIC_LOAD_STOP  (2)   % Load stopping
        GENERIC_LOAD_FAULT (3)   % Load fault condition
    end
    
    methods (Static)
        function retVal = getDefaultValue()
            retVal = LOAD_STATE_T.GENERIC_LOAD_WAIT;
        end
        
        function retVal = getDescription()
            retVal = 'Load controller state machine states';
        end
        
        function retVal = getDataScope()
            retVal = 'Exported';
        end
        
        function retVal = getHeaderFile()
            retVal = 'an1292_types.h';
        end
    end
end