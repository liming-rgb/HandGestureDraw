clc
clear
close all


%导入python环境
pyenv('Version','D:\tools_app\anaconda\envs\matlab\python.EXE');
% 导入 MediaPipe 模块
mp = py.importlib.import_module('mediapipe');
np = py.importlib.import_module('numpy');
cv2 = py.importlib.import_module('cv2');