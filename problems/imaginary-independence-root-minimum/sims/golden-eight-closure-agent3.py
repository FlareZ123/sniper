"""Exact global minimum-cut proof for three golden-ratio eight-cover shapes."""
from pathlib import Path
import tempfile,subprocess,sys,ast,importlib.util
src=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('tables',src/'golden-eight-quantitative-tables-agent3.py')
v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)
W=ast.literal_eval((src/'golden-eight-closure-directions-agent3.txt').read_text())
assert len(W)==106 and len(set(W))==106
def run(*a,**kw):return subprocess.run(list(map(str,a)),check=True,**kw)
with tempfile.TemporaryDirectory() as t:
 p=Path(t)
 run('g++','-O3','-std=c++17','-DK=8',src/'golden-eight-quantitative-box-agent3.cpp','-o',p/'box')
 run('g++','-O3','-std=c++17',src/'golden-eight-closure-agent3.cpp','-o',p/'closure')
 v.weights(8,40,p)
 for m,n,nn in [(268435422,777,7873),(268435444,15,2609),(268435452,7220,35515)]:
  (p/'mask').write_text(str(m)+'\n')
  q=subprocess.run([str(p/'box'),'40','0',str(p/'weights8'),str(p/'mask')],capture_output=True,text=True)
  assert q.returncode==1 and len(q.stdout.splitlines())==n and q.stderr.endswith(f'total {nn} {n}\n')
  (p/f'res{m}').write_text(q.stdout)
  print(q.stderr)
 for masks,pass1,fail1,fail2 in [([268435422,268435444],789,3,0),([268435452],6790,430,17)]:
  (p/'profiles').write_text(''.join((p/f'res{m}').read_text() for m in masks))
  a=run(p/'closure',p/'weights8',p/'profiles',capture_output=True,text=True)
  assert a.stderr.endswith(f'total {pass1} {fail1}\n')
  (p/'res').write_text(a.stdout)
  v.weights(8,40,p,W)
  b=run(p/'closure',p/'weights8',p/'res',capture_output=True,text=True)
  assert b.stderr.endswith(f'total {fail1-fail2} {fail2}\n')
  if fail2:assert set(b.stdout.splitlines())==set((src/'golden-eight-two-star-residual-agent3.txt').read_text().splitlines())
  else:assert not b.stdout
  print(a.stderr,b.stderr)
  v.weights(8,40,p)
print('PASS: 2K2 and 3-star excluded; 17 two-star degree profiles remain')
