#!/usr/bin/env bash
set -e

# --- Step 1: Install Miniconda if missing ---
if ! command -v conda &> /dev/null; then
    echo "Conda not found. Installing Miniconda..."
    wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -O miniconda.sh
    bash miniconda.sh -b -p $HOME/miniconda
    rm miniconda.sh
    eval "$($HOME/miniconda/bin/conda shell.bash hook)"
    conda init bash
    echo "Miniconda installed."
else
    echo "Conda already installed."
    eval "$(conda shell.bash hook)"
fi

# --- Step 2: Create & activate conda environment ---
echo "Creating conda environment..."
conda create -p ./venv python=3.11 -y
conda activate ./venv

# --- Step 3: Install Python packages ---
echo "Installing Python dependencies..."
pip install --upgrade pip
pip install sounddevice flask werkzeug playsound3 TTS sentence-transformers faiss-cpu requests
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu128

# --- Step 4: Build whisper.cpp with CUDA ---
if [ ! -d whisper.cpp ]; then
    echo "Cloning whisper.cpp repository..."
    git clone https://github.com/ggml-org/whisper.cpp.git
fi
cd whisper.cpp
echo "Building whisper.cpp with CUDA support..."
cmake -B build -DGGML_CUDA=1
cmake --build build -j --config Release
cd ..

echo "✅ Setup complete. Activate environment with: conda activate ./venv"
