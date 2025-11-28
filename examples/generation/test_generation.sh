set -x

cd /mnt/jfs-wusiye/verl
source /mnt/jfs-wusiye/miniconda3/bin/activate
conda activate my_verl

data_path=/mnt/jfs-wusiye/verl/data/parquet_data/aime2025/test.parquet
save_path=/mnt/jfs-wusiye/verl/data/output_parquet_data/test_gen_test.parquet
model_path=/mnt/jfs-wusiye/models/models--Qwen--Qwen3-8B/snapshots/b968826d9c46dd6066d109eabc6255188de91218

python3 -m verl.trainer.main_generation \
    trainer.nnodes=1 \
    trainer.n_gpus_per_node=4 \
    data.path=$data_path \
    data.prompt_key=prompt \
    data.n_samples=16 \
    data.output_path=$save_path \
    model.path=$model_path \
    +model.trust_remote_code=True \
    rollout.temperature=1.0 \
    rollout.top_k=50 \
    rollout.top_p=0.7 \
    rollout.prompt_length=2048 \
    rollout.response_length=8192 \
    rollout.tensor_model_parallel_size=2 \
    rollout.gpu_memory_utilization=0.8
