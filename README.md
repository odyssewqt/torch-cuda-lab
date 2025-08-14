# Add2 CUDA Extension

## 项目简介

`Add2` 是一个基于 PyTorch 的简单 CUDA 扩展示例，演示了如何使用 **C++/CUDA** 与 **PyTorch C++ Extension** 整合，实现自定义高性能 GPU 运算。

该项目的核心功能是向量加法，但主要目的是学习和展示 PyTorch CUDA 扩展的开发流程。

---

## 功能

- GPU 上运行简单向量加法
- 提供 Python 接口，可直接在 PyTorch 中调用
- 支持 Windows 下的 CUDA 编译
- 可扩展为更复杂的 CUDA 运算示例

---

## 项目结构

```
addVector/
├── add2.cpp         # C++ 封装，pybind11 接口
├── add2.cu          # CUDA kernel 实现
├── test.py         # Python 测试脚本，演示调用
├── setup.py         # 安装与编译配置
├── README.md        # 项目说明
└── .gitignore       # Git 忽略文件
```

---

## 环境配置

建议使用 **Python 虚拟环境**，保证依赖隔离：

- Python: 3.10
- PyTorch: 对应 CUDA 版本安装（如 CUDA 12.1）
- Visual Studio: MSVC 编译器（推荐 2019 或 2022）
- NVIDIA CUDA Toolkit: 12.x
- Ninja: 用于加速编译

### 安装示例（Windows）

```bash
# 创建虚拟环境
conda create -n torch_cuda python=3.10
conda activate torch_cuda

# 安装 PyTorch（注意 CUDA 版本）
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121

# 安装编译工具
pip install ninja
```

确保 **MSVC** 已在环境变量中，并且可以在命令行运行 `cl`。

---

## 编译与安装

使用 **setuptools** 进行编译与安装：

```bash
pip install -e .
```

或者直接：

```bash
python setup.py install
```


这样就可以生成动态链接库，同时将add2添加为python的模块了，注册在当前的虚拟环境下。
可以看到以下编译命令：

```bash
[1/2] nvcc -c add2_kernel.cu -o add2_kernel.o
```

```bash
[2/2] c++ -c add2.cpp -o add2.o
```

```bash
x86_64-linux-gnu-g++ -shared add2.o add2_kernel.o -o add2.cpython-37m-x86_64-linux-gnu.so
```

## 输出示例

```
Cuda time:  99.945us
Torch time:  99.730us
```

---

## 调用流程图

```text
Python (train.py)
        │
        ▼
PyTorch C++ Extension (add2.cpp)
        │
        ▼
CUDA Kernel (add2.cu)
        │
        ▼
GPU 执行向量加法
```

---

## 注意事项

- 确保 CUDA 版本与 PyTorch 编译版本兼容，避免出现 `CUDA mismatch` 警告。
- Windows 下必须安装 Visual Studio 的 MSVC 编译器。
- 若 PyTorch 版本升级，可能需要重新编译扩展。
- `torch_extensions` 缓存目录可能需要清理以重新编译最新代码。

---

## 扩展与开发

该项目结构可以用于：

- 自定义 CUDA 核心计算
- 将现有 C++/CUDA 代码集成到 PyTorch
- 学习 PyTorch C++ Extension 的编译流程



