

```markdown
一、目录：按作用分，看路径就知道内容
1. 按流程分目录：数据 → 模型 → 训练/评估。一个目录只做一件事，不按"代码从哪个项目复制来"或"什么时候写的"来分。
2. 一个概念一个文件，文件名说明内容。比如 OPV2V 的数据集就叫 `datasets/opv2v.py`，不要藏在 `loading_uavscenes_imgs.py` 里。
3. 被 import 的代码放在包里；直接运行的脚本放 `tools/`，包括只跑一次的预处理（`tools/data/`）；检查脚本放 `checks/`。
4. 配置放 `configs/`，只写参数不写逻辑；所有路径集中在一个 `paths.py`。
5. 依赖只能单向：tools/checks → 包；包内 datasets 和 models 都可以依赖 utils，但它们之间不互相依赖。
6. 同一个公式只写一遍（比如位姿换算），放在 `utils/`，其他地方都调用它。
```

