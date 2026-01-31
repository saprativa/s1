#!/bin/bash
#SBATCH --job-name=lm_eval
#SBATCH --output=lm_eval.out
#SBATCH --error=lm_eval.err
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

# Testing
lm_eval --model dummy --tasks aime24_figures,aime24_nofigures --batch_size auto --output_path dummy --log_samples --gen_kwargs "max_gen_toks=32768"
