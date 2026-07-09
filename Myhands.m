
classdef Myhands < handle
    properties
        handsModel%存储mediapipe的hands模型
    end

    methods
        function obj = Myhands()
            mp = py.importlib.import_module('mediapipe');
            obj.handsModel = mp.solutions.hands.Hands();
        end
    end

    methods
        %显示matlab图像
        function show(~,frame)
            imshow(frame);
        end
        
        %将matlab的图像转为numpy的ndarray
        function frame_np = mat2np(~,frame)
            frame = permute(frame, [3, 2, 1]); % MATLAB 是 HxWxC，需转置为 CxWxH
            frame = py.numpy.array(frame);
            frame_np = frame.transpose(int32([2, 1, 0]));   % 调整为 HxWxC (Python 兼容)
        end  

        %将numpy的ndarray转为matlab的图像
        function frame = np2mat(~,frame_np)
            frame_np = frame_np.transpose(int32([2, 1, 0]));% 调整为 HxWxC (Python 兼容)
            frame_np = uint8(frame_np);
            frame = permute(frame_np, [3, 2, 1]);
        end      

        %检测手指
        function result = process(obj,frame_np)
            result = obj.handsModel.process(frame_np);
        end
    end
    
end


