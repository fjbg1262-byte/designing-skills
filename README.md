# designing-skills — Claude Code 技能设计规范元技能

> **设计、进化、标准化 Claude Code 技能** — 社区验证最佳实践的可执行编码

`designing-skills` 是一个 Claude Code **元技能** (meta-skill)。它将 GitHub 社区 8 个顶级开源项目的技能设计最佳实践，系统化整合为一个可执行的技能。它不做发明，而是让社区已验证的规范变得**可用、可执行、可沉淀**。

---

## 两种操作模式

| 模式 | 用途 | 触发方式 |
|---|---|---|
| **`evolve`** | 将现有技能升级到最新规范标准 | `/designing-skills evolve [skill-name]` |
| **`precipitate`** | 将已完成的任务"沉淀"为标准化技能 | `/designing-skills precipitate` |

### evolve — 进化现有技能

读取任意已有技能的 SKILL.md → 对照 13 条规范规则逐项检查 → 报告差距 → 应用修复 → 验证

### precipitate — 沉淀任务为技能

回顾当前对话/任务 → 提取步骤、错误、工具、成功模式 → 生成标准 SKILL.md + 引用文件 → 验证 → 安装

---

## 生态研究来源

该技能编码了来自以下开源项目的社区智慧：

| 项目 | 贡献 | 链接 |
|---|---|---|
| **cc-foundry / skill-engineering** | 描述公式、激活率数据、U型注意力、KV列表+8.8pp | [GitHub](https://github.com/xobotyi/cc-foundry) |
| **skill-forge** | 铁律(Iron Law)、⚠️/⛔检查清单标记、20条反模式 | [GitHub](https://github.com/NeverSight/skills_feed) |
| **creating-skills** | 命名规则(verb-ing-noun)、渐进式披露、10项验证清单 | [aiskillstore/marketplace](https://github.com/aiskillstore/marketplace) |
| **lwndev/ai-skills-docs** | 共享规范参考(agentskills.io)、最佳实践指南 | [GitHub](https://github.com/lwndev/ai-skills-docs) |
| **Lattice** | 可组合三层架构(原子→分子→精炼器)、持续积累上下文 | [GitHub](https://github.com/techygarg/lattice) |
| **Agent Development Spec** | 四阶段工作流(检测→搭架子→访谈→完成)、~93%通过率 | [GitHub](https://github.com/SmartSunruiyang/Agent-development-specification) |
| **claude-skills** | 社区技能集合、一键安装 | [GitHub](https://github.com/Kevinchamplin/claude-skills) |
| **agent-skills-professional** | 30+行业角色技能模板 | [GitHub](https://github.com/aiagenta2z/agent-skills-professional) |

---

## 安装

```bash
# 克隆到 Claude Code 技能目录
git clone https://github.com/fjbg1262-byte/designing-skills.git ~/.claude/skills/designing-skills

# 或者手动拷贝
cp -r designing-skills ~/.claude/skills/
```

安装后，Claude Code 会自动注册该技能。你可以：
- 输入 `/designing-skills` 手动调用
- 或提及技能相关关键词（"create skill"、"design skill" 等）自动触发

---

## 文件结构

```
designing-skills/
├── SKILL.md                       # 主编排器 (207行，行为自足)
├── README.md                      # 本文件
├── references/
│   ├── specification.md           # 完整规范参考 (命名、frontmatter、渐进式披露等)
│   ├── writing-techniques.md      # 描述优化、U型注意力、KV列表策略
│   ├── workflow-patterns.md       # 工作流原型、检查点、确认门、反模式
│   ├── templates.md               # 5种技能模板 (简单/工作流/知识/编码规范/带引用)
│   ├── task-extraction.md         # "沉淀"过程 — 任务→技能转换方法论
│   └── evaluation.md              # 交付前检查清单 (40项) & 质量评分矩阵 (6维度)
└── scripts/
    └── init-skill.sh              # 引导脚本：快速初始化符合规范的新技能目录
```

---

## 为什么需要这个元技能？

Claude Code 技能生态刚兴起，研究发现：
- **26.1%** 的野生技能存在安全漏洞
- 描述写得不好的技能，**原生激活率仅 20-50%**
- 大量技能缺少铁律、检查清单、确认门等关键结构

这个元技能把分散在各处的社区智慧**系统化、结构化、可执行化**，让你：
- 不用记住 13 条规范规则和 40 项检查清单
- 完成一个任务后说一句 `precipitate`，就能得到一个符合社区标准的技能
- 已有技能说一句 `evolve` 就能自动升级

---

## 设计逻辑 (简要)

### 核心原则
- **铁律**：每一行必须证明自己的 token 成本
- **行为自足**：只读 SKILL.md 不读引用文件也必须能正确工作
- **U型注意力**：关键规则放在顶部 20% 和底部 20%
- **渐进式披露**：SKILL.md <500行，深度内容放 references/

### 每条规则的三重验证
1. **社区共识**？多个来源都说 → 采纳
2. **有数据支撑**？如 KV列表 +8.8pp → 成为核心规则
3. **场景普适**？不是 → 设定自由度(高/中/低)

---

## 局限性

- **原生激活率约 20-50%**，手动 `/designing-skills` 保证 100%
- 技能的质量取决于使用者对任务的判断力
- 社区规范在演进，本技能需跟随迭代
- 它不保证产出完美技能，而是提供经过验证的规范框架

---

## License

MIT
