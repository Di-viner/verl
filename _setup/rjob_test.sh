rjob submit \
    --charged-group=step2_alignment --private-machine=group \
    --gpu 8 --cpu 100 --memory 400000 \
    --gang-start=True --host-network=True --replica=1 \
    --name="verl-test15" \
    --mount=juicefs+s3://oss.i.shaipower.com/wsy:/mnt/jfs-wusiye \
    -e DISTRIBUTED_JOB=true \
    -e STEP_ONE_CODE_HOME=/mnt/jfs-wusiye/verl \
    --custom-resources rdma/mlnx_shared=8 --custom-resources mellanox.com/mlnx_rdma=1 \
    --image hub.i.basemind.com/stepmind/megatron-step:test-optimus-3.13.2.post1-stepccl-0.0.4.post5-vllm-0.8.5.post19-20251030-1444836 \
    -- bash /mnt/jfs-wusiye/verl/examples/ppo_trainer/run_qwen2.5-0.5b_test.sh
    
