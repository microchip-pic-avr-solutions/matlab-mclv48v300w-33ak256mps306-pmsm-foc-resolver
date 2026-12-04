%% File CAL_STATE_T.m
classdef CAL_STATE_T<Simulink.IntEnumType
 % CAL_STATE_T  Enumeration for RDC calibration engine states
    %   Used by the Calibration_Engine_SM Stateflow chart to track
    %   the current phase of the calibration sequence.
    
    enumeration
        CAL_RESET           (0)
        CAL_SETUP           (1)
        CAL_FORWARD_SETUP   (2)
        CAL_FORWARD_MEASURE (3)
        CAL_COMPLETE        (4)
    end
    
    methods (Static)
        function retVal = getDefaultValue()
            retVal = CAL_STATE_T.CAL_RESET;
        end
        
        function retVal = getDescription()
            retVal = 'RDC Calibration Engine State';
        end
        
        function retVal = getDataScope()
            retVal = 'Exported';
        end
        
        function retVal = getHeaderFile()
            retVal = 'cal_state_t.h';
        end
    end
end