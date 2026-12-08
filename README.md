## via docker compose (client):
```yaml
configs:
  phobfs-cfg:
    content: |
      [main]
      source-lport = 51821
      target = x.x.x.x:51822
      key = hunter2
      verbose = DEBUG

services:
  phobfs:
    container_name: phobfs
    image: phobfs:custom
    build:
      context: https://github.com/ntrrpt/docker-phobos-obfuscator.git
    configs:
      - source: phobfs-cfg
        target: /etc/wg-obfuscator/wg-obfuscator.conf
    ports:
      - "51821:51821/udp"
    restart: unless-stopped
```
