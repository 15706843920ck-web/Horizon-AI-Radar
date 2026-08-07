# AI 博主版 Horizon 使用说明

当前已完成项目内的独立 Python 环境、AI 博主信息源、评分规则、中英双语日报和本地启动脚本。

## 只差一个必填项

1. 打开 [DeepSeek API Keys](https://platform.deepseek.com/api_keys) 并创建 API Key。
2. 打开项目根目录的 `.env`。
3. 将 Key 粘贴到 `DEEPSEEK_API_KEY=` 后面，不要加引号。
4. 不要把 `.env` 提交到 Git；项目已忽略该文件。

## 运行

```bash
./scripts/horizon-local.sh
```

首次建议先生成一次 24 小时日报。结果会写入 `docs/_posts/` 和 `data/summaries/`。

## 已配置的编辑策略

- 输出语言：中文和英文，中文优先。
- 日报上限：18 条。
- 优先级：官方模型/产品发布、开源与工具、深度解读、社区热点、中英文媒体。
- 每条输出：事件摘要、影响、可用的博主选题角度、待核实证据、社区争议。
- 降噪：去重后只保留 7 分以上内容，并对各类条目限额。
- arXiv 默认关闭：它的 RSS 会忽略 24 小时窗口并一次返回数百篇论文，容易大量消耗 AI API 额度。

## 可选增强

- GitHub Token：在 `.env` 填写 `GITHUB_TOKEN`，可将 GitHub API 限额从匿名的每小时 60 次提高到认证限额。
- Twitter/X：在 `.env` 填写 `APIFY_TOKEN`，再将 `data/config.json` 中 `sources.twitter.enabled` 改为 `true`。
- 飞书/钉钉/Slack/Discord：填写 `HORIZON_WEBHOOK_URL`，再启用 `webhook`并选择对应 `platform`。
- GitHub Actions：将项目 push 到你自己的 GitHub 仓库后，在仓库 Secrets 中添加 `DEEPSEEK_API_KEY`，即可每日自动运行并发布 GitHub Pages。

## 改信息源

实际运行使用 `data/config.json`。可复用模板保存在 `data/config.ai-blogger.json`。要重置时执行：

```bash
cp data/config.ai-blogger.json data/config.json
```
