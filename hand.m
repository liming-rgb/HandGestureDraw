clc
clear
close all

opengl hardwarebasic %设置OpenGL为硬件加速
%导入python环境

pyenv('Version','D:\tools_app\anaconda\envs\mediapipe\python.EXE');

% 导入 MediaPipe 模块
mp = py.importlib.import_module('mediapipe');
np = py.importlib.import_module('numpy');
cv2 = py.importlib.import_module('cv2');
mpHands = mp.solutions.hands;
mpDraw = mp.solutions.drawing_utils;
% 配置参数
kwargs = py.dict(pyargs(...
    'static_image_mode', false, ...
    'max_num_hands', int32(2), ...
    'min_detection_confidence', 0.7, ...
    'min_tracking_confidence', 0.7,...
    'model_complexity', int32(0)));
hands = mpHands.Hands(kwargs);

%导入自定义的Myhands类
handtool = Myhands();
% 初始化摄像头
vid = videoinput("winvideo","1",'MJPG_640x480');
vid.ReturnedColorSpace = "rgb";
h = preview(vid); %不能关闭，让摄像头保持开机

%全局变量
global finger_distance; %手指之间的距离
finger_distance = inf;
if_changemode = 0; %是否切换模式
% global pen.style;          %画图模式
% pen.style = 0; %初始模式为无
position_rec = []; %矩形框位置
position_circle = []; %圆形位置
% pen.texts = '当前模式：无'; %显示的文本内容
% 可调参数
pen_color = 'red'; % 画笔颜色
pen_width = 6; % 画笔大小


pen = Pens(pen_color, pen_width);%创建笔实例
% handles_guide = guidata(gui.fig);%获取当前窗口的handles 句柄
% handles_guide.mypen = pen;%在handles中添加pen
% guidata(gui.fig, handles_guide);%保存 handles
gui = Gui(pen);
gui.updateHandles();%将gui字段赋给handles
% myhandles = guidata(gui.fig); %获取gui句柄
% myhandles.mygui = gui;
% guidata(gui.fig, myhandles); %保存gui句柄

% 获取画板图像为后续渲染
pen.get_board(gui.boardImage,gui.boardImageObj,gui.originalBoard);


% eraser_size = 40; % 橡皮擦大小 固定40*40像素大小
% circle_radius = 20; % 圆形半径 固定20像素
% rectangle_height = 40; % 矩形高度 固定40像素
% rectangle_width = 40; % 矩形宽度 固定40像素
 
