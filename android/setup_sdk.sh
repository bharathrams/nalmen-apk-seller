#!/bin/bash

# Setup a local Android SDK in the user's home directory
SDK_DIR="/home/bharath/android-sdk"
CMDLINE_TOOLS_URL="https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip"

echo "Setting up local Android SDK at $SDK_DIR..."

mkdir -p "$SDK_DIR"
cd "$SDK_DIR"

if [ ! -d "cmdline-tools" ]; then
    echo "Downloading Android Command Line Tools..."
    curl -o cmdline-tools.zip "$CMDLINE_TOOLS_URL"
    unzip -q cmdline-tools.zip
    mkdir -p cmdline-tools/latest
    mv cmdline-tools/bin cmdline-tools/lib cmdline-tools/source.properties cmdline-tools/notice.txt cmdline-tools/latest/
    rm cmdline-tools.zip
fi

# Pre-accept licenses
echo "Accepting licenses..."
mkdir -p "$SDK_DIR/licenses"
# Common license hashes
printf "8933bad161af4178b1185d1a37fbf41ea5269c55\n24333f8a63b6825ea51551e40696df9b162d11a3\nd56f5187479451eabf01fb74abc367c37723a319\n84831b9409646a918e30573bab4c9c91346d8abd\n49a7a5b13d331215a7707e78d973577d611843b0\nae7a629141054265ca20203a649d5ce70f07a9aa\n" > "$SDK_DIR/licenses/android-sdk-license"
printf "84831b9409646a918e30573bab4c9c91346d8abd\n504667b4947dc6cff44ee7c0300230ad3e738a00\n" > "$SDK_DIR/licenses/android-sdk-preview-license"

echo "SDK setup complete."
