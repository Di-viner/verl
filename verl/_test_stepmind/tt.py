
import time

print(time.time())
print('hello')
print(time.time())
# 写入文件
with open('tt.txt', 'w') as f:
    f.write(str(time.time()))
    f.write('\n')
    f.write(str(time.time()))
    f.write('\n')

