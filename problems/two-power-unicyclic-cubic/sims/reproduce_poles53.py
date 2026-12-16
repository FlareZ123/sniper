"""Reproduce the two/three/four-pole exact finite data.
Run in this directory: python reproduce_poles53.py [max_even_order]
C++17 compiler and Python 3; NetworkX required by fourpole_transfer53.py.
"""
from pathlib import Path
import subprocess,sys
def parts(n,m=3):
 if n==0:yield ()
 for x in range(m,n+1):
  for p in parts(n-x,x):yield (x,)+p
root=Path(__file__).resolve().parent
maxn=int(sys.argv[1]) if len(sys.argv)>1 else 16
if maxn<4 or maxn>18 or maxn%2:raise ValueError('even order 4..18')
for name,folder in [('factor_poles53','factor_data53'),('fourpoles53','four_data53')]:
 subprocess.run(['g++','-O3','-std=c++17',str(root/(name+'.cpp')),'-o',str(root/name)],check=True)
 out=root/folder;out.mkdir(exist_ok=True)
 # Clear only prior generated .txt files in this dedicated output folder.
 for f in out.glob('*.txt'):f.unlink()
 for n in range(4,maxn+1,2):
  for p in parts(n):
   f=out/('_'.join(map(str,p))+'.txt')
   with f.open('w') as stream:subprocess.run([str(root/name),*map(str,p)],stdout=stream,check=True)
subprocess.run([sys.executable,str(root/'threepole_closure53.py'),str(root/'factor_data53')],check=True)
subprocess.run([sys.executable,str(root/'fourpole_transfer53.py'),str(root/'four_data53'),'76'],check=True)
