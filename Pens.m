classdef Pens < handle
    properties
        handsModel%存储mediapipe的hands模型
        %笔的颜色和宽度
        pen_color;
        pen_width;
        %画板图片和画板对象
        boardImage;
        boardImageObj;
        originalBoard;
        %模式标志位
        style;
        eraser_size = 40;% 橡皮擦大小 默认40*40像素大小
        circle_radius = 20; % 圆形半径 默认20像素
        rectangle_height = 40; % 矩形高度 默认40像素
        rectangle_width = 40; % 矩形宽度 默认40像素
        texts = '当前模式：无'; %显示的文本内容

    end
    
    methods
        %构造函数
        function obj = Pens(color,width)
            mp = py.importlib.import_module('mediapipe');
            obj.handsModel = mp.solutions.hands.Hands();
            obj.pen_color = color;
            obj.pen_width = width;
            obj.style = 0; %初始模式为无    

        end

        %获取右侧画板内容
        function get_board(obj,boardImage,boardImageObj,originalBoard)
            obj.boardImage = boardImage;
            obj.boardImageObj = boardImageObj;
            obj.originalBoard = originalBoard;
        end
    end
    
    methods
        %设置画笔颜色和宽度
        function set_pen_color(obj, color)
            obj.pen_color = color;
        end
        function set_pen_width(obj, width)
            obj.pen_width = width;
        end
        %左侧画板绘制矩形，圆形，橡皮，自由绘制线条
        function frame_rectangle = draw_rectangle(obj, frame, position)
            frame_rectangle = insertShape(frame, ...
                            'rectangle', position, ...
                            'Color', obj.pen_color, ...
                            'LineWidth', obj.pen_width);
        end
        function frame_circle = draw_circle(obj, frame, position)
            frame_circle = insertShape(frame,...
                        'circle', position, ...
                        'Color', obj.pen_color, ...
                        'LineWidth', obj.pen_width);
        end

        function frame_modecircle = draw_modecircle(~, frame, center)
            frame_modecircle = insertShape(frame,...
                        'circle', [center(1),center(2), 15], ...
                        'Color', 'red', ...
                        'LineWidth', 5);
        end

        function frame_eraser = draw_eraser(obj, frame, position)
            frame_eraser = insertShape(frame, ...
                            'FilledRectangle', position, ...
                            'Color', 'white', ...         % 边框颜色
                            'LineWidth', obj.pen_width, ...
                            'Opacity', 1);                % 不透明度（1=不透明）

        end
        function frame_line = draw_line(obj, frame, center)
            frame_line = insertShape(frame, ...
                        'FilledCircle', [center(1), center(2), obj.pen_width/2], ...
                        'Color', obj.pen_color, ...
                        'Opacity',1);
        end
        %右侧画板保存左侧绘制的矩形，圆，自由绘制的线条，和画板擦除
        function save_line(obj, center)
            updateImage = insertShape(obj.boardImage,...
                        'FilledCircle', [center(1), center(2), obj.pen_width/2], ...
                        'Color', obj.pen_color, ...
                        'Opacity',1);
            obj.boardImage = updateImage;
            set(obj.boardImageObj, 'CData', obj.boardImage);
        end

        function save_circle(obj, position)
            updateImage = insertShape(obj.boardImage, ...
                        'circle',position,...
                        'Color', obj.pen_color, ...
                        'LineWidth', obj.pen_width);
            obj.boardImage = updateImage;
            set(obj.boardImageObj, 'CData', obj.boardImage);
        end

        function save_rectangle(obj,position)
            updateImage = insertShape(obj.boardImage,...
                        'rectangle', position, ...
                        'Color', obj.pen_color, ...
                        'LineWidth', obj.pen_width);
            obj.boardImage = updateImage;
            set(obj.boardImageObj, 'CData', obj.boardImage);

        end

        function erase(obj,position)
            %行：position(1) 到 position(1) ＋ 40
            %列：position(2) 到 position(2) ＋ 40
            x1 = round(max(1, position(1)));
            y1 = round(max(1, position(2)));
            x2 = round(obj.eraser_size - 1 + position(1));
            y2 = round(obj.eraser_size - 1 + position(2));

            %判断是否越界
            if x2 > 640
                x2 = 640;
            end
            if y2 > 480
                y2 = 480;
            end
            
            obj.boardImage(y1:y2, x1:x2, :) = obj.originalBoard(y1:y2, x1:x2, :);
            set(obj.boardImageObj, 'CData', obj.boardImage);
            % axes(obj.handles.axes2);

        end

    end
end