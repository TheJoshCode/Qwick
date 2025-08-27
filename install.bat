conda create -p ./venv python=3.11 -y

conda activate ./venv

pip install sounddevice
pip install flask
pip install werkzeug
pip install playsound3
pip install TTS
pip install sentence-transformers
pip install faiss-cpu
pip install requests
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu128

rem cuda whisper
git clone https://github.com/ggml-org/whisper.cpp.git
cmake -B build -DGGML_CUDA=1
cmake --build build -j --config Release

