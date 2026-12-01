"""Exact all-order golden-ratio eight-cover structural restriction."""
from pathlib import Path
import subprocess,tempfile,shutil,sys
from fractions import Fraction
src=Path(__file__).resolve().parent
def run(*a,**kw):return subprocess.run(list(map(str,a)),check=True,**kw)
with tempfile.TemporaryDirectory() as tmp:
 t=Path(tmp);py=t/'verify.py'
 shutil.copy(src/'golden-eight-quantitative-tables-agent3.py',py)
 run('g++','-O3','-std=c++17',src/'cover-census-incremental-agent3.cpp','-o',t/'census')
 for k,n in [(7,1044),(8,12346)]:
  with (t/f'masks{k}').open('w') as f:run(t/'census',k,stdout=f)
  assert len((t/f'masks{k}').read_text().split())==n
  run('g++','-O3','-std=c++17',f'-DK={k}',src/'golden-eight-quantitative-box-agent3.cpp','-o',t/f'box{k}')
 run(sys.executable,py,7,25000)
 assert len((t/'bad7').read_text().split())==10
 r=run(t/'box7',15,25000,t/'weights7',t/'bad7',capture_output=True,text=True)
 assert not r.stdout and r.stderr.endswith('total 156 0\n')
 print(r.stderr)
 sys.path.insert(0,str(t))
 import verify
 assert verify.contribution(8,41)<Fraction(1,40)
 run(sys.executable,py,8,40)
 masks=list(map(int,(t/'bad8').read_text().split()))
 assert len(masks)==871
 permit={268435422,268435444,268435452,268435454,268435455}
 assert permit<=set(masks)
 (t/'strict8').write_text('\n'.join(str(m) for m in masks if m not in permit)+'\n')
 r=run(t/'box8',40,0,t/'weights8',t/'strict8',capture_output=True,text=True)
 assert not r.stdout and r.stderr.endswith('total 14806 0\n')
 print(r.stderr)
 print('PASS: quantitative seven-cover gap >1/40; eight-cover cap 40 and five shapes')
