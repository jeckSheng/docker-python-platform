# Docker Python Platform

基于 Docker 的多 Python 版本开发环境，支持 Python 3.9、3.11、3.12。

## 快速开始

```bash
# 启动 Python 3.11 容器（默认）
make up

# 进入容器 shell
make shell

# 停止容器
make down
```

## 命令

| 命令 | 说明 | 示例 |
|------|------|------|
| `make up` | 启动容器（后台） | `make up PY=309` |
| `make down` | 停止所有容器 | `make down` |
| `make shell` | 进入容器交互式 shell | `make shell PY=312` |
| `make run` | 执行单次命令 | `make run PY=311 CMD='python main.py'` |
| `make pip` | 安装 pip 包 | `make pip PY=311 PKG='requests flask'` |

## 参数

| 参数 | 默认值 | 说明 |
|------|--------|------|
| `PY` | `311` | Python 版本（309 / 311 / 312） |
| `APP_DIR` | macOS/Linux: `~/www`，Windows: `./www` | 挂载到容器 `/app` 的本地目录 |

```bash
# 指定项目目录和 Python 版本
make up PY=309 APP_DIR=~/my-project
make shell PY=309
```

## 项目结构

```
├── python309/Dockerfile    # Python 3.9
├── python311/Dockerfile    # Python 3.11
├── python312/Dockerfile    # Python 3.12
├── docker-compose.yml
├── Makefile
└── .env                    # 可选配置
```
