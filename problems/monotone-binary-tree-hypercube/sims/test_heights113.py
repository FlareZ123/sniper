import subprocess
from pathlib import Path
from prefix_capacity113 import lower

root=Path(__file__).resolve().parent
for src,out in [('embed113.cpp','/tmp/embed113'),('spread113.cpp','/tmp/spread113')]:
    subprocess.run(['g++','-O3','-std=c++17',str(root/src),'-o',out],check=True)
for d in range(1,20):
    n=lower(d)
    args=['/tmp/spread113',str(n),str(d),'113','1','2','7'] if d==17 else ['/tmp/embed113',str(n),str(d),'113',str(min(3,n))]
    result=subprocess.run(args,check=True,capture_output=True,text=True,timeout=300)
    assert 'PASS ' in result.stdout and f'vertices={(1<<(d+1))-1}' in result.stdout
    print(result.stdout.strip(),flush=True)
print('All 19 exact finite certificates passed.',flush=True)
