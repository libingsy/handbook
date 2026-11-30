#!/usr/bin/env bash
set -e

CONDA_DIR="$HOME/miniconda3"
INSTALLER="Miniconda3-latest-Linux-x86_64.sh"
URL="https://repo.anaconda.com/miniconda/$INSTALLER"
TMP="/tmp/$INSTALLER"

echo "[init_server] installing Miniconda..."
wget -q "$URL" -O "$TMP"
bash "$TMP" -b -p "$CONDA_DIR"
rm -f "$TMP"

source "$CONDA_DIR/etc/profile.d/conda.sh"

echo "[init_server] installing gpustat..."
conda install -y -n base pip
conda run -n base python -m pip install -U gpustat

echo "[init_server] installing tmux..."
conda install -y -n base -c conda-forge tmux

echo "[init_server] done"
