"""Exact four-variable E4 finite parts (run from sims)."""
import collections, pathlib, re, subprocess, tempfile
from math import gcd
def run(args,**kw):
 return subprocess.run(list(map(str,args)),check=True,text=True,capture_output=True,**kw)
with tempfile.TemporaryDirectory() as T:
 B={}
 for stem in ('rank3_gcd57','moddiff_dep_rank57','align_dep57','planar_lattice57','profile78_57','highcover4_57'):
  B[stem]=pathlib.Path(T)/stem
  run(['g++','-std=c++17','-O3',stem+'.cpp','-o',B[stem]])
 R=run([B['rank3_gcd57'],4,4]);print(R.stderr)
 print(run(['python3','four_planar57.py'],input=R.stdout).stdout)
 W=run([B['highcover4_57'],2,7]);print(W.stdout,W.stderr)
 assert len(W.stdout.splitlines())==2
 C=set();cases=0
 for p in (2,3,5,7):
  q=run([B['moddiff_dep_rank57'],4,p,4,4]);print(q.stdout)
  ds=q.stdout.split(' d=')[1].strip().strip(',')
  if ds:
   for d in map(int,ds.split(',')):
    res=run([B['align_dep57'],4,d,4,p]);cases+=1;C.update(res.stdout.splitlines());print(res.stderr)
 assert cases==12 and len(C)==382
 q=run([B['profile78_57'],4,3],input='\n'.join(sorted(C))+'\n')
 assert collections.Counter(x.split()[-1] for x in q.stdout.splitlines())=={'PASS':342,'prior':31}
 print('nonplanar',q.stderr.strip())
 C=set()
 for d in list(range(8,21))+[24]:
  res=run([B['planar_lattice57'],4,d,d],input=R.stdout)
  print(res.stderr)
  for line in res.stdout.splitlines():
   n,dd,*a=map(int,line.split());assert n==4 and dd==d
   u,v=a[:4],a[4:]
   M=gcd(d,*u,*v)*gcd(d,gcd(*(u[i]*v[j]-u[j]*v[i] for i in range(4) for j in range(i+1,4)))//gcd(*u,*v))
   if d<=20 or M==3:C.add(line)
 assert len(C)==741
 q=run([B['profile78_57'],4,3],input='\n'.join(sorted(C))+'\n')
 assert collections.Counter(x.split()[-1] for x in q.stdout.splitlines())=={'PASS':654,'prior':87}
 print('planar',q.stderr.strip())
