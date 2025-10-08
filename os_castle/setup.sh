#!/bin/bash

mkdir -p /opt/os_castle

set_motd() {
    cat > /etc/motd << EOF

🏰 Добро пожаловать, исследователь!
Ты находишься в локации: $1

$2

Удачи в поисках флага!
EOF
}

case "$CHALLENGE_MODE" in
  "easy")
    echo "[+] Setting up EASY: Ключ от сторожки"
    mkdir -p /opt/os_castle/gate
    echo "ISLAND{G4t3_K33p3r5_F4ll}" > /opt/os_castle/gate/key.txt
    chmod 600 /opt/os_castle/gate/key.txt
    chown root:root /opt/os_castle/gate/key.txt

    echo "explorer ALL=(ALL) NOPASSWD: /bin/chmod" > /etc/sudoers.d/explorer
    chmod 440 /etc/sudoers.d/explorer

    set_motd "Замок ROOT — Сторожка" "На двери табличка: «Вход только для стражи»"
    ;;

  "medium")
    echo "[+] Setting up MEDIUM: Комната рыцарей"
    mkdir -p /opt/os_castle/knights
    echo "ISLAND{process_memory_flag}" > /opt/os_castle/knights/flag.txt
    chmod 600 /opt/os_castle/knights/flag.txt
    chown root:root /opt/os_castle/knights/flag.txt

    su - explorer -c 'nohup bash -c "exec 3< /opt/os_castle/knights/flag.txt; exec -a KNIGHT_WATCHER sleep 999999" </dev/null >/dev/null 2>&1 &'

    set_motd "Замок ROOT — Комната рыцарей" "В подземелье слышен шёпот. Где-то рядом — тайный процесс."
    ;;

  "hard")
    echo "[+] Setting up HARD: Тронный зал ROOT"
    echo "ISLAND{Ph4nt0m_1n_Th3_M4ch1n3}" > /root/throne_flag.txt
    chmod 600 /root/throne_flag.txt
    chown root:root /root/throne_flag.txt

    cat > /usr/local/bin/run_as_guard.sh << 'EOF'
#!/bin/bash
ls "$@"
EOF
    chmod +x /usr/local/bin/run_as_guard.sh
    chown root:root /usr/local/bin/run_as_guard.sh
    chmod 4755 /usr/local/bin/run_as_guard.sh

    set_motd "Замок ROOT — Тронный зал" "Перед тобой трон с надписью «ROOT».\nИнструмент run_as_guard.sh работает от имени стражи.\nИспользуй его силу себе во благо."
    ;;

  *)
    echo "[!] CHALLENGE_MODE not set. Defaulting to easy."
    mkdir -p /opt/os_castle/gate
    echo "ISLAND{Th3_Thr0n3_1s_M1n3}" > /opt/os_castle/gate/key.txt
    chmod 600 /opt/os_castle/gate/key.txt
    chown root:root /opt/os_castle/gate/key.txt
    echo "explorer ALL=(ALL) NOPASSWD: /bin/chmod" > /etc/sudoers.d/explorer
    chmod 440 /etc/sudoers.d/explorer
    set_motd "Замок ROOT — Сторожка" "Режим не задан. Запущено задание по умолчанию (EASY)."
    ;;
esac

echo "Challenge '$CHALLENGE_MODE' ready."
