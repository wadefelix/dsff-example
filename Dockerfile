FROM python:3.11-slim-bookworm

ENV APP_ROOT /app
ENV TIME_ZONE=UTC

WORKDIR ${APP_ROOT}/

RUN sed -i "s#deb.debian.org#mirrors.tuna.tsinghua.edu.cn#g" /etc/apt/sources.list.d/debian.sources \
 && sed -i "s#security.debian.org#mirrors.tuna.tsinghua.edu.cn#g" /etc/apt/sources.list.d/debian.sources

ENV DEBIAN_FRONTEND noninteractive
RUN apt-get update \
 && apt-get install -yq --no-install-recommends \
    build-essential \
    vim \
    unzip \
    curl \
    sqlite3 \
    git \
    && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

 RUN pip install --no-cache-dir -i https://pypi.tuna.tsinghua.edu.cn/simple git+https://github.com/wadefelix/DjangoSwitchableFileField.git

WORKDIR ${APP_ROOT}
COPY requirements.txt .
RUN pip install --no-cache-dir -i https://pypi.tuna.tsinghua.edu.cn/simple  -r requirements.txt

ENTRYPOINT ["./entrypoint.sh"]

COPY . ${APP_ROOT}
RUN python manage.py collectstatic --noinput && \
    chmod u+x entrypoint.sh
