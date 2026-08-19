# Trojan‑1.16.0 实验部署工具
> 仅用于学习实验

## 一键部署命令
```bash
bash <(curl -Ls https://raw.githubusercontent.com/Ny1n/trojan-install/main/install.sh)
```

## 说明
- 版本：Trojan‑1.16.0
- 支持系统：Debian / Ubuntu
- 完整部署文档：[docs/trofinal.md](./docs/trofinal.md)
- 程序压缩包：请查看本仓库 [Releases](https://github.com/Ny1n/trojan-install/releases) 页面

## 仓库结构
```
trojan-install/
├── README.md
├── install.sh              # 一键部署脚本
├── systemd/
│   └── trojan.service      # systemd服务模板
├── nginx/
│   └── trojan-nginx.conf   # Nginx配置模板
└── docs/
    └── trofinal.md         # 完整部署手册
```

## 使用前提醒
1. 所有配置文件均使用占位符 `【你的域名】`、`【你的密码】`，部署前请替换为真实值
2. 仓库不保存真实密码、私钥、证书文件
3. 脚本执行完成后，需手动申请SSL证书并修改config.json
