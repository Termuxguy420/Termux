#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "📦 Updating Termux packages..."
pkg update -y && pkg upgrade -y

echo "📦 Installing required packages..."
pkg install -y git make clang cmake ninja

echo "📂 Cloning extract-xiso..."
rm -rf ~/extract-xiso
git clone https://github.com/XboxDev/extract-xiso.git ~/extract-xiso

echo "🔨 Building extract-xiso..."
cd ~/extract-xiso
cmake -B build -G Ninja
cmake --build build

echo "✅ Build complete!"
echo ""
echo "👉 Example usage:"
echo "~/extract-xiso/build/extract-xiso -x \"/storage/emulated/0/Download/games/ISO INPUT/Need for Speed - Most Wanted (USA).iso\""
