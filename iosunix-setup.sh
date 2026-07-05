#!/bin/bash
# ============================================================
# iOSUNIX Setup Script - ds.digitalslayer.com VIBE
# Run as root on fresh Debian UTM install
# ============================================================

set -e

echo "⚡ Initializing iOSUNIX Cyberpunk Core..."

# --- Colors & Prompt ---
cat > /etc/bash.bashrc.d/iosunix-prompt.sh << 'PROMPTEOF'
# iOSUNIX Neon Prompt
export PS1='\[\e[38;5;196m\]👹\[\e[38;5;226m\][\[\e[38;5;51m\]\u\[\e[38;5;226m\]@\[\e[38;5;201m\]\h\[\e[38;5;226m\]]\[\e[38;5;46m\]$(pwd)\[\e[38;5;226m\] 💎 \[\e[0m\] '
PROMPTEOF
mkdir -p /etc/bash.bashrc.d/

# --- MOTD Jackpot ---
cat > /etc/update-motd.d/99-iosunix << 'MOTDEOF'
#!/bin/bash
CYAN='\033[38;5;51m'
RED='\033[38;5;196m'
GOLD='\033[38;5;226m'
PINK='\033[38;5;201m'
GREEN='\033[38;5;46m'
RESET='\033[0m'

echo ""
echo -e "${RED}     ██╗ ██████╗ ███████╗██╗   ██╗███╗   ██╗██╗██╗  ██╗${RESET}"
echo -e "${RED}     ██║██╔═══██╗██╔════╝██║   ██║████╗  ██║██║╚██╗██╔╝${RESET}"
echo -e "${GOLD}     ██║██║   ██║███████╗██║   ██║██╔██╗ ██║██║ ╚███╔╝ ${RESET}"
echo -e "${GOLD}     ██║██║   ██║╚════██║██║   ██║██║╚██╗██║██║ ██╔██╗ ${RESET}"
echo -e "${CYAN}     ██║╚██████╔╝███████║╚██████╔╝██║ ╚████║██║██╔╝ ██╗${RESET}"
echo -e "${CYAN}     ╚═╝ ╚═════╝ ╚══════╝ ╚═════╝ ╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝${RESET}"
echo -e "${PINK}         ⚡ POWERED BY ds.digitalslayer.com ⚡${RESET}"
echo ""
echo -e "${GOLD}  ━━ JACKPOT ━━${RESET}  7️⃣SEVEN×10  👼ANGEL×9"
echo -e "${GOLD}  ━━ HIGH  ━━${RESET}   💎DIAMOND×7  👹DEMON×6  ☠️SKULL×5  ⚙️GEAR×5"
echo -e "${GOLD}  ━━ MID   ━━${RESET}   ⚡VOLT×4  🔥HELLFIRE×4  🤖CYBORG×3"
echo -e "${GOLD}  ━━ LOW   ━━${RESET}   🪙GOLD×2  ⚔️BLADE×2  🃏WILD×1  🗝️KEY×1"
echo ""
echo -e "${CYAN}  ★ 👼+👹 PAIR BONUS · DIAGONAL×1.5 · NEAR-JACKPOT BONUS ★${RESET}"
echo ""

# System stats
UPTIME=$(uptime -p 2>/dev/null || uptime)
LOAD=$(cut -d' ' -f1-3 /proc/loadavg)
MEM=$(free -h | awk '/^Mem:/ {print $3 "/" $2}')

echo -e "${GREEN}  ⚙ SYSTEM STATUS ⚙${RESET}"
echo -e "  ⏱ Uptime: ${GOLD}$UPTIME${RESET}"
echo -e "  📊 Load:   ${GOLD}$LOAD${RESET}"
echo -e "  🧠 Memory: ${GOLD}$MEM${RESET}"
echo ""
echo -e "${RED}  Type 'jackpot' for a random bonus message.${RESET}"
echo ""
MOTDEOF
chmod +x /etc/update-motd.d/99-iosunix

# --- Custom Commands ---
cat > /usr/local/bin/jackpot << 'CMDEOF'
#!/bin/bash
MESSAGES=(
  "💎 JACKPOT! You found the diamond in the code!"
  "👼 ANGIC BLESSING: Your compile will succeed."
  "👹 DEMON CURSE: A wild segfault appears!"
  "⚡ VOLT STRIKE: 100% CPU utilization achieved."
  "🔥 HELLFIRE: rm -rf / was blocked by guardian angel."
  "🤖 CYBORG SYNC: All systems operational."
  "🃏 WILD CARD: Today is your lucky coding day."
  "🗝️ DARK KEY: Root access granted... just kidding."
  "☠️ SKULL: Another process killed in action."
  "⚙️ GEAR SPIN: Compiling with maximum threads."
)
echo ""
echo -e "\033[38;5;226m🎰 SPINNING... 🎰\033[0m"
sleep 0.5
RND=$((RANDOM % ${#MESSAGES[@]}))
echo -e "\033[38;5;51m${MESSAGES[$RND]}\033[0m"
echo ""
CMDEOF
chmod +x /usr/local/bin/jackpot

# --- Cmatrix alias for login ---
cat > /etc/profile.d/iosunix.sh << 'PROFILEEOF'
alias matrix='cmatrix -C cyan -u 2'
alias hellfire='cmatrix -C red -u 5'
alias diamond='cmatrix -C white -u 1'
alias slots='jackpot'
PROFILEEOF

# --- Neofetch Config ---
mkdir -p /home/slayer/.config/neofetch
cat > /home/slayer/.config/neofetch/config.conf << 'NEOEOF'
print_info() {
    info title
    info underline
    info "👹 OS" distro
    info "🤖 Kernel" kernel
    info "⚙️ Uptime" uptime
    info "💎 Packages" packages
    info "🃏 Shell" shell
    info "⚡ CPU" cpu
    info "🧠 Memory" memory
}
ascii_distro="debian_small"
NEOEOF
chown -R slayer:slayer /home/slayer/.config

# --- Install extras ---
apt-get update
apt-get install -y neofetch figlet lolcat cmatrix htop btop irssi weechat nginx-light fortune-mod cowsay

# --- Nginx default page with vibe ---
cat > /var/www/html/index.html << 'HTMLEOF'
<!DOCTYPE html>
<html><head><title>iOSUNIX // ds.digitalslayer.com</title>
<style>
body { background:#050505; color:#0ff; font-family:monospace; text-align:center; margin-top:10vh; }
.neon { text-shadow:0 0 5px #0ff,0 0 10px #0ff,0 0 20px #f0f; font-size:3em; }
.slot { font-size:1.5em; margin:20px; }
</style></head>
<body>
<div class="neon">👹 iOSUNIX ONLINE 👹</div>
<div class="slot">🎰 7️⃣ 💎 👼 ⚡ 🔥 🤖 🃏 🗝️ ☠️ ⚙️ 🎰</div>
<p>Powered by <a href="https://ds.digitalslayer.com" style="color:#f0f">ds.digitalslayer.com</a></p>
</body></html>
HTMLEOF

# --- Cleanup & Finish ---
rm -f /etc/update-motd.d/10-uname 2>/dev/null || true
update-rc.d nginx defaults 2>/dev/null || true
systemctl enable nginx 2>/dev/null || true

echo ""
echo "✅ iOSUNIX Cyberpunk Core Initialized!"
echo "🎰 Reboot to see the full vibe."
echo ""
