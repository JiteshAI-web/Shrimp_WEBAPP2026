@echo off
REM YOLOv8 Shrimp Detection - GPU-Optimized Setup for Windows
REM Dataset: 247 train, 27 valid images

echo ========================================
echo 🦐 YOLOv8 Shrimp Detection - GPU Setup
echo ========================================
echo.
echo System: Windows with GPU (12GB RAM, 400GB SSD)
echo Dataset: 247 training + 27 validation images
echo.

REM Create project structure
echo [1/6] Creating project structure...
mkdir shrimp_detection\data\train\images 2>nul
mkdir shrimp_detection\data\train\labels 2>nul
mkdir shrimp_detection\data\valid\images 2>nul
mkdir shrimp_detection\data\valid\labels 2>nul
mkdir shrimp_detection\runs\detect 2>nul
mkdir shrimp_detection\models 2>nul
mkdir shrimp_detection\scripts 2>nul
mkdir shrimp_detection\test_images 2>nul
mkdir shrimp_detection\outputs 2>nul

cd shrimp_detection

REM Copy files
echo [2/6] Setting up configuration files...
copy ..\requirements_gpu.txt requirements.txt >nul 2>&1
copy ..\train_gpu.py scripts\train.py >nul 2>&1
copy ..\detect.py scripts\detect.py >nul 2>&1
copy ..\validate.py scripts\validate.py >nul 2>&1
copy ..\data.yaml data\data.yaml >nul 2>&1

REM Create virtual environment
echo [3/6] Creating virtual environment...
python -m venv venv

REM Activate virtual environment
echo [4/6] Activating virtual environment...
call venv\Scripts\activate.bat

REM Upgrade pip
echo [5/6] Upgrading pip...
python -m pip install --upgrade pip

REM Install dependencies with GPU support
echo [6/6] Installing dependencies (GPU-enabled PyTorch)...
echo This may take 5-10 minutes depending on internet speed...
echo.
echo Installing PyTorch with CUDA support...
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu118

echo Installing YOLOv8 and dependencies...
pip install ultralytics opencv-python numpy matplotlib Pillow PyYAML scipy

echo.
echo ========================================
echo ✅ GPU Setup Completed Successfully!
echo ========================================
echo.
echo 📋 NEXT STEPS:
echo.
echo 1. Copy your Roboflow dataset to shrimp_detection\data\
echo    - Place 247 images in: data\train\images\
echo    - Place 247 labels in: data\train\labels\
echo    - Place 27 images in: data\valid\images\
echo    - Place 27 labels in: data\valid\labels\
echo.
echo 2. Verify data\data.yaml has correct class names
echo.
echo 3. Start training:
echo    cd scripts
echo    python train.py
echo.
echo 4. Training will use GPU automatically!
echo    Expected time: ~15-30 minutes for 100 epochs
echo.
echo ========================================
echo 🔧 QUICK COMMANDS:
echo ========================================
echo Activate venv:  venv\Scripts\activate.bat
echo Train model:    cd scripts ^&^& python train.py
echo Run detection:  cd scripts ^&^& python detect.py
echo Validate model: cd scripts ^&^& python validate.py
echo ========================================
echo.

pause
