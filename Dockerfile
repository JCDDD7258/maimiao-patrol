# Render 免费 Web Service 用的 Dockerfile
# 仓库里只放两个文件：这个 Dockerfile 和 server.zip（里面是完整的 server/ 代码）
# 构建时用 Python 自带的 zipfile 解开，不依赖 unzip 命令，也不装任何第三方包
FROM python:3.11-slim

WORKDIR /app

COPY server.zip /tmp/server.zip

RUN python -c "import zipfile; zipfile.ZipFile('/tmp/server.zip').extractall('/app')" \
    && mkdir -p /app/scripts/.cache \
    && chmod -R 777 /app/scripts \
    && rm -f /tmp/server.zip

# 时区必须是北京时间，否则开锁时长会差 8 小时
ENV TZ=UTC-8 \
    MM_SKILL_DIR=/app/scripts \
    PYTHONIOENCODING=utf-8 \
    PYTHONUTF8=1 \
    MM_TIMEOUT=900

# Render 会注入 PORT，app.py 自己读 PORT，这里只是声明
EXPOSE 80

CMD ["python", "app.py"]
