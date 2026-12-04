%% File: FOC_STATE_T.m
classdef FOC_STATE_T < Simulink.IntEnumType
    %FOC_STATE_T Field-Oriented Control sub-state machine states
    %   Controls the FOC algorithm progression: lock -> open-loop -> closed-loop
    
    enumeration
        FOC_INIT       (0)   % FOC initialization / reset integrators
        FOC_WAIT   (1)   % Rotor lock (alignment to known angle)
        FOC_CALIB  (2)   % Open-loop startup (forced commutation)
        FOC_RTR_LOCK (3)
        FOC_OPEN_LOOP(4)
        FOC_CLOSE_LOOP (5)   % Closed-loop sensorless operation (PLL active)
        FOC_FAULT      (6)   % FOC fault state
    end
    
    methods (Static)
        function retVal = getDefaultValue()
            retVal = FOC_STATE_T.FOC_INIT;
        end
        
        function retVal = getDescription()
            retVal = 'FOC controller state machine states';
        end
        
        function retVal = getDataScope()
            retVal = 'Exported';
        end
        
        function retVal = getHeaderFile()
            retVal = 'an1292_types.h';
        end
    end
end