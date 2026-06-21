# AI Route Manager

AI Route Manager 是一个用于 Xray / 3x-ui 配置的 AI 分流交互管理脚本。安装后在 FinalShell 或 SSH 终端输入 `ai`，即可打开菜单，把 ChatGPT、Claude、Gemini、Copilot、Cursor、Perplexity 等常见 AI 域名流量路由到指定出站。

它不会内置任何节点密码、UUID、PrivateKey，所有节点信息都在服务器上交互输入。

## 功能

- 查看当前出站、AI 分流规则和 sniffing 状态
- 选择已有出站作为 AI 出口
- 添加或更新 Shadowsocks 出站
- 添加或更新 VLESS Reality 出站
- 导入完整 outbound JSON，适配 hysteria2、tuic、trojan、socks、http 等自定义出站
- 管理 AI 域名和关键词规则
- 关闭 AI 分流规则，但保留出站
- 删除指定出站及指向它的路由规则
- 修复常见入站 sniffing 设置
- 测试配置、重启 Xray/x-ui、查看最近日志

## 快速安装

```bash
curl -fsSL https://raw.githubusercontent.com/bear4f/ai-route-manager/main/install.sh | sudo bash
```

如果服务器没有 `curl`，可以使用：

```bash
wget -qO- https://raw.githubusercontent.com/bear4f/ai-route-manager/main/install.sh | sudo bash
```

安装完成后直接运行：

```bash
sudo ai
```

## 手动安装

```bash
git clone https://github.com/bear4f/ai-route-manager.git
cd ai-route-manager
sudo bash install.sh
sudo ai
```

## 默认配置路径

脚本默认管理：

```bash
/usr/local/etc/xray/config.json
```

如果你的 Xray 配置不在默认路径，可以这样运行：

```bash
sudo XRAY_CONFIG=/实际/config.json ai
```

也可以调整保留备份数量：

```bash
sudo KEEP_BACKUPS=20 ai
```

## 菜单预览

```text
1. 查看当前状态
2. 选择已有出站作为 AI 出口
3. 添加 / 更新 Shadowsocks AI 出口
4. 添加 / 更新 VLESS Reality AI 出口
5. 导入完整 outbound JSON 作为 AI 出口
6. 管理 AI 域名规则
7. 关闭 AI 分流规则，不删除出站
8. 删除指定出站及相关路由
9. 修复入站 Sniffing
10. 测试 / 重启 / 日志
0. 退出
```

## 命令模式

除了交互菜单，也可以直接使用命令：

```bash
sudo ai status
sudo ai set AI-US
sudo ai off
sudo ai delete AI-US
sudo ai test
sudo ai restart
sudo ai logs
```

## 常用流程

第一次使用时，可以添加一个 Shadowsocks AI 出站：

```text
sudo ai
选择 3
输入 tag，例如 AI-US
输入地址、端口、加密方式和密码
脚本自动写入配置、测试配置并重启服务
```

以后想切换 AI 出口：

```text
sudo ai
选择 2
输入新的出站 tag
```

普通流量会继续走原来的默认出站，只有 AI 规则命中的流量走你选择的 AI 出口。

## 备份与回滚

每次修改配置前，脚本都会在原配置旁边创建备份：

```text
/usr/local/etc/xray/config.json.bak.ai.YYYYMMDD-HHMMSS
```

默认保留最近 10 个备份。配置测试失败时，脚本会自动尝试回滚到最近备份。

## 注意事项

- 不要把真实节点密码、UUID、PrivateKey 提交到 GitHub。
- 运行脚本前建议先确认当前 Xray / 3x-ui 配置可正常启动。
- 脚本依赖 `jq`，未安装时会尝试通过 `apt` 或 `yum` 自动安装。
- 如果 `geosite:category-ai-!cn` 因 geosite 数据较旧导致测试失败，脚本会自动移除该规则后再测试一次。

## 本地检查

```bash
bash -n ai
bash -n install.sh
```
