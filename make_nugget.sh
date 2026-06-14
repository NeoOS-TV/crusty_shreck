#!/bin/bash

# Clear the screen for that premium presentation look
clear
echo "=================================================="
echo "    ✨ THE HEVXM ULTIMATE .MP5 COMPILER v1.3 ✨   "
echo "       Now featuring Video Bitrate Destruction   "
echo "=================================================="
echo ""

# 1. Get the input file
read -p "📂 Drag & drop your input video file here and press Enter: " INPUT_PATH
INPUT_PATH="${INPUT_PATH%\'}"
INPUT_PATH="${INPUT_PATH#\'}"
INPUT_PATH="${INPUT_PATH%\"}"
INPUT_PATH="${INPUT_PATH#\"}"

if [ ! -f "$INPUT_PATH" ]; then
    echo "❌ Mate, that file doesn't even exist. Check your path!"
    exit 1
fi

# 2. Get the output name
read -p "✏️  Enter a name for your masterpiece (e.g., shrek_crust): " OUTPUT_NAME
if [ -z "$OUTPUT_NAME" ]; then
    OUTPUT_NAME="unnamed_nugget"
fi

# 3. Ask for Nugget Quality (36p)
read -p "🤢 Maximize Nugget Quality to 36p? (y/n): " QUALITY_CHOICE

if [[ "$QUALITY_CHOICE" =~ ^[Yy]$ ]]; then
    # VIDEO CRUSHER: 36p + Nearest Neighbor + Abysmally low 15k video bitrate
    # AUDIO DESTROYER: Mono + 8kHz + 8k audio bitrate
    FFMPEG_FLAGS="-vf scale=-2:36:flags=neighbor -b:v 15k -maxrate 15k -bufsize 30k -ac 1 -ar 8000 -ab 8k"
    echo "🚀 Initializing Total System Destruction Mode..."
else
    # Keeps original resolution
    FFMPEG_FLAGS="-c:v copy -c:a copy"
    echo "💎 Keeping original resolution. Just slapping the .mp5 wrapper on it..."
fi

echo ""
echo "🔥 Firing up the cash-register-grade processors..."
echo "=================================================="

# 4. Run the FFmpeg command
ffmpeg -i "$INPUT_PATH" $FFMPEG_FLAGS -f mp4 "${OUTPUT_NAME}.mp5" -y

if [ $? -eq 0 ]; then
    echo "=================================================="
    echo "🎉 SUCCESS! Your brand new ${OUTPUT_NAME}.mp5 is ready."
    echo "📱 Go feed it to a garbage car stereo or an old iPod."
else
    echo "=================================================="
    echo "💥 Oh no, the modern encoder rejected the nugget!"
fi
