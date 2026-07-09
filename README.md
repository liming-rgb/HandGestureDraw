# HandGestureDraw — 基于视觉的实时手势交互绘图平台

> 对着摄像头比划手势就能画图：捏合手指画矩形/圆形/自由线条，拇指握拳切换工具，全程无需鼠标键盘。

![screenshot](images/1.png)

## 功能演示

| 手势动作 | 效果 |
|----------|------|
| 🤏 **捏合指尖**（食指靠近拇指） | 在当前模式触发绘制 / 擦除 |
| ✊ **拇指收入掌心**后再松开 | 循环切换模式：无 → 矩形 → 圆形 → 橡皮 → 自由绘制 |
| 🖱️ 鼠标拖拽（辅助操作） | 在画板上直接绘制 / 擦除 |

**5 种工作模式：**

| 模式 | 说明 | 可调参数 |
|------|------|----------|
| 无 | 安全模式，手势不触发任何绘制 | — |
| 矩形 | 捏合时在指尖位置绘制矩形 | 宽、高（5–100 px） |
| 圆形 | 捏合时在指尖位置绘制圆形 | 半径（5–150 px） |
| 橡皮 | 捏合时擦除指尖区域（恢复原始背景） | 橡皮尺寸（10–80 px） |
| 自由绘制 | 捏合时沿指尖轨迹画线 | 颜色、粗细（5–50 px） |

**辅助功能：**
- 🎨 5 种画笔颜色（红 / 绿 / 蓝 / 黑 / 黄），3 档粗细
- 🖼️ 从摄像头抓取当前帧作为画板背景
- 📂 从本地加载任意图片作为画板背景
- ✨ Canny 边缘检测 & Otsu 二值化（作用于画板图像）
- 💾 保存画板为 PNG 图片
- 🔄 一键重置画板

## 系统架构

```
┌──────────────────────────────────────────────────────────────┐
│                     MATLAB 主循环 (hand.m)                     │
│                                                              │
│  ┌──────────┐    ┌──────────────┐    ┌───────────────────┐  │
│  │  Webcam  │───▶│ Myhands 类   │───▶│ MediaPipe Hands   │  │
│  │ 640×480  │    │ mat2np/np2mat│    │ (Python 运行时)   │  │
│  │  MJPG    │    │ 维度置换桥接  │    │ 21 关键点检测     │  │
│  └──────────┘    └──────────────┘    └───────────────────┘  │
│                                              │               │
│                                              ▼               │
│  ┌──────────┐    ┌──────────────┐    ┌───────────────────┐  │
│  │  GUI 类  │◀───│   手势逻辑    │◀───│  关键点坐标       │  │
│  │ 双轴显示 │    │ 捏合检测      │    │  (x, y 归一化)    │  │
│  │ 鼠标事件 │    │ 拇指内收检测  │    │                   │  │
│  └──────────┘    └──────┬───────┘    └───────────────────┘  │
│                         │                                    │
│                         ▼                                    │
│              ┌──────────────────┐                            │
│              │   Pens 类（绘图引擎）│                            │
│              │ insertShape 绘制   │                            │
│              │ 画板持久化 / 擦除  │                            │
│              └──────────────────┘                            │
└──────────────────────────────────────────────────────────────┘
```

## 技术栈

| 层 | 技术 | 用途 |
|----|------|------|
| 界面 | MATLAB GUIDE (`.fig`) | 双轴 GUI 布局 + 菜单回调 |
| 视觉模型 | Google MediaPipe Hands | 21 点手部关键点实时检测 |
| 跨语言桥 | MATLAB `py.*` 接口 | 零文件 I/O 的 MATLAB ↔ Python 数据流转 |
| 图像格式转换 | 自研 `mat2np` / `np2mat` | MATLAB (列优先) ↔ NumPy (行优先) 维度置换 |
| 图像处理 | MATLAB Computer Vision Toolbox | `insertShape`, Canny 边缘检测, Otsu 二值化 |
| 硬件加速 | OpenGL `hardwarebasic` | GUI 渲染加速 |

## 环境配置

### 依赖

- **MATLAB** R2014b 或更高版本（需支持 `py.*` 接口）
  - Computer Vision Toolbox
  - Image Processing Toolbox
  - Image Acquisition Toolbox（摄像头采集）
- **Python 环境**（通过 Anaconda 管理）：
  ```bash
  conda create -n mediapipe python=3.9
  conda activate mediapipe
  pip install mediapipe numpy opencv-python
  ```
- **摄像头**：USB 摄像头，支持 MJPG 格式，640×480

### 配置步骤

1. **克隆仓库**
   ```bash
   git clone https://github.com/<your-username>/HandGestureDraw.git
   ```

