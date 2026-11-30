# Melting FVM | 三维孔隙冰–水融化

本模块采用 D3Q19 MRT 单相流场与守恒焓有限体积法（FVM）求解三维复杂孔隙中的融化与自然对流。

**下载：** [Windows EXE（72 小时试用）](https://github.com/Clifford-Wang/Soil_LBM/releases/tag/melting-fvm-v1) · [配置文件](release/config_fvm.ini) · [启动脚本](release/run_fvm.bat)。

软件从首次运行开始计时，连续 **72 小时**后停止启动。需要 Windows x64；使用 GPU 需兼容的 NVIDIA 显卡与驱动。可在配置中切换 CPU / CUDA。

## 数值方法

- 单相流：D3Q19 MRT、Guo 体积力与固液相变节点阻力。
- 热场：共轭传热、守恒焓有限体积法、TVD 对流格式。
- 时间积分：上传主控默认 Euler，可在配置中切换 SSP-RK3。
- 相变：焓–温度反演与液相率演化；温度场 f64。
- 边界：z 顶部加热、底部冷却；侧面周期，z 流场壁面。
- 输出：每样品一个 XLSX 与按频率输出的 VTR，主控默认**没有自动 NPZ 断点保护**。

## 验证结果

- [Stefan 融化与凝固、方腔融化、锡及镓融化的定量对照](validation/README.md)。该表基于研究者提供的验证汇总图转录，不代表 GitHub 发布版 EXE 已独立完成同样的全套验证。

## 运行

1. 下载 EXE、config_fvm.ini 和 run_fvm.bat，放在同一目录。
2. 把 `soil_sample_1.txt` 等二值几何文件放在 input 文件夹，矿物为 1、孔隙为 0。TXT 使用 Fortran 顺序。
3. 修改配置中的网格、步数、路径、设备与参数。
4. 双击 run_fvm.bat 启动。

**源码公开政策：** 此公开模块仅提供编译后的执行程序、配置文件和使用说明，不提供独立 Python 源码文件。打包的 Python/Taichi EXE 不能保证源码不可逆向提取。

**验证边界：** EXE 的启动与小规模运行测试不等于已完成 200³、18 土样、500000 步全流程验证。
