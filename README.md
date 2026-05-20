# HeyBoxCli

小黑盒一键部署 CLI，支持消息轮询、AI 自动回复与插件扩展。

## 目录结构

```
heybox-cli/
├── run.bat                       # 一键启动器（入口）
├── .env                          # 环境配置（凭证 / 路径 / API Key）
├── mingit_runtime.zip            # 便携式 Git 运行时压缩包
│
├── heybox-core/                  # 核心仓库（自动克隆）
│   └── src/main/bot.py           机器人主程序
│
├── mingit_runtime/               # 便携式 Git 运行时（自动解压）
│   └── cmd/git.exe                Git 可执行文件
│
├── addons/                       # 外置插件目录
│   ├── deepseek-addon.json        DeepSeek AI 回复插件配置
│   └── addons-example/            插件开发示例
│
├── caches/                       # 运行时数据
│   ├── logs/                      日志文件
│   └── msg/dedup.json             消息去重缓存
│
└── README.md
```

## 快速开始

### 1. 配置 `.env`
下载 [heybox-cli](https://github.com/XiaHouSheng/heybox-cli/releases/latest) 并解压到任意目录。
在解压目录下，编辑 `.env` 文件，填写以下必要信息：

| 变量 | 说明 |
|------|------|
| `COOKIE` | 小黑盒登录凭证 |
| `HEYBOX_ID` | 机器人账号的用户 ID |
| `DEVICE_ID` | 设备 ID |
| `DEEPSEEK_API_KEY` | DeepSeek API 密钥（AI 回复用） |

### 2. 启动

双击 `run.bat`，启动器会自动完成：

1. 创建 `caches/`、`addons/` 等运行时目录
2. 解压 `mingit_runtime.zip` 获得便携 Git
3. 克隆 [heybox-core](https://github.com/XiaHouSheng/heybox-core.git) 仓库
4. 创建 Python 虚拟环境并安装依赖
5. 启动机器人

### 3. 插件系统

插件分为两类：

| 类型 | 路径 | 说明 |
|------|------|------|
| 内置插件 | `heybox-core/src/main/addons/` | 随仓库更新 |
| 外置插件 | `addons/` | 不受更新影响（推荐） |

外置插件支持 JSON 配置文件和 Python 包两种形式，参考 `addons/deepseek-addon.json` 和 `addons/addons-example/`。

## 启动流程

```
run.bat
  ├── 创建 caches/ addons/ 目录
  ├── 解压 mingit_runtime.zip（如未解压）
  ├── 克隆 heybox-core 仓库（如不存在）
  ├── 创建 & 激活虚拟环境（如不存在）
  ├── pip install -r requirements.txt
  └── python src/main/bot.py
```

## 许可证

MIT
