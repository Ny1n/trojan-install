#!/bin/bash
set -e
echo "Trojan-1.16.0 部署脚本"

# ==========自动安装依赖 nginx wget curl socat git==========
apt update
if ! command -v nginx &>/dev/null;then
    echo "Nginx未安装，正在安装Nginx"
    apt install nginx wget curl socat git -y
fi

mkdir -p /root/trojan
cd /root/trojan

#下载你自己Release备份的tar包，后面替换成你真实链接
wget https://github.com/Ny1n/trojan-install/releases/download/v1.16.0/trojan-1.16.0-linux-amd64.tar.xz
tar xJf trojan-1.16.0-linux-amd64.tar.xz

# 使用压缩包自带config.json示例
cp trojan-1.16.0-linux-amd64/config.json /root/trojan/config.json
cp trojan-1.16.0-linux-amd64/trojan /root/trojan/
chmod +x /root/trojan/trojan

#拉取systemd服务模板
curl -Ls https://raw.githubusercontent.com/Ny1n/trojan-install/main/systemd/trojan.service -o /etc/systemd/system/trojan.service

#拉取nginx配置，放到sites‑available
curl -Ls https://raw.githubusercontent.com/Ny1n/trojan-install/main/nginx/trojan-nginx.conf -o /etc/nginx/sites-available/trojan-nginx.conf

#创建软链接启用nginx配置
ln -sf /etc/nginx/sites-available/trojan-nginx.conf /etc/nginx/sites-enabled/trojan-nginx.conf

#校验nginx配置语法，有错直接停止脚本
nginx -t

echo "====安装完成===="
echo "1、修改 /root/trojan/config.json 填写密码"
echo "2、acme.sh申请证书，生成 server.crt server.key"
echo "3、执行命令：systemctl daemon-reload && systemctl enable --now trojan"
echo "4、重载nginx：systemctl reload nginx"