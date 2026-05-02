#!/bin/bash
HF_USER="vansh1sharma"
set -e
echo ""
echo "  Founder AI — Installing..."
echo ""
python3 -m pip install -q transformers peft accelerate bitsandbytes torch
mkdir -p ~/.founder-ai/adapter
cd ~/.founder-ai/adapter
python3 -c "from huggingface_hub import snapshot_download; snapshot_download('$HF_USER/founder-ai', local_dir='.')"
cd ~/.founder-ai
curl -fsSL https://raw.githubusercontent.com/Vansh-Sharma/founder-ai/main/founder_ai.py -o founder_ai.py
mkdir -p bin
echo '#!/bin/bash
python3 ~/.founder-ai/founder_ai.py "$@"' > bin/founder-ai
chmod +x bin/founder-ai bin/founder-ai
echo 'export PATH="$HOME/.founder-ai/bin:$PATH"' >> ~/.bashrc
echo ""
echo "  Done! Open NEW terminal and type: founder-ai"
echo ""