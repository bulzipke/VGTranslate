# VGTranslate

Lightweight server for performing OCR and machine translation on game screen captures. Suitable as an endpoint for real-time usage, VGTranslate can act as an open-source alternative to the ztranslate client. It now uses Python 3.8. Licensed under GNU GPLv3.

## Installation

1. Download this repo and extract it. If you have Git installed, you can execute: `git clone https://gitlab.com/spherebeaker/vgtranslate.git`.
2. Copy `default_config.json` to `config.json` (in the vgtranslate folder) and modify the configuration to point to the OCR/MT APIs you want to use (see the Examples section below).
3. Install Python (v3.8) on your system.
4. Execute `python setup.py install` in the base folder to install the required packages. Consider using a virtual environment.
5. Run `python serve.py` in the vgtranslate directory.

For Windows users facing issues running the above commands, you can try the pre-built release:

1. Download a release here: [vgtranslate_server_v1.05.zip](https://ztranslate.net/download/vgtranslate_serve_v1.05.zip?owner=).
2. Modify `config.json` as detailed in the subsequent section.
3. Execute `serve.exe`.

For assistance, join the RetroArch or ZTranslate discord servers and reach out to @Beaker.

## Example configurations for config.json:

You can either use Google API keys directly for vgtranslate or utilize an account with the ztranslate.net service. The ZTranslate service essentially acts as a standalone VGTranslate server set up with its own Google API keys. Its main advantage is allowing users to test VGTranslate without first signing up for Google Cloud, plus the potential for some savings via a volume discount on Google Cloud API calls. To obtain a ZTranslate API key, visit [ZTranslate](https://ztranslate.net), sign up, and navigate to the Settings page. The API key will be listed at the bottom.

As of this writing, ztranslate.net provides 10,000 calls monthly for free. Directly signing up for Google Cloud offers $300 in API credits. Given that each VGTranslate call costs about 0.2-0.3 cents, it's initially more cost-effective to use Google API keys directly rather than pooling them with ZTranslate.

Refer to [Google Cloud's Billing Management](https://cloud.google.com/billing/docs/how-to/manage-billing-account) and [Google Cloud's API Key Documentation](https://cloud.google.com/docs/authentication/api-keys) for details on account creation and API key generation. If using Google Cloud keys, ensure that you either allow all APIs or, at the very least, include the Cloud Vision API, Cloud Translation API, and Cloud Text-to-Speech API in the list of permitted APIs.

### Using ztranslate.net
```
{
    "server_host": "ztranslate.net",
    "server_port": 443,
    "default_target": "En",
    "local_server_api_key_type": "ztranslate",
    "local_server_host": "localhost",
    "local_server_port": 4404,
    "user_api_key": "ztranslate.net api key goes here",
    "local_server_enabled": true
}
```

### Using Google OCR and translation
```
{
    "default_target": "En",
    "local_server_api_key_type": "google",
    "local_server_ocr_key": "google cloud vision api key",
    "local_server_host": "localhost",
    "local_server_port": 4404,
    "local_server_translation_key": "google cloud translation api key",
    "local_server_enabled": true
}
```

### Using tesseract locally, then Google translate (experimental):
```
{
    "default_target": "En",
    "local_server_api_key_type": "tess_google",
    "local_server_host": "localhost",
    "local_server_ocr_processor": {
      "source_lang": "jpn",
      "pipeline": [
        {"action": "reduceToMultiColor",
         "options": {
           "base": "000000",
           "colors": [
             ["FFFFFF", "FFFFFF"]
           ],
           "threshold": 32
         }
        }
      ]
    },
    "local_server_port": 4404,
    "local_server_translation_key": "google cloud translation api key",
    "local_server_enabled": true
}
```

## Docker Deployment

If you prefer containerized deployment, VGTranslate is Docker-ready. Here's how you can set it up:

### Prerequisites
- Ensure you have [Docker](https://www.docker.com/get-started) and [Docker Compose](https://docs.docker.com/compose/install/) installed on your machine.

### Steps:

1. Clone the repository using `git clone https://gitlab.com/spherebeaker/vgtranslate.git`.
2. Navigate to the directory with `cd vgtranslate`.
3. Copy `default_config.json` to `config.json` (in the vgtranslate folder) and modify the configuration to point to the OCR/MT APIs you want to use (see the Examples section above).
4. Build and run the container with `docker-compose up --build`.

This will spin up a VGTranslate instance accessible on port 4404 of your machine.

## VSCode DevContainers

For developers using Visual Studio Code, VGTranslate supports the DevContainers feature, allowing you to create a consistent development environment with ease.

### Prerequisites:
- [Visual Studio Code](https://code.visualstudio.com/)
- [Remote - Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) for VS Code

### Steps:

1. Ensure you've cloned the VGTranslate repository.
2. Open Visual Studio Code.
3. Use the command palette (`Ctrl+Shift+P`) and select `Remote-Containers: Open Folder in Container`.
4. Navigate to and select the `vgtranslate` directory.
5. VS Code will build and start the dev container based on the `Dockerfile` and `.devcontainer/devcontainer.json` configurations.

Once inside the container, you can develop and test VGTranslate as if you were on a local environment, but with the consistency and isolation of a container.
