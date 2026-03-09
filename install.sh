#!/bin/bash

# Intel Mac Toolkit Installer
# by @DukeofTrapin

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔧 Intel Mac Toolkit Installer"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

REPO="https://raw.githubusercontent.com/DukeofTrapin"
TOOLS="intel-thermal intel-power intel-battery intel-memory intel-agent"
BINS="thermal cpupower battery memory intel-agent"

# Check for Intel Mac
if [[ $(uname -m) != "x86_64" ]]; then
    echo "⚠️  Warning: This toolkit is designed for Intel Macs"
    echo "   Your architecture: $(uname -m)"
    read -p "   Continue anyway? (y/n): " confirm
    [[ "$confirm" != "y" ]] && exit 1
fi

echo "📦 Installing tools..."
echo ""

# Download and install each tool
install_tool() {
    name=$1
    bin=$2
    echo -n "   $name... "
    curl -sL "$REPO/$name/master/bin/$bin" -o "/tmp/$bin"
    if [ -s "/tmp/$bin" ]; then
        sudo cp "/tmp/$bin" "/usr/local/bin/$bin"
        sudo chmod +x "/usr/local/bin/$bin"
        echo "✅"
    else
        echo "❌ failed"
    fi
}

install_tool "intel-thermal" "thermal"
install_tool "intel-power" "cpupower"
install_tool "intel-battery" "battery"
install_tool "intel-memory" "memory"
install_tool "intel-agent" "intel-agent"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Installation complete!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Commands:"
echo "  thermal        - CPU temperature"
echo "  cpupower       - Power mode control"
echo "  battery        - Battery health"
echo "  memory         - Memory stats & cleaner"
echo "  intel-agent    - Auto-cooling daemon"
echo ""
echo "Quick start:"
echo "  thermal && battery && memory"
echo ""
