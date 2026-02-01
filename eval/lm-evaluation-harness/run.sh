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
#SBATCH --gres=gpu:4


export HF_HOME="$HOME/.cache/huggingface"
export HF_DATASETS_CACHE="$HF_HOME/datasets"
export TRANSFORMERS_CACHE="$HF_HOME/hub"
export HF_DATASETS_OFFLINE=1
export TRANSFORMERS_OFFLINE=1
export HF_HUB_ENABLE_OFFLINE_MODE=1

lm_eval \
    --model vllm \
    --model_args pretrained=/home/cfiltlab/23d0372/.cache/huggingface/hub/models--simplescaling--s1.1-32B/snapshots/7b641db5bccde475f38ab3ee8345b4521ab12d64,tokenizer=/home/cfiltlab/23d0372/.cache/huggingface/hub/models--simplescaling--s1.1-32B/snapshots/7b641db5bccde475f38ab3ee8345b4521ab12d6004,dtype=bfloat16,tensor_parallel_size=4 \
    --tasks aime24_figures,aime24_nofigures \
    --batch_size auto \
    --apply_chat_template \
    --output_path s1.1forcingignore1wait \
    --log_samples \
    --gen_kwargs "max_gen_toks=32768,max_tokens_thinking=auto,thinking_n_ignore=1,thinking_n_ignore_str=Wait"
