# Physical AI — GR00T Pick-Orange in Isaac Sim (Brev L40S)

Runs a pre-trained GR00T N1.5 policy that drives a simulated SO-101 arm to
pick oranges and place them on a plate, in an Isaac Sim / Isaac Lab scene.
All compute on a Brev cloud L40S. No hardware, no training — inference only.

## Architecture (two halves, talk over port 5556)
- BRAIN: Isaac-GR00T inference server + pick-orange model (isolated conda env, Python 3.10)
- BODY:  Isaac Sim + Isaac Lab + LeIsaac PickOrange scene (Isaac Sim's Python 3.11)

## Files
- setup_brain.sh          rebuild the GR00T brain env from scratch
- run_brain.sh            start the brain (inference server on :5556)
- PHASE2_twin_upgrade.md  roadmap: turn this sim into a true Physical AI twin

## Run order
1. Brain:  bash run_brain.sh
   -> wait for "Server is ready and listening on tcp://0.0.0.0:5556"
2. Body (second terminal, Isaac Sim's Python, NOT the conda env):
   cd /workspace/leisaac
   /workspace/isaaclab/isaaclab.sh -p scripts/evaluation/policy_inference.py \
     --task=LeIsaac-SO101-PickOrange-v0 --policy_type=gr00tn1.5 \
     --policy_host=localhost --policy_port=5556 --policy_timeout_ms=5000 \
     --policy_action_horizon=16 \
     --policy_language_instruction="Pick up the orange and place it on the plate" \
     --device=cuda --enable_cameras --livestream 2
3. Watch: open the /viewer/ URL of the Brev instance.

## Key gotchas learned
- Match code to model: git checkout n1.5-release in Isaac-GR00T (main dropped N1.5).
- Isolate the brain: separate conda env (Python 3.10) so it cannot break Isaac Lab (numpy<2).
- flash-attn: install the PREBUILT cp310 wheel (no nvcc on the instance to compile).
- Clear Isaac Sim shell hijacks in the conda env: unalias python; unalias pip; unset PYTHONPATH.
- LeIsaac scene asset is a separate download (releases v0.1.0: kitchen_with_orange.zip).
- For cloud viewing, add --livestream 2 to the body command.