2. **修改 Python 解释器路径**

   打开 `hand.m`，将第 8 行的路径改为你的 Anaconda 环境路径：
   ```matlab
   pyenv('Version', 'D:\tools_app\anaconda\envs\mediapipe\python.EXE');
   % 改为你自己的路径，例如：
   % pyenv('Version', 'C:\Users\<用户名>\anaconda3\envs\mediapipe\python.EXE');
   ```

3. **测试 Python 环境**
   在 MATLAB 中运行 `test.m`：
   ```matlab
   >> test
   ```
   确认 MediaPipe、NumPy、OpenCV 模块正常导入。

4. **启动应用**
   ```matlab
   >> hand
   ```

## 使用指南

### 手势操作

| 操作 | 手势 | 触发条件 |
|------|------|----------|
| **绘图** | 🤏 拇指尖靠近食指尖 | 两指尖欧氏距离 < 20 px |
| **切换模式** | ✊ 四指握拳将拇指包入掌心 → 松开 | 拇指松开时 `mode = (mode + 1) % 5` |
| **鼠标辅助** | 在画板区域拖拽鼠标 | 支持矩形/圆形/橡皮/自由绘制 |

### GUI 菜单

| 菜单 | 选项 |
|------|------|
| **画笔样式** | 无 / 矩形 / 圆形 / 橡皮 / 自由绘制 |
| **画笔颜色** | 红色 / 绿色 / 蓝色 / 黑色 / 黄色 |
| **画笔粗细** | 粗(18px) / 中(13px) / 细(6px) / 自定义增减 |
| **橡皮大小** | 增大 / 减小（10–80 px） |
| **图像处理** | Canny 边缘检测 / 二值化 |
| **画板操作** | 保存为 PNG / 重置 / 从摄像头加载 / 从本地加载 |

### 数据流说明

每一帧的处理管线如下：

```
摄像头采集 → 水平翻转 → mat2np 维度置换 → MediaPipe 推理
    │
    ├─ 检测到手 → 绘制骨架 → 手势判定
    │                │
    │                ├─ 捏合？→ 在当前帧绘制预览图形
    │                │          └─ 松手？→ 持久化到画板图像
    │                │
    │                └─ 拇指内收？→ 标记切换状态
    │                      └─ 松开？→ 轮转工作模式
    │
    └─ np2mat 还原 → 更新 GUI 双轴显示 → drawnow 刷新
```

## 文件结构

```
project/
├── hand.m                  # 主入口：循环、手势逻辑、流程编排
├── Myhands.m               # 类：MATLAB ↔ NumPy 图像转换 + MediaPipe 调用
├── Pens.m                  # 类：绘图引擎（形状绘制、持久化、擦除）
├── Gui.m                   # 类：GUI 封装（双轴显示、鼠标事件、坐标校准）
├── guilayout.fig           # GUIDE 图形布局文件（二进制）
├── guilayout.m             # GUIDE 回调函数（菜单、按钮事件）
├── hand_landmarker.task    # MediaPipe 手部模型文件（7.8 MB）
├── test.m                  # Python 环境测试脚本
├── test.py                 # 独立 Python 手部追踪原型
├── images/                 # 截图 & UI 资源
│   ├── 1.png ~ 9.png       # 运行截图
│   ├── board.jpg/png       # 默认画板背景
│   └── eraser.jpg          # 橡皮擦图标
└── README.md
```

## 说明

本项目为一个**课程大作业**，核心价值在于展示了 MATLAB 与 Python 混合编程的可行工程方案：

- **`mat2np` / `np2mat`**：通过 `permute` + `numpy.transpose` 解决 MATLAB 列优先与 NumPy 行优先的内存布局差异，帧数据全程在内存中零文件 I/O 跨语言传递
- **独立 Anaconda 虚拟环境**：Python 依赖与 MATLAB 侧完全隔离，使用 `pyenv` 指定解释器路径
- **手势规则层设计**：在 MediaPipe 21 关键点坐标之上自研双指令逻辑（欧氏距离捏合检测 + MCP 关节包围盒拇指内收判定）
- **GUIDE 架构**：采用 `Gui` / `Pens` / `Myhands` 三模块分离设计，通过 `guidata` 进行状态共享

如果你考虑在此基础上继续开发，以下是一些方向：

- [ ] 修复 `hand.m` 中关键点索引的 off-by-one 问题（变量 `x4`/`x8` 应使用 `landmark_list{5}` / `landmark_list{9}` 对应的拇指尖和食指尖）
- [ ] 将 GUI 从 GUIDE 迁移到 App Designer
- [ ] 添加双手协作支持（如一手控制模式、一手绘制）
- [ ] 使用 MATLAB C API 直调 TFLite 模型（`hand_landmarker.task`），去除 Python 运行时依赖
- [ ] 添加性能基准测试（帧率、端到端延迟）
- [ ] 增加更多自定义手势（五指张开清屏、食指指向移动光标等）

## 许可证

MIT License
