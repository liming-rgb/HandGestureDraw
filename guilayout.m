function varargout = guilayout(varargin)
% GUILAYOUT MATLAB code for guilayout.fig
%      GUILAYOUT, by itself, creates a new GUILAYOUT or raises the existing
%      singleton*.
%
%      H = GUILAYOUT returns the handle to a new GUILAYOUT or the handle to
%      the existing singleton*.
%
%      GUILAYOUT('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUILAYOUT.M with the given input arguments.
%
%      GUILAYOUT('Property','Value',...) creates a new GUILAYOUT or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before guilayout_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to guilayout_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help guilayout

% Last Modified by GUIDE v2.5 02-Jun-2025 14:58:49

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @guilayout_OpeningFcn, ...
                   'gui_OutputFcn',  @guilayout_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before guilayout is made visible.
function guilayout_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to guilayout (see VARARGIN)

% Choose default command line output for guilayout
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes guilayout wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = guilayout_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in save_image.
function save_image_Callback(hObject, eventdata, handles)
    handles = guidata(hObject); % 获取最新句柄
    % 保存图片
    frame = getframe(handles.axes2);
    img = frame.cdata;
    % 选择保存路径
    [file, path] = uiputfile({'*.png'}, '保存图片为');
    if isequal(file,0) || isequal(path,0)
        return; % 用户取消
    end
    imwrite(img, fullfile(path, file));

% hObject    handle to save_image (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in reset_board.
function reset_board_Callback(hObject, eventdata, handles)
% hObject    handle to reset_board (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject); % 获取最新句柄
    handles.mygui.boardImage = handles.mygui.resetBoard;
    handles.mygui.originalBoard = handles.mygui.resetBoard;
    handles.mypen.get_board(handles.mygui.boardImage, handles.mygui.boardImageObj, handles.mygui.originalBoard);
    set(handles.mygui.boardImageObj, 'CData', handles.mygui.resetBoard);
    guidata(hObject, handles);

% --- Executes on button press in loadfrom_camera.
function pushbutton3_Callback(hObject, eventdata, handles)
% hObject    handle to loadfrom_camera (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on selection change in popupmenu1.
function popupmenu1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --------------------------------------------------------------------
function Untitled_1_Callback(hObject, eventdata, handles)
% hObject    handle to Untitled_1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --------------------------------------------------------------------
function Untitled_2_Callback(hObject, eventdata, handles)
% hObject    handle to Untitled_2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --------------------------------------------------------------------
function pens_Callback(hObject, eventdata, handles)
% hObject    handle to pens (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --------------------------------------------------------------------
function pens_color_Callback(hObject, eventdata, handles)
% hObject    handle to pens_color (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --------------------------------------------------------------------
function width_Callback(hObject, eventdata, handles)
% hObject    handle to width (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)



% --------------------------------------------------------------------
function thick_Callback(hObject, eventdata, handles)
% hObject    handle to thick (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject); % 获取最新句柄
    handles.mypen.pen_width = 18; % 设置画笔宽度为18
    guidata(hObject, handles);
% --------------------------------------------------------------------
function medium_Callback(hObject, eventdata, handles)
% hObject    handle to medium (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject); % 获取最新句柄
    handles.mypen.pen_width = 13; % 设置画笔宽度为13
    guidata(hObject, handles);
% --------------------------------------------------------------------
function thin_Callback(hObject, eventdata, handles)
% hObject    handle to thin (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject); % 获取最新句柄
    handles.mypen.pen_width = 6; % 设置画笔宽度为6
    guidata(hObject, handles);
% --------------------------------------------------------------------
function green_Callback(hObject, eventdata, handles)
% hObject    handle to green (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject); % 获取最新句柄
    handles.mypen.set_pen_color('green'); % 修改颜色
    guidata(hObject, handles);
% --------------------------------------------------------------------
function yellow_Callback(hObject, eventdata, handles)
% hObject    handle to yellow (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject); % 获取最新句柄
    handles.mypen.set_pen_color('yellow'); % 修改颜色
    guidata(hObject, handles);
% --------------------------------------------------------------------
function red_Callback(hObject, eventdata, handles)
% hObject    handle to red (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject); % 获取最新句柄
    handles.mypen.set_pen_color('red'); % 修改颜色
    guidata(hObject, handles);
% --------------------------------------------------------------------
function black_Callback(hObject, eventdata, handles)
% hObject    handle to black (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject); % 获取最新句柄
    handles.mypen.set_pen_color('black'); % 修改颜色
    guidata(hObject, handles);
% --------------------------------------------------------------------
function blue_Callback(hObject, eventdata, handles)
% hObject    handle to blue (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject); % 获取最新句柄
    handles.mypen.set_pen_color('blue'); % 修改颜色
    guidata(hObject, handles);


% --------------------------------------------------------------------
function image_Callback(hObject, eventdata, handles)
% hObject    handle to image (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)



% --------------------------------------------------------------------
function load_image_Callback(hObject, eventdata, handles)
% hObject    handle to load_image (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)




% --------------------------------------------------------------------
function edge_detection_Callback(hObject, eventdata, handles)
% hObject    handle to edge_detection (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    %对boardImage进行边缘检测
    handles = guidata(hObject);
    image_gray = rgb2gray(handles.mygui.boardImage);
    edgeImage = edge(image_gray,'Canny');
    %单通道转为三通道
    edgeImage = uint8(cat(3,edgeImage,edgeImage,edgeImage))*255;
    handles.mygui.boardImage = edgeImage;
    handles.mygui.originalBoard = edgeImage;
    handles.mypen.get_board(handles.mygui.boardImage, ...
                            handles.mygui.boardImageObj, ...
                            handles.mygui.originalBoard);
 
    set(handles.mygui.boardImageObj, 'CData', handles.mygui.boardImage);
    guidata(hObject, handles);
% --------------------------------------------------------------------
function binarization_Callback(hObject, eventdata, handles)
% hObject    handle to binarization (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    %对boardImage进行二值化
    handles = guidata(hObject);
    image_gray = rgb2gray(handles.mygui.boardImage);
    %单通道转换为三通道
    binary_mask = imbinarize(image_gray);
    binary_mask = uint8(cat(3, binary_mask, binary_mask, binary_mask)) * 255;
    handles.mygui.boardImage = binary_mask;
    handles.mygui.originalBoard = binary_mask;
    handles.mypen.get_board(handles.mygui.boardImage, ...
                            handles.mygui.boardImageObj, ...
                            handles.mygui.originalBoard);
    % 在axes2上显示新图像
    set(handles.mygui.boardImageObj, 'CData', handles.mygui.boardImage);
    % 保存更新后的句柄
    guidata(hObject, handles);

% --------------------------------------------------------------------
function loadfrom_pc_Callback(hObject, eventdata, handles)
% hObject    handle to loadfrom_pc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
 
    handles = guidata(hObject); % 获取最新句柄
    %从本地加载图片
    [file, path] = uigetfile({'*.jpg;*.png;*.bmp'}, '选择一张图片');
    if isequal(file, 0)
        return
    end
    full_path = fullfile(path, file);
    mygui = handles.mygui;
    mypen = handles.mypen;
    %更新画板
    image = imread(full_path);
    %resize
    image = imresize(image,[480,640]);
    mygui.boardImage = image;
    mygui.originalBoard = image;
    mypen.get_board(mygui.boardImage,mygui.boardImageObj,mygui.originalBoard);
    set(mygui.boardImageObj, 'CData', mygui.boardImage);
    guidata(hObject, handles);

% --------------------------------------------------------------------
function loadfrom_camera_Callback(hObject, eventdata, handles)
% hObject    handle to loadfrom_camera (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    %从摄像头加载图片

    handles = guidata(hObject); % 获取最新句柄！！！必须更新！！！因为handles是gui生成时候自动创建的
    % 从摄像头获取最新帧
    image = handles.mygui.raw_frame;
    % 更新GUI的画板图像
    handles.mygui.boardImage = image;
    handles.mygui.originalBoard = image;
    % 更新画笔对象的画板引用
    handles.mypen.get_board(...
        handles.mygui.boardImage,...
        handles.mygui.boardImageObj,...
        handles.mygui.originalBoard);
    % 在axes2上显示新图像
    set(handles.mygui.boardImageObj, 'CData', handles.mygui.boardImage);
    % 保存更新后的句柄
    guidata(hObject, handles);


% --------------------------------------------------------------------
function style_Callback(hObject, eventdata, handles)
% hObject    handle to style (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --------------------------------------------------------------------
function no_style_Callback(hObject, eventdata, handles)
% hObject    handle to no_style (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.style = 0; % 设置画笔样式为无
    handles.mypen.texts = '当前模式：无'; % 更新文本内容
    guidata(hObject, handles);

% --------------------------------------------------------------------
function circle_style_Callback(hObject, eventdata, handles)
% hObject    handle to circle_style (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.style = 2; % 设置画笔样式为圆形
    handles.mypen.texts = '当前模式：圆形'; % 更新文本内容
    guidata(hObject, handles);

% --------------------------------------------------------------------
function rectangle_style_Callback(hObject, eventdata, handles)
% hObject    handle to rectangle_style (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.style = 1; % 设置画笔样式为矩形
    handles.mypen.texts = '当前模式：矩形'; % 更新文本内容
    guidata(hObject, handles);

% --------------------------------------------------------------------
function line_style_Callback(hObject, eventdata, handles)
% hObject    handle to line_style (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.style = 4; % 设置画笔样式为直线
    handles.mypen.texts = '当前模式：自由绘制'; % 更新文本内容
    guidata(hObject, handles);

% --------------------------------------------------------------------
function eraser_style_Callback(hObject, eventdata, handles)
% hObject    handle to eraser_style (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.style = 3; % 设置画笔样式为橡皮
    handles.mypen.texts = '当前模式：橡皮'; % 更新文本内容
    guidata(hObject, handles);


% --------------------------------------------------------------------
function bold_pen_ClickedCallback(hObject, eventdata, handles)
% hObject    handle to bold_pen (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.pen_width = handles.mypen.pen_width + 5;
    if handles.mypen.pen_width > 50
        handles.mypen.pen_width = 50;
    end
    guidata(hObject, handles);
% --------------------------------------------------------------------


% --------------------------------------------------------------------
function thin_pen_ClickedCallback(hObject, eventdata, handles)
% hObject    handle to thin_pen (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.pen_width = handles.mypen.pen_width - 5;
    if handles.mypen.pen_width < 5
        handles.mypen.pen_width = 5;
    end
    guidata(hObject, handles);


% --------------------------------------------------------------------
function increase_eraser_ClickedCallback(hObject, eventdata, handles)
% hObject    handle to increase_eraser (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.eraser_size = handles.mypen.eraser_size + 5;
    if handles.mypen.eraser_size > 80
        handles.mypen.eraser_size = 80;
    end
    guidata(hObject, handles);
% --------------------------------------------------------------------


% --------------------------------------------------------------------
function decrease_eraser_ClickedCallback(hObject, eventdata, handles)
% hObject    handle to decrease_eraser (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.eraser_size = handles.mypen.eraser_size - 5;
    if handles.mypen.eraser_size < 10
        handles.mypen.eraser_size = 10;
    end
    guidata(hObject, handles);


% --------------------------------------------------------------------
function increase_rectangle_width_ClickedCallback(hObject, eventdata, handles)
% hObject    handle to increase_rectangle_width (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.rectangle_width = handles.mypen.rectangle_width + 5;
    if handles.mypen.rectangle_width > 100
        handles.mypen.rectangle_width = 100;
    end
    guidata(hObject, handles);
% --------------------------------------------------------------------


% --------------------------------------------------------------------
function decrease_rectangle_width_ClickedCallback(hObject, eventdata, handles)
% hObject    handle to decrease_rectangle_width (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.rectangle_width = handles.mypen.rectangle_width - 5;
    if handles.mypen.rectangle_width < 5
        handles.mypen.rectangle_width = 5;
    end
    guidata(hObject, handles);


% --------------------------------------------------------------------
function increase_rectangle_height_ClickedCallback(hObject, eventdata, handles)
% hObject    handle to increase_rectangle_height (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.rectangle_height = handles.mypen.rectangle_height + 5;
    if handles.mypen.rectangle_height > 100
        handles.mypen.rectangle_height = 100;
    end
    guidata(hObject, handles);
% --------------------------------------------------------------------


% --------------------------------------------------------------------
function decrease_rectangle_height_ClickedCallback(hObject, eventdata, handles)
% hObject    handle to decrease_rectangle_height (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.rectangle_height = handles.mypen.rectangle_height - 5;
    if handles.mypen.rectangle_height < 5
        handles.mypen.rectangle_height = 5;
    end
    guidata(hObject, handles);


% --------------------------------------------------------------------
function increase_circle_radius_ClickedCallback(hObject, eventdata, handles)
% hObject    handle to increase_circle_radius (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.circle_radius = handles.mypen.circle_radius + 5;
    if handles.mypen.circle_radius > 150
        handles.mypen.circle_radius = 150;
    end
    guidata(hObject, handles);


% --------------------------------------------------------------------
function decrease_circle_radius_ClickedCallback(hObject, eventdata, handles)
% hObject    handle to decrease_circle_radius (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    handles = guidata(hObject);
    handles.mypen.circle_radius = handles.mypen.circle_radius - 5;
    if handles.mypen.circle_radius < 5
        handles.mypen.circle_radius = 5;
    end
    guidata(hObject, handles);
