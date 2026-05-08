# NER - 商品标题命名实体识别

基于商品标题文本的命名实体识别（NER）项目，用于从商品标题中提取关键属性标签（如产地、功能、品类、风格、口味等）。

## 项目结构

```
ner/
├── main.py                 # 主入口
├── src/ner/__init__.py     # NER 模块定义
├── data/ner/raw/data.json  # 标注数据集
└── .gitignore              # Git 忽略规则
```

## 数据说明

数据集位于 `data/ner/raw/data.json`，每条数据包含：

- `text` — 商品标题原文
- `label` — 实体标注列表，每个实体包含：
  - `start` / `end` — 字符位置
  - `text` — 实体文本
  - `labels` — 标签类型（如 `TAG`）

数据示例涉及的商品标题实体类型包括：产地、功能功效、品类、风格、口味、材质等。

## 环境要求

- Python 3.x

## 使用方式

```bash
python main.py
```

## 标注格式

数据采用 JSON 格式的字符级标注，适用于序列标注模型（如 BERT-CRF、BiLSTM-CRF 等）的训练。
