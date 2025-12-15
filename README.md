# BGBye

## Installation

### Prerequisites

- Latest Node.js and npm
- python3 and python3-pip
- Windows users must use **Windows Subsystem for Linux (WSL)**
- Concurrently (optional): for running both server and client at once.
  `npm i concurrently -g`

### Quick Start (Linux/Ubuntu - One-Click Install)

For Ubuntu/Linux users, you can use the one-click installation script:

1. Clone the repository:
   ```bash
   git clone https://github.com/MangoLion/bgbye
   cd bgbye
   ```

2. Make scripts executable and run the installer:
   ```bash
   chmod +x install-bgbye.sh start-bgbye.sh
   ./install-bgbye.sh
   ```

3. After installation completes, restart your terminal or run:
   ```bash
   source ~/.bashrc
   ```

4. Start the application:
   ```bash
   ./start-bgbye.sh
   ```

The launcher script will automatically:
- Check for dependencies
- Install npm packages if needed
- Start both frontend and backend servers
- Open your browser to http://localhost:9877

### Manual Installation Steps

1. Clone the repository:
   ```
   git clone https://github.com/MangoLion/bgbye
   cd bgbye
   ```

2. Install dependencies:
   ```
   npm install
   ```

3. Set up the server:
   - **Windows**: `npm run setup-server`
   - **Linux**: `npm run setup-server:linux` or `cd server && chmod +x setup.sh && ./setup.sh`
   
   **Make sure to restart your terminal after!**

### AMD GPU
Goto `./server/setup.sh` and replace the index url with
`--index-url https://download.pytorch.org/whl/rocm6.0`

Do this **before** calling `npm run setup-server`

### Diagnosis
- NPM takes forever to install? (WSL)
  - You probably didn't install npm on WSL, so its using npm on windows. Install npm on WSL first.
- Internal server error 500 whenever submit an image/video
  - Could be CUDA issues, make sure your cuda GPU is visible (nvidia-smi)?
- Internal server error 500 whenever submit a video, but image works
  - Check if ffmpeg is installed

## Running the App

### Port Configuration

The frontend runs on **port 7881** by default. You can change this by setting the `PORT` environment variable:

**Linux/Ubuntu:**
```bash
PORT=3000 ./start-bgbye.sh
# or
PORT=3000 npm run start:linux
```

**Windows:**
```cmd
set PORT=3000
start-bgbye.bat
# or
set PORT=3000 && npm start
```

### Linux/Ubuntu (One-Click Launch)

Simply run:
```bash
./start-bgbye.sh
```

This will start the frontend on port 7881 (or your custom PORT if set).

### Manual Start

**Windows:**
```bash
npm start
```

**Linux:**
```bash
npm run start:linux
```

Or start components separately:
- **Frontend only**: `npm run start-client:linux` (Linux) or `npm run start-client` (Windows)
- **Backend only**: `npm run start-server:linux` (Linux) or `npm run start-server` (Windows)

## Moar notes

I'm so sorry this is using the long dead create-react-app template! Was setting up Cloudflare Pages for the first time and their tutorial installed CRA 💀

I'll move this stuff to Vite later