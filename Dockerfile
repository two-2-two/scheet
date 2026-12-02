# Запуск без Docker як системна служба (Ubuntu/Debian).
# Скопіюйте проєкт у /opt/tokarka-cnc, цей файл — у /etc/systemd/system/tokarka.service, потім:
#   sudo systemctl daemon-reload && sudo systemctl enable --now tokarka
[Unit]
Description=Tokarka CNC planning
After=network.target

[Service]
WorkingDirectory=/opt/tokarka-cnc
EnvironmentFile=/opt/tokarka-cnc/.env
Environment=DATA_DIR=/opt/tokarka-cnc/data
ExecStart=/usr/bin/node --no-warnings server.js
Restart=always
User=www-data

[Install]
WantedBy=multi-user.target
