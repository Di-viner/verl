from transformers import AutoTokenizer, AutoModelForCausalLM
# from modelscope import AutoTokenizer, AutoModelForCausalLM
model_id = "Qwen/Qwen2.5-7B"
import os
os.environ['HTTP_PROXY'] = 'http://127.0.0.1:7890'
os.environ['HTTPS_PROXY'] = 'http://127.0.0.1:7890'

tokenizer = AutoTokenizer.from_pretrained(model_id, cache_dir="/data/wusiye/models")
model = AutoModelForCausalLM.from_pretrained(model_id, cache_dir="/data/wusiye/models") 


# from modelscope import snapshot_download
# snapshot_download(model_id="Qwen/Qwen3-8B", cache_dir="/mnt/jfs-wusiye/models")