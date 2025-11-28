cd /mnt/jfs-wusiye/verl
source /mnt/jfs-wusiye/miniconda3/bin/activate
conda activate my_verl
eval $(curl -s http://deploy.i.shaipower.com/httpproxy)

python3 /mnt/jfs-wusiye/verl/load_model.py