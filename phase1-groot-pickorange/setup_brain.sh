#!/bin/bash
# ============================================================
# SETUP: GR00T pick-orange BRAIN (inference server)
# Rebuilds the isolated GR00T environment from a fresh instance.
# BODY (Isaac Lab/LeIsaac) is separate — this is ONLY the brain.
# ============================================================

# 1. Install micromamba (isolated env manager)
cd ~
curl -Ls https://micro.mamba.pm/api/micromamba/linux-64/latest | tar -xvj bin/micromamba
export MAMBA_ROOT_PREFIX=/workspace/micromamba
eval "$(~/bin/micromamba shell hook -s bash)"

# 2. Create clean Python 3.10 env (3.10 = flash-attn wheels exist)
micromamba create -y -n gr00t python=3.10
micromamba activate gr00t

# 3. CRITICAL: clear Isaac Sim's shell hijacks + polluting path
unalias python 2>/dev/null
unalias pip 2>/dev/null
unset PYTHONPATH

# 4. Get GR00T at the N1.5-compatible release (matches our model)
cd /workspace/Isaac-GR00T
git checkout n1.5-release

# 5. Install GR00T base deps into the clean env
pip install -e .[base]

# 6. flash-attn: use the PREBUILT wheel (no compile; needs no nvcc)
pip install https://github.com/Dao-AILab/flash-attention/releases/download/v2.7.1.post4/flash_attn-2.7.1.post4+cu12torch2.5cxx11abiFALSE-cp310-cp310-linux_x86_64.whl

# 7. Fill remaining runtime libs
pip install "numpy==1.26.4" "albumentations==1.4.18" tyro pyzmq

echo "=== BRAIN setup complete. Start server with run_brain.sh ==="
