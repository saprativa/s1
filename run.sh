#!/bin/bash
#SBATCH --job-name=vllm
#SBATCH --output=vllm.out
#SBATCH --error=vllm.err
#SBATCH --partition=dgx       
#SBATCH --qos=dgx 
#SBATCH --account=cfiltlab 
#SBATCH --cpus-per-task=32
#SBATCH --mem=256G     
#SBATCH --time=1:00:00    
#SBATCH --gres=gpu:2


export HF_HOME="$HOME/.cache/huggingface"
export HF_DATASETS_CACHE="$HF_HOME/datasets"
export TRANSFORMERS_CACHE="$HF_HOME/hub"
export HF_DATASETS_OFFLINE=1
export TRANSFORMERS_OFFLINE=1
export HF_HUB_ENABLE_OFFLINE_MODE=1

python budget.py