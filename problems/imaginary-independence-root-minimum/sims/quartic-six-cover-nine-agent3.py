"""Exact all-order cover>=9 for 1+6x^2+x^4; no numerical LP."""
from fractions import Fraction
from pathlib import Path
import tempfile,subprocess,importlib.util
src=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('tables',src/'golden-eight-quantitative-tables-agent3.py')
v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)
a,b=6,1
v.zs.clear();v.tr.clear()
for sign in [-1,1]:
 u=v.div(v.add(v.I(a),v.times(sign,v.sqrt(v.I(a*a-4*b)))),v.I(2*b));den=v.add(v.I(1),u);t=v.sqrt(u);rho=v.sqrt(v.div(v.I(1),den));assert 20*rho[1]<19*v.S
 v.zs.append((v.div(v.I(1),den),v.div(v.neg(t),den)));v.tr.append((t,rho))
v.tail=lambda k,R,w:(2**k-1)*v.norm(w)*Fraction(19,20)**(R+1-k)
shape=[(0,0,1,0),(1,0,2,0),(1,0,3,-1),(1,0,3,0),(1,1,3,0),(2,1,4,0),(2,1,5,-1),(5,2,10,-1),(24,10,50,-5)]
ws=list(dict.fromkeys(shape+v.W+[(1,1,0,0)]))
w=(1,0,2,0);gap=Fraction(1,100)
low=min(v.stop_minima(6,None,w,200))-v.tail(6,200,w)
assert low-v.contribution(7,26,w)>gap*v.norm(w)
assert v.contribution(8,78)<gap
def run(*a,**kw):return subprocess.run(list(map(str,a)),check=True,**kw)
with tempfile.TemporaryDirectory() as t:
 p=Path(t)
 run('g++','-O3','-std=c++17',src/'cover-census-incremental-agent3.cpp','-o',p/'census')
 for k,n in [(7,1044),(8,12346)]:
  with (p/f'masks{k}').open('w') as f:run(p/'census',k,stdout=f)
  assert len((p/f'masks{k}').read_text().split())==n
  run('g++','-O3','-std=c++17',f'-DK={k}',src/'golden-eight-quantitative-box-agent3.cpp','-o',p/f'box{k}')
 run('g++','-O3','-std=c++17',src/'golden-eight-closure-agent3.cpp','-o',p/'closure')
 bad=v.shapes(7,25,gap,shape,p);assert len(bad)==3
 v.weights(7,25,p,ws)
 q=run(p/'box7',25,10000,p/'weights7',p/'bad7',capture_output=True,text=True)
 assert not q.stdout and q.stderr.endswith('total 59 0\n')
 print('Seven-cover PASS',flush=True)
 bad=v.shapes(8,77,Fraction(0),ws,p);assert len(bad)==624
 v.weights(8,77,p,ws)
 q=subprocess.run(list(map(str,[p/'box8',77,0,p/'weights8',p/'bad8'])),capture_output=True,text=True)
 assert q.returncode==1 and len(q.stdout.splitlines())==387 and q.stderr.endswith('total 56802 387\n')
 (p/'res').write_text(q.stdout)
 q=run(p/'closure',p/'weights8',p/'res',77,capture_output=True,text=True)
 assert q.stderr.endswith('total 285 102\n') and len(q.stdout.splitlines())==102
 (p/'res').write_text(q.stdout)
 v.weights(8,77,p,[(-100000,100000,100000,17205),(100000,-14848,-709,-3815),(100000,33347,363,199)])
 q=run(p/'closure',p/'weights8',p/'res',77,capture_output=True,text=True)
 assert q.stderr.endswith('total 102 0\n') and not q.stdout
 print('PASS: all-order cover>=9 for 1+6x^2+x^4',flush=True)
