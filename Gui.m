classdef Gui < handle
    properties
        % GUI
        fig % figure主窗口
        raw_frame %摄像头图像
        myhandles  %gui句柄
        axes1_obj
        boardImage % 当前棋盘图像
        originalBoard % 原始棋盘图像
        resetBoard
        boardImageObj % 当前棋盘图像对象
        text_handle
        clickcenter % 鼠标点击位置
        allow_move = 0; % 是否允许移动
        temp_x;
        temp_y;
        deltax;
        deltay;
    end

    methods
        function obj = Gui(pen)
            % 创建 GUI
            obj.fig = guilayout();
            obj.myhandles = guidata(obj.fig); %获取gui句柄并给个newname myhandles
            obj.myhandles.mypen = pen;%将pen对象赋给gui句柄
            % obj.myhandles.mygui = obj;

            obj.originalBoard = imread('images/board.jpg');
            obj.boardImage = obj.originalBoard;
            obj.resetBoard = obj.originalBoard;
            axes(obj.myhandles.axes2);
            obj.boardImageObj = imshow(obj.boardImage, 'Parent', obj.myhandles.axes2);
            axes(obj.myhandles.axes1);
            obj.axes1_obj = imshow(obj.originalBoard, 'Parent', obj.myhandles.axes1);
            set(obj.boardImageObj, 'HitTest', 'off');  % 允许事件穿透，否则点击事件无法传递
            set(obj.myhandles.axes2, ...
                'HitTest', 'on', ...          % 允许接收鼠标事件
                'PickableParts', 'all');      % 整个区域可点击
            
            obj.text_handle = text(0, 1, 'None', ...
                'HorizontalAlignment', 'center', ...  % 水平居中
                'FontSize', 15, ...                   % 字体大小
                'Color', 'red', ...
                'Parent', obj.myhandles.axes1);  

            set(obj.myhandles.axes2, 'ButtonDownFcn', @(src, event) obj.onMouseDown(src, event)); % 设置鼠标点击事件
            set(obj.fig, 'WindowButtonMotionFcn', @(src, event) obj.onMouseMove(src, event)); % 设置鼠标移动事件
            set(obj.fig, 'WindowButtonUpFcn', @(src, event) obj.onMouseUp(src, event)); % 设置鼠标释放事件
            guidata(obj.fig, obj.myhandles);%保存

        end

        function showAxes1(obj, frame)
            % if  ~isfield(obj.myhandles, 'axes1')
            % error('axes1 not found in myhandles.');
            % end
            set(obj.axes1_obj,'CData',frame);
            % axes(obj.myhandles.axes1);
            % imshow(frame, 'Parent', obj.myhandles.axes1, 'InitialMagnification', 'fit');

        end
        % 显示边缘检测结果
        function showAxes2(obj, frame)

            axes(obj.myhandles.axes2);
            gray = rgb2gray(frame);
            I = edge(gray, 'canny');
            imshow(I,'Parent',obj.myhandles.axes2);
        end
        
        function text(obj, texts)
            set(obj.text_handle,'String', texts);
            % text(x, y, texts, 'Color', 'red', 'FontSize', 12, 'Parent', obj.myhandles.axes1);
        end
        function updateHandles(obj)
            obj.myhandles = guidata(obj.fig);
            obj.myhandles.mygui = obj;
            guidata(obj.fig, obj.myhandles);
        end

        function onMouseDown(obj, src, event)
            % 鼠标按下事件处理
            if obj.myhandles.mypen.style == 0
                return; % 如果当前模式为无，则不处理鼠标事件
            end
            pt = get(src, 'CurrentPoint');
            x = pt(1, 1);
            y = pt(1, 2);
            obj.temp_x = x;
            obj.temp_y = y;
            obj.clickcenter = [x, y]; % 记录鼠标点击位置
            % fprintf(['鼠标点击位置: ', num2str(obj.clickcenter)])
            obj.allow_move = 1;
        end

        function onMouseMove(obj, src, event)
            % 鼠标移动事件处理
            if obj.allow_move == 0
                return; % 如果不允许移动，则直接返回
            end
            pt = get(src, 'CurrentPoint');

            x2 = pt(1, 1);
            y2 = pt(1, 2);
            % 170 45 左上角       165  45
            % 276 12 右下角       280  12
            % x坐标
            % 165 对应 0
            % 280 对应 640
            % y坐标
            % 45 对应 0
            % 12 对应 480
            fprintf(['鼠标移动修正前位置: ', 'x = ', num2str(x2), ', y = ', num2str(y2)]);
            fprintf('\n');
            x2 = (x2 - 165) * (640/115) ; % 将坐标转换为640x480的坐标系  不接显示器：(x2 - 165) * (640/115) 接显示器：(x2 - 170) * (640/106)
            y2 = (45 - y2) * (480/33);% (45 - y2) * (480/33)
            % if obj.allow_move == 1
            %     x1 = obj.temp_x;
            %     y1 = obj.temp_y;
            %     obj.deltax = x2 - x1;
            %     obj.deltay = y2 - 480 + y1;
            %     obj.allow_move = 2;
            % end
            % x2 = x2 - obj.deltax;
            % y2 = 480 - y2 + obj.deltay;
            obj.clickcenter = [x2, y2]; % 记录鼠标点击位置

            fprintf(['鼠标移动位置: ', num2str(obj.clickcenter)]);
            fprintf('\n');
            if x2>0 && x2<640 && y2>0 && y2<480
                switch obj.myhandles.mypen.style
                    case 1 % 矩形模式
                        
                    case 2 % 圆形模式
                        fprintf('圆形模式\n');
                    case 3 % 橡皮
                        obj.myhandles.mypen.erase([obj.clickcenter(1)-obj.myhandles.mypen.eraser_size/2, ...
                                                obj.clickcenter(2)-obj.myhandles.mypen.eraser_size/2, ...
                                                obj.myhandles.mypen.eraser_size, ...
                                                obj.myhandles.mypen.eraser_size]);
                    case 4 % 画笔
                        obj.myhandles.mypen.save_line(obj.clickcenter);
                end
            end
        end

        function onMouseUp(obj, src, event)
            % 鼠标释放事件处理
            if obj.allow_move == 0
                return; % 如果不允许移动，则直接返回
            end
            switch obj.myhandles.mypen.style
                case 1
                    position_rec = [obj.clickcenter(1)-obj.myhandles.mypen.rectangle_width/2, ...
                                    obj.clickcenter(2)-obj.myhandles.mypen.rectangle_height/2, ...
                                    obj.myhandles.mypen.rectangle_width, ...
                                    obj.myhandles.mypen.rectangle_height]; % 矩形框位置
                    obj.myhandles.mypen.save_rectangle(position_rec); % 保存矩形
                case 2
                    position = [obj.clickcenter(1), obj.clickcenter(2), obj.myhandles.mypen.circle_radius]; % 圆形位置
                    obj.myhandles.mypen.save_circle(position); % 保存圆形
                case 3
                    obj.myhandles.mypen.erase([obj.clickcenter(1)-obj.myhandles.mypen.eraser_size/2, ...
                                                obj.clickcenter(2)-obj.myhandles.mypen.eraser_size/2, ...
                                                obj.myhandles.mypen.eraser_size, ...
                                                obj.myhandles.mypen.eraser_size]);
                case 4
                    obj.myhandles.mypen.save_line(obj.clickcenter); % 保存画笔线条
            end
            % disp('鼠标释放');
            obj.allow_move = 0; % 禁止移动
        end
    end
end



