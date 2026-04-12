# Dockerfile collections

## 概要

覚書を含めた Docker containerの設定ファイル集となる予定。
各ディレクトリに引用元、使用方法を記載する。


## ディレクトリ構成



## systemdサービスへの登録

[ここ](https://gist.github.com/mosquito/b23e1c1e5723a7fd9e6568e5cf91180f)を見る。

FILE: /etc/systemd/system/docker-compose@.service
```
[Unit]
Description=%i service with docker compose
PartOf=docker.service
After=docker.service

[Service]
Type=oneshot
RemainAfterExit=true
WorkingDirectory=/etc/docker/compose/%i
ExecStart=/usr/bin/docker-compose up -d --remove-orphans
ExecStop=/usr/bin/docker-compose down

[Install]
WantedBy=multi-user.target
```

```sh
mkdir -p /etc/docker/compose/
cd /etc/docker/compose/
git clone ....
```
docker-compose.ymlをこのディレクトリにディレクトリを掘ってから配置する。
`/etc/docker/compose/homeassitant` の場合は、
ディレクトリ名がサービス名 `docker-compose@homeassitant` となる。

`/etc/default/docker`

```yaml
version: '3'
services:
  homeassistant:
    container_name: homeassistant
    image: "ghcr.io/home-assistant/home-assistant:stable"
    environment:
      - TZ=Asia/Tokyo
    volumes:
      - ./homeassistant/config:/config
      - /etc/localtime:/etc/localtime:ro
      - /run/dbus:/run/dbus:ro
    devices:
      - /dev/ttyUSB0:/dev/ttyUSB0

    privileged: true
    restart: unless-stopped
    network_mode: host
```



FILE: /etc/docker/daemon.json
```plain
{
  "log-driver": "journald"
}
```


FILE: /etc/systemd/system/docker-cleanup.timer
```plain
[Unit]
Description=Docker cleanup timer

[Timer]
OnUnitInactiveSec=12h

[Install]
WantedBy=timers.target
```

FILE: /etc/systemd/system/docker-cleanup.service
```plain

```



