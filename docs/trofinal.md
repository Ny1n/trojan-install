# Trojan 完整部署手册
## 文档说明
本手册为学习实验用途，记录 Trojan‑1.16.0 服务端完整部署流程，包含Nginx回落伪装、证书、systemd后台自启。

> 占位符说明：
> `域名`：【域名】
> `IP`：VPS公网IP
> `pwd`：trojan服务密码

## 1.环境准备
- 系统：Debian / Ubuntu
- 开放端口：80、443、8443

```bash
apt update && apt install nginx wget curl socat git -y
```

## 2. 下载 Trojan 1.16.0
```bash
wget https://github.com/Ny1n/trojan-install/releases/download/mian/trojan-1.16.0-linux-amd64.tar.xz
tar xJf trojan‑1.16.0‑linux‑amd64.tar.xz
cd trojan‑1.16.0‑linux‑amd64
cp trojan /root/trojan/
chmod +x /root/trojan/trojan
```

## 3. 服务端 config.json 模板
```json
{
    "run_type": "server",
    "local_addr": "0.0.0.0",
    "local_port": 8443,
    "remote_addr": "127.0.0.1",
    "remote_port": 80,
    "password": [
        "pwd"
    ],
    "log_level": 1,
    "ssl": {
        "cert": "/root/trojan/server.crt",
        "key": "/root/trojan/server.key"
    }
}
```

## 4.acme.sh 申请证书
```bash
curl https://get.acme.sh | sh
source ~/.bashrc
acme.sh --issue -d 【域名】 --webroot /var/www/html --installcert --key-file /root/trojan/server.key --fullchain-file /root/trojan/server.crt
```

## 5.Nginx 配置
```nginx
server {
    listen 80;
    server_name 【域名】;
    return 301 https://$host$request_uri;
}
server {
    listen 443 ssl;
    server_name 【域名】;
    ssl_certificate /root/trojan/server.crt;
    ssl_certificate_key /root/trojan/server.key;
    location / {
        root /var/www/html;
        index index.html;
    }
}
```

## 6.systemd 服务
文件路径：`/etc/systemd/system/trojan.service`
```ini
[Unit]
Description=Trojan Service
After=network.target
[Service]
Type=simple
ExecStart=/root/trojan/trojan /root/trojan/config.json
Restart=on-failure
[Install]
WantedBy=multi-user.target
```

```bash
systemctl daemon-reload
systemctl enable --now trojan
systemctl status trojan
```

## 7. 排错
```bash
# 查看日志
journalctl -u trojan -f
# 检查端口监听
ss -tulpn | grep 8443
```
