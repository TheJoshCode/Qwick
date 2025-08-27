#!/usr/bin/env bash
set -e

# === Install Miniconda if not already installed ===
if ! command -v conda &> /dev/null; then
  echo "Conda not found. Installing Miniconda..."
  wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -O miniconda.sh
  bash miniconda.sh -b -p $HOME/miniconda
  eval "$($HOME/miniconda/bin/conda shell.bash hook)"
  conda init bash
  echo "Miniconda installed."
else
  echo "Conda already installed."
fi

# === Create & activate environment ===
conda create -p ./venv python=3.11 -y
conda activate ./venv

# === Install Python dependencies ===
pip install --upgrade pip
pip install sounddevice flask werkzeug playsound3 TTS sentence-transformers faiss-cpu requests
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu128

# === Build CUDA-enabled whisper.cpp ===
if [ ! -d whisper.cpp ]; then
  git clone https://github.com/ggml-org/whisper.cpp.git
fi
cd whisper.cpp
cmake -B build -DGGML_CUDA=1
cmake --build build -j --config Release
cd ..

echo "✅ Setup complete. Use 'conda activate ./venv' to enter the environment."
