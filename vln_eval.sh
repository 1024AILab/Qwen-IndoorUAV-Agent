#!/bin/bash
set -e

source ~/miniconda3/etc/profile.d/conda.sh
mkdir -p logs

ROOT=/root/autodl-tmp/IndoorUAV-Agent

echo "[1/3] start model_runner..."
bash -c "source ~/miniconda3/etc/profile.d/conda.sh && conda activate uv && cd $ROOT && python $ROOT/online_eval/vln_eval/model_runner.py" \
  2>&1 | tee logs/model_runner.log &
MODEL_PID=$!

sleep 12

echo "[2/3] start sim_runner..."
bash -c "source ~/miniconda3/etc/profile.d/conda.sh && conda activate habitat39 && cd $ROOT && python $ROOT/online_eval/vln_eval/sim_runner.py" \
  2>&1 | tee logs/sim_runner.log &
SIM_PID=$!

sleep 1

echo "[3/3] start vln_controller..."
bash -c "source ~/miniconda3/etc/profile.d/conda.sh && conda activate habitat39 && cd $ROOT && python $ROOT/online_eval/vln_eval/vln_controller.py" \
  2>&1 | tee logs/vln_controller.log

echo "model_runner pid: $MODEL_PID"
echo "sim_runner pid: $SIM_PID"