while ishandle(h)
    tic;
    frame = getsnapshot(vid);%获取图像
    frame = fliplr(frame); %翻转图像 
    gui.raw_frame = frame;
    gui.updateHandles();

    %将matlab的图像转为numpy的ndarray,用于处理
    frame_np = handtool.mat2np(frame); 
    %调用模型处理result是返回的类
    result = handtool.process(frame_np);
    %后处理result.multi_hand_landmarks是类中的一个list其中存储
    %MATLAB 的 Python 接口只对顶层返回的 Python 对象提供部分结构体式访问语法的支持，而无法递归支持所有嵌套对象。
    %num_hands = int32(py.len(result.multi_hand_landmarks));

    if ~isequal(py.getattr(result,'multi_hand_landmarks'),py.None)
        num_hands = int32(py.len(py.getattr(result,'multi_hand_landmarks')));
        for i = 1:num_hands
            hand_landmarks = result.multi_hand_landmarks{i};
            % disp(hand_landmarks);
            mpDraw.draw_landmarks(frame_np, hand_landmarks, mpHands.HAND_CONNECTIONS);
            frame = handtool.np2mat(frame_np);

            %matlab中获取python对象的landmark属性需要使用函数getattr
            landmark_list = py.getattr(hand_landmarks, 'landmark');

            %获取关节坐标
            x4 = py.getattr(landmark_list{5}, 'x');
            y4 = py.getattr(landmark_list{5}, 'y');
            x8 = py.getattr(landmark_list{9}, 'x');
            y8 = py.getattr(landmark_list{9}, 'y');   

            x5 = py.getattr(landmark_list{6}, 'x');
            y5 = py.getattr(landmark_list{6}, 'y');
            x9 = py.getattr(landmark_list{10}, 'x');
            y9 = py.getattr(landmark_list{10}, 'y');
            x13 = py.getattr(landmark_list{14}, 'x');
            y13 = py.getattr(landmark_list{14}, 'y');
            x17 = py.getattr(landmark_list{18}, 'x');
            y17 = py.getattr(landmark_list{18}, 'y');

            % 食指和大拇指之间的距离小于15，并且pen.style不为空
            if pen.style ~= 0
                %获取手部关键点坐标
                finger_distance = sqrt((abs(x4-x8)*640)^2+abs((y4-y8)*480)^2);

                
                if finger_distance < 20
                    switch pen.style
                        case 1
                            position_rec = [x4*640-pen.rectangle_width/2, y4*480-pen.rectangle_height/2, pen.rectangle_width, pen.rectangle_height]; % 矩形框位置
                            frame = pen.draw_rectangle(frame, position_rec);
                        case 2
                            position_circle = [x4*640, y4*480, pen.circle_radius];
                            frame = pen.draw_circle(frame, position_circle);
                        case 3
                            position_eraser = [x4*640-pen.eraser_size/2,y4*480-pen.eraser_size/2,pen.eraser_size,pen.eraser_size]; % 橡皮擦位置
                            frame = pen.draw_eraser(frame, position_eraser);
                            pen.erase(position_eraser);
                        case 4
                            position_line = [x4*640,y4*480];
                            frame = pen.draw_line(frame, position_line);
                            pen.save_line(position_line);
                    end
                end
            end



            % 大拇指按在掌心，切换模式
            if x4 >= x5 && x4 <= x17 && y4 >= (y5+y9+y13+y17)/4
                if_changemode = 1;
                % 在图像上绘制圆圈
                % 在 GUI axes 上绘制圆圈
                x_pixel = x4 * 640;
                y_pixel = y4 * 480;
                position_mode = [x_pixel,y_pixel];
                frame = pen.draw_modecircle(frame, position_mode);

            end
            if if_changemode == 1 && ~(x4 >= x5 && x4 <= x17 && y4 >= (y5+y9+y13+y17)/4)
                if_changemode = 0;
                pen.style = mod(pen.style + 1,5); %模式1：矩形，模式2：圆形 模式3：橡皮 模式4：画笔 模式0：无
                guidata(gui.fig, gui.myhandles); %保存handles
                switch pen.style
                    case 0
                        pen.texts = '当前模式：无';
                    case 1
                        pen.texts = '当前模式：矩形';
                    case 2
                        pen.texts = '当前模式：圆形';
                    case 3
                        pen.texts = '当前模式：橡皮';
                    case 4
                        pen.texts = '当前模式：自由绘制';
                end

            end
        end
    end

    %在另一张图像上保存所画的图形
    if ((~isempty(position_rec) || ~isempty(position_circle)) && finger_distance >=20 && finger_distance ~= inf && pen.style ~= 0 )
        % disp(['手指之间的距离：', num2str(finger_distance)]);
        % disp(['当前模式：', num2str(pen.style)]);
        % disp('矩形位置:');
        % disp(position_rec);
        % disp('圆形位置:');
        % disp(position_circle);
        switch pen.style
            case 1
                pen.save_rectangle(position_rec);
            case 2
                pen.save_circle(position_circle);
        end
        finger_distance = inf; %重置手指之间的距离
        position_circle = [];
        position_rec = [];
    end

    %将numpy的ndarray转为matlab的图像,用于显示
    % handtool.show(frame);
    %在gui中显示图像
    gui.showAxes1(frame); %显示图像
    gui.text(pen.texts);
    drawnow;
    %显示帧率
    t = toc;
    % disp(['帧率：', num2str(round(1/t))]); %disp(['帧率：', num2str(round(1/t)),'当前模式：',texts]);
end







  
