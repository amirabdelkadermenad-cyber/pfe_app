# How to Run the Chatbot

Follow these steps to set up and run the AI Assistant on a new computer.

### 1. Prerequisites
Ensure the following are installed on the computer:
*   **Ollama**: [Download here](https://ollama.com)
*   **Python 3.10 or higher**: [Download here](https://www.python.org/downloads/)
*   **Flutter SDK**: (Optional, only if building the app from source)

### 2. Set up the AI Model
Open a terminal and run the following command to download the Llama 3.1 model:
```powershell
ollama run llama3.1:latest
```
*Wait for the download to finish. You can close the terminal once it's done.*

### 3. Install Python Dependencies
Open a terminal in the project folder (`diabete_app`) and run:
```powershell
pip install fastapi uvicorn requests
```

### 4. Run the Backend Server
Start the Python backend by running:
```powershell
python chatbot.py
```
*Keep this terminal open while using the app. It should say: `Uvicorn running on http://0.0.0.0:8000`.*

### 5. Run the Flutter App
*   **Same PC (Emulator/Windows/Web)**: Simply run the app. It connects to `localhost:8000` by default.
*   **Real Phone**:
    1.  Get your PC's IP address (run `ipconfig` in terminal).
    2.  Update `lib/services/chat_service.dart`:
        ```dart
        // Change 'localhost' to your PC's IP (e.g., 192.168.1.50)
        return 'http://192.168.1.50:8000';
        ```
    3.  Ensure your phone and PC are on the **same Wi-Fi network**.

---
> [!IMPORTANT]
> **Memory Requirement**: This model requires at least **8GB - 16GB of RAM** to run smoothly. If you have less than 4GB of free RAM, you may get a "500 Internal Server Error".
