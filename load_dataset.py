import datasets
import utils

import os
os.environ['HTTP_PROXY'] = 'http:/127.0.0.1:7890'
os.environ['HTTPS_PROXY'] = 'http://127.0.0.1:7890'

data_source = 'Maxwell-Jia/AIME_2024'
data_name = 'aime2024'

# dataset = datasets.load_dataset(data_source, 'AIME2025-I')
dataset = datasets.load_dataset(data_source)

train_dataset = dataset['train'] if 'train' in dataset else None
val_dataset = dataset['val'] if 'val' in dataset else None
test_dataset = dataset['test'] if 'test' in dataset else None

def preprocess_data(data):
    if data is None:
        return None
    ret_data = []
    for item in data:
        ret_data.append(item)
    return ret_data

train_dataset = preprocess_data(train_dataset)
val_dataset = preprocess_data(val_dataset)
test_dataset = preprocess_data(test_dataset)


if train_dataset is not None:
    print(len(train_dataset))
    utils.save_jsonl(train_dataset, f'data/hf_data/{data_name}/{data_name}_train.jsonl')
if val_dataset is not None:
    print(len(val_dataset))
    utils.save_jsonl(val_dataset, f'data/hf_data/{data_name}/{data_name}_val.jsonl')
if test_dataset is not None:
    print(len(test_dataset))
    utils.save_jsonl(test_dataset, f'data/hf_data/{data_name}/{data_name}_test.jsonl')

