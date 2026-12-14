# MotoMOLLE — Parametric Motorcycle & Vehicle MOLLE / PALS Panel

**English** | [简体中文](#简体中文)

![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)
![OpenSCAD](https://img.shields.io/badge/OpenSCAD-2021.01%2B-yellow.svg)
![Dependencies](https://img.shields.io/badge/dependencies-none-brightgreen.svg)

A single-file, zero-dependency parametric generator for rigid MOLLE / PALS panels aimed at
**motorcycles and vehicles** — pannier lids, tail racks, crash-bar bags, trunk walls.
Open it, nudge the sliders, hit `F6`, print.

Verified locally with OpenSCAD 2021.01: all six bundled presets export watertight STLs
(`Simple: yes` from CGAL), and every preset is re-rendered by CI on each push.

---

## English

### Why this exists

Most MOLLE generators are either web-only black boxes or pull in BOSL2/MCAD and break on
web customizers. MotoMOLLE is **one `.scad` file, pure native OpenSCAD** — it renders on
desktop OpenSCAD, on MakerWorld's Parametric Model Maker, and in `openscad-wasm` browser
customizers, unchanged.

### Features

- **Two sizing modes** — `grid` auto-sizes the outer frame from the MOLLE column/row count;
  `fixed` takes a target mm size (e.g. a pannier lid) and fits the largest grid that still
  respects every edge's minimum border, centering the grid and splitting the slack evenly.
- **Four MOLLE variants**
  - `standard_pals` — standard rigid PALS slots (`30 × 25.4 mm` openings on `38.1 mm` pitch;
    set `38.1 × 25.4` + `bar_width_x = 12.7` for truck/off-road rigid panels).
  - `lasercut_slit` — laser-cut style slits (`rows + 1` slit rows), stiff and material-cheap.
  - `hex_hybrid` — tactical hex-chamfered openings plus hex lightening holes at every
    internal bar intersection.
  - `tie_combo` — standard PALS slots plus zip-tie / bungee slots in the horizontal bars,
    for cable runs, a compressor hose or a tool roll.
- **Four independently configured edges** — `flat`, `paracord`, `tie_slot`, `joint_male`,
  `joint_female`, one setting per side.
- **2-axis edge feature control** — Axis 1 sets the outer wall and the PALS-side gap
  independently; Axis 2 spaces holes along the edge (aligned to the PALS span or the full
  board span) with end margins and a whole-row shift.
- **Bolted half-thickness lap joints** — tile past a 256 × 256 build plate with a stepped
  `T/2` overlap. `cs_and_hex` gives a countersunk screw on the front and a hex anti-loosening
  nut pocket on the back — the combo that survives motorcycle vibration. `joint_corner_style`
  switches between `relief` (cut corners so L / T / 2×2 layouts never collide) and `bolted`
  (keep the same-gender overlap corner and drill a shared center lock bolt through a 2×2).
- **Fast stepped chamfers** — multi-slice `offset()` + `linear_extrude()` instead of
  `minkowski()`. 45° top/bottom safety chamfers render in seconds, not minutes.
- **Parametric +Z stiffening ribs** — internal ribs that snap onto solid MOLLE bars, three
  perimeter strategies (`none` / `follow_dir` / `full_frame` continuous rounded loop),
  `x` / `y` / `xy` directions, three cross-sections (trapezoid / triangle / chamfered rect),
  tapered free ends, and optional extension across the seam onto `joint_female` flanges with
  automatic nut/bolt clearance pockets.

### Files

| File | What it is |
| :--- | :--- |
| `moto_molle_panel.scad` | The generator. Single file, no `include` / `use`. |
| `presets.json` | Six OpenSCAD Customizer presets (loads automatically when in the same folder). |
| `README.md` | This document. |
| `LICENSE` | MIT. |
| `.github/workflows/validate.yml` | CI: validates preset keys and renders all six presets. |

### Quick start

1. Open `moto_molle_panel.scad` in **OpenSCAD 2021.01+**. `presets.json` sits next to it, so
   the Customizer dropdown in the top-right already lists six presets.
2. Adjust parameters group by group, press `F5` to preview, `F6` to render, then export
   `.stl` or `.3mf`.
3. Command line:

```bash
openscad -o pannier_5x4.stl -p presets.json -P default_pannier_5x4 moto_molle_panel.scad
```

Web: upload the `.scad` to MakerWorld's Parametric Model Maker, or drop it into any
`openscad-wasm` customizer — no libraries to upload.

### Print settings

| Item | Recommendation | Why |
| :--- | :--- | :--- |
| **Filament** | **ASA / PETG / PA-CF** | Plain PLA softens in summer sun and engine heat radiation. Prefer UV-stable ASA for open-air or black vehicles. |
| **Orientation** | **Front face (Z = 0) flat on the bed**, ribs up (+Z) | No supports for standard and `joint_male` panels. Only `joint_female` needs a tiny flat support under the lap step when ribs are enabled. |
| **Walls / infill** | **4–5 perimeters, 25–35 % gyroid** | Perimeters, not infill, carry the load in screw holes and ribs. |
| **Fasteners** | **M4 / M5 stainless countersunk + nylon lock nuts** | Use medium threadlocker (e.g. Loctite 243) on joints; long rides shake things loose. |

### Presets

| Preset | Description |
| :--- | :--- |
| `default_pannier_5x4` | 5×4 standard PALS pannier panel, strap slots left/right aligned to the PALS grid. |
| `lasercut_light_ribbed_x` | 4×5 lightweight laser-slit panel, paracord holes top/bottom, 3 triangular-section X ribs + parallel edge ribs. |
| `hex_hybrid_heavy_duty` | 4×3 off-road rigid pitch (38.1 × 25.4), hex hybrid openings, continuous rounded frame + XY trapezoid ribs. |
| `tiled_2x2_top_left_bolted` | 2×2 tiling demo — male edges right/bottom, bolted center lock, extended female-seam ribs. |
| `tiled_2x2_bottom_right_bolted` | The mating quadrant of the same 2×2 layout — female edges top/left. |
| `fixed_pannier_lid_300x200` | Exactly 300 × 200 mm outer frame, thickened paracord borders on all four sides, board-span hole alignment. |

### Notes & limitations

- Render time is dominated by the CGAL pass: roughly **1–2 minutes per preset** at `$fn = 32`.
  Drop `$fn` to 16 while iterating, raise it to 48–64 for the final export.
- `slot_clearance` (default `0.4 mm`) is your FDM horizontal-holes compensation dial. Measure
  the first print; bump it to 0.6 mm if a strap fights you.
- The lap joint assumes both panels share `panel_thickness` and `joint_overlap`. Mixed
  thicknesses will not mate.
- Since `edge_left` and `edge_right` can differ, the core box is **not** necessarily
  symmetric around `[0, 0]`. All internal math uses explicit `core_x_min .. core_x_max`
  values for this reason — keep that convention if you extend the file.

### Roadmap

- Optional vehicle mounting hole patterns (M5/M6 countersunk, RotopaX / RAM / U-bolt).
- Back-face standoff bosses for webbing clearance on flat-mounted lids.
- Companion accessories: heat-set-nut slot inserts, strap keepers tuned to `slot_width`.
- A `part_to_render` selector so one file emits panel + accessories.

### License

MIT — see [LICENSE](LICENSE).

---

## 简体中文

一款专为**摩托车边箱、尾箱、护杠包及车载挂载**设计的纯原生 OpenSCAD 参数化硬质 MOLLE / PALS
面板生成器。单文件零外部依赖，支持本地 OpenSCAD Customizer、MakerWorld Parametric Model Maker
与 `openscad-wasm` 网页端直接调参导出。

### 核心特性

* **双尺寸计算模式**：支持按 MOLLE 行列数自动外扩（`grid`），或输入边箱盖/安装位精确毫米长宽自动
  反推最大可容纳网格（`fixed`），剩余余量在网格四周均分。
* **4 种 MOLLE 变体孔位**：
  * `standard_pals`：标准刚性 MOLLE/PALS 矩形圆角开孔（默认 `30 × 25.4 mm` 开孔、`38.1 mm`
    水平节距；也可调整为 `38.1 × 25.4 mm` 越野车硬质板规格）。
  * `lasercut_slit`：激光切割式狭缝面板，结构刚度高且省料（`rows + 1` 排狭缝）。
  * `hex_hybrid`：战术切角六边形孔位 + 交汇筋六边形轻量化镂空。
  * `tie_combo`：标准 MOLLE 孔位 + 行间扎带/弹力绳辅助槽，方便固定线束、充气泵或工具卷。
* **四边独立自选形态与双轴孔位精调**：
  * 上、下、左、右四条边可分别设为平边（`flat`）、伞绳孔边（`paracord`）、绑带/扎带腰型孔边
    （`tie_slot`）、螺栓搭接拼接公边（`joint_male`）或母边（`joint_female`）。
  * 穿绳/穿带边支持**双轴实时调节**：垂直方向独立控制外缘壁厚（`edge_hole_outer_wall`）与
    PALS 内侧壁厚（`edge_hole_pals_gap`）；沿边方向支持按 PALS 跨度或整板跨度对齐
    （`edge_hole_span_ref`），配合两端留边（`edge_hole_end_margin`）与整排偏移
    （`edge_hole_shift`）。
* **抗震螺栓搭接拼接与 2×2 转角策略**：
  * 面向 256×256 mm 等常见热床突破尺寸限制，公/母半厚台阶搭接配合 `cs_and_hex`（正面沉头螺丝
    + 背面六角防松螺母槽），适配摩托车高频震动环境。
  * 内置 `joint_corner_style` 开关：默认 `relief`（相邻搭接边转角自动切空退让，L 型 / T 型 /
    2×2 通用不顶死），或切换 `bolted`（同公/同母重叠角中心自动补共用锁紧螺栓孔，把 2×2
    四板十字中心锁成整体）。
* **高速安全倒角与全参数化 +Z 加固肋条**：
  * 采用多层 `offset()` 阶梯挤出替代 `minkowski()`，秒级渲染顶/底 45° 安全倒角（防象脚、防割伤
    绑带与漆面）。
  * 支持三档外框模式（`none` / `follow_dir` 平行边筋 / `full_frame` 连续闭环圆角外框，消除转角
    应力集中）、实心隔筋自动吸附、自由选方向（`x` / `y` / `xy`）与数量、3 种截面（`trapezoid`
    梯形 / `triangle` 三角形 / `chamfer_rect` 倒角矩形）、两端斜面倒角收尾，以及自动跨越接缝
    延伸至 `joint_female` 母搭接边（`rib_extend_to_joint`）并避让螺母槽。

### 仓库文件

* `moto_molle_panel.scad` — 单文件零依赖主生成器（含标准 Customizer 分组注释）
* `presets.json` — OpenSCAD Customizer 预设集（含 6 组常用场景）
* `README.md` — 使用说明、参数概览与摩托车车载打印指南
* `LICENSE` — MIT 开源协议
* `.github/workflows/validate.yml` — CI：校验预设键名 + 批量渲染 6 组预设

### 参数分组

| 分组 | 内容 |
| :--- | :--- |
| 1. 整体尺寸 | 尺寸模式、行列数、目标长宽、板厚、四边最小留边 |
| 2. MOLLE 网格 | 孔型变体、开孔尺寸、横纵实心筋宽、狭缝高度与节距、圆角、FDM 补偿间隙 |
| 3. 四边形态 | 上/下/左/右独立选择 flat / paracord / tie_slot / joint_male / joint_female |
| 4. 边缘特征细节 | 外缘壁厚、PALS 内侧壁厚、对齐基准、端部留边、整排偏移、伞绳孔径与间距、腰型孔尺寸与间距 |
| 5. 螺栓搭接 | 搭接宽度、转角策略、螺栓孔径与间距、紧固件槽型、配合公差 |
| 6. 转角与倒角 | 转角样式（圆角/斜角/直角）、圆角半径、顶/底倒角、倒角阶梯数 |
| 7. 加固肋条 | 总开关、外框模式、跨接缝延伸、方向与数量、高度宽度、截面、两端收尾 |
| 8. 质量 | `$fn` 曲线细分 |

### 快速使用

1. 使用 **OpenSCAD 2021.01+** 打开 `moto_molle_panel.scad`（`presets.json` 位于同目录，可在右上角
   Customizer 下拉框直接切换预设）。
2. 按分组调整参数，`F5` 预览、`F6` 渲染后导出 `.stl` 或 `.3mf`。
3. 命令行批量渲染示例：

```bash
openscad -o pannier_5x4.stl -p presets.json -P default_pannier_5x4 moto_molle_panel.scad
```

### 摩托车车载打印建议

| 项目 | 推荐设置 | 说明 |
| :--- | :--- | :--- |
| **耗材** | **ASA / PETG / PA-CF** | 强烈不建议用普通 PLA，夏季暴晒和引擎热辐射极易软化变形；露天或黑色车体优先选抗 UV 的 ASA。 |
| **摆放方向** | **正面（Z = 0）朝下平放** | 背面加强筋朝上，常规面板与公拼接边均无需支撑；带加强筋的母拼接边仅在搭接台阶下需要极少量平底支撑。 |
| **壁厚与填充** | **4–5 层墙，25%–35% Gyroid 填充** | 优先增加墙数（Perimeter）以提升螺丝孔与隔筋抗撕裂强度。 |
| **紧固件** | **M4 / M5 不锈钢沉头螺丝 + 尼龙防松螺母** | 拼接边建议配合中等强度螺纹胶（如 Loctite 243），防止长途骑行震松。 |

### 预设清单 (`presets.json`)

* `default_pannier_5x4`：5×4 标准 PALS 边箱挂板（左右绑带腰型孔，对齐 PALS 网格）。
* `lasercut_light_ribbed_x`：4×5 轻量化激光切割式狭缝板（上下伞绳孔 + 3 条 X 向三角形截面斜面
  加强筋 + 平行边筋）。
* `hex_hybrid_heavy_duty`：4×3 越野硬质尺寸（38.1×25.4 mm）六边形混搭板 + 连续闭环圆角外框 &
  XY 双向梯形加强筋。
* `tiled_2x2_top_left_bolted` / `tiled_2x2_bottom_right_bolted`：2×2 四板十字锁紧拼接示例
  （配 `bolted` 中心锁紧孔、X 向倒角矩形加强筋及母边延伸加固）。
* `fixed_pannier_lid_300x200`：固定 300×200 mm 外框尺寸、四边加厚留边伞绳孔的边箱盖内衬板。

### 已知限制

* 渲染主要耗时在 CGAL 求交：`$fn = 32` 下约 **1–2 分钟/预设**。调参阶段可降到 16，出图再提到 48–64。
* `slot_clearance`（默认 `0.4 mm`）就是你的 FDM 水平孔收缩补偿旋钮，首次打印后按实测调整。
* 搭接要求两块板 `panel_thickness` 与 `joint_overlap` 一致，混厚不互配。
* 因为左右两边可不同，核心区 `core` **不一定关于 `[0, 0]` 对称**；扩展本文件时请沿用显式
  `core_x_min .. core_x_max` 的写法，别假设居中。

### 开源协议

MIT，详见 [LICENSE](LICENSE)。
