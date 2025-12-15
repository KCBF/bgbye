# Check for Python installation
if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Host "Python is not installed. Please install Python 3.8+ and rerun this script."
    exit 1
}

# Create and activate a virtual environment
python -m venv venv

# Activate the virtual environment
# For PowerShell:
. .\venv\Scripts\Activate.ps1

# Upgrade pip
python -m pip install --upgrade pip

# Install Python dependencies
pip install numpy==1.26.4
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121
pip install fastapi uvicorn transformers pillow scikit-image transparent-background rembg opencv-python-headless python-multipart requests
pip install carvekit

# Install additional requirements if requirements.txt exists
if (Test-Path "requirements.txt") {
    pip install -r requirements.txt
}

# Create directory for model and download it
$ormbgDir = "$env:USERPROFILE\.ormbg"
if (-not (Test-Path $ormbgDir)) {
    New-Item -ItemType Directory -Path $ormbgDir | Out-Null
}
Invoke-WebRequest -Uri "https://huggingface.co/schirrmacher/ormbg/resolve/main/models/ormbg.pth" -OutFile "$ormbgDir\ormbg.pth"

Write-Host "Setup completed successfully!" 