#!/bin/bash
# Start the GR00T pick-orange inference server (BRAIN) on port 5556
export MAMBA_ROOT_PREFIX=/workspace/micromamba
eval "$(~/bin/micromamba shell hook -s bash)"
micromamba activate gr00t
unalias python 2>/dev/null; unalias pip 2>/dev/null; unset PYTHONPATH
cd /workspace/Isaac-GR00T
python scripts/inference_service.py --server \
  --model-path /workspace/models/so101_orange \
  --embodiment-tag new_embodiment \
  --data-config so100_dualcam \
  --denoising-steps 4 \
  --port 5556
