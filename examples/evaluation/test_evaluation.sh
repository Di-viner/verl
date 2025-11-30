DATA_PATH=/home/i-wusiye/verl/data/output_parquet_data/test_gen_test.parquet


python3 -m verl.trainer.main_eval \
    data.path=$DATA_PATH \
    data.prompt_key=prompt \
    data.response_key=responses 
