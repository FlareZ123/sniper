"""Exact diameter-profile exclusion for n=35..39. Python 3.8+, g++17."""
from functools import lru_cache
from math import comb
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess, sys

def K(n):
 if n<=14:return [0,1,3,6,12,20,33,49,74,105,151,209,303,421,605][n]
 if n%3==0:return (121*3**((n-6)//3)+66*((n-6)//3)-9)//4
 if n%3==1:return (529*3**((n-10)//3)+66*((n-10)//3)+31)//4
 return (253*3**((n-8)//3)+66*((n-8)//3)+11)//4
@lru_cache(None)
def partitions(n,k,m=100):
 if k==0:return ((),) if n==0 else ()
 if n<k or n>k*m:return ()
 return tuple((a,)+p for a in range(min(m,n-k+1),max(0,(n+k-1)//k-1),-1) for p in partitions(n-a,k-1,a))

def cap(w):
 D=len(w);z=1;pr=1
 for a in w:pr*=a;z+=pr
 pr=1
 for i in range(1,D//2+1):
  pr*=comb(w[i-1],2)
  if not pr:break
  x=pr;z+=x
  for j in range(i+1,D-i+1):
   x*=w[j-1];z+=x
 return z

def inter(a,b):
 return tuple(x for i in range(len(b)) for x in ((b[i],a[i]) if i<len(a) else (b[i],)))

def maxroot(p,q,D):
 return max((cap(inter(a,b)) for a in partitions(p-1,D//2) for b in partitions(q,(D+1)//2)),default=0)

def split_cutoff(n,p):
 """Upper bound on full G diameter, once D>=17 ruled out."""
 gap=K(n)-K(n-1);q=n-p
 for D in range(16,0,-1):
  a,b=maxroot(p,q,D),maxroot(q,p,D)
  if (D%2==0 and max(a,b)>=gap) or (D%2 and min(a,b)>=gap):
   return D
 return 0

def run(exe,start,end):
 assert 35<=start<=end<=39
 for n in range(start,end+1):
  gap=K(n)-K(n-1)
  ds=[]
  for p in range(1,n//2+1):
   q=n-p
   maxd=16
   for d in range(n-1,16,-1):
    a,b=maxroot(p,q,d),maxroot(q,p,d)
    roots=[]
    if d%2==0:
     if a>=gap:roots.append(p)
     if b>=gap and p!=q:roots.append(q)
    elif min(a,b)>=gap: roots.append(p)
    for r in roots:
     out=subprocess.check_output([exe,str(n),str(r),str(d)],text=True).strip()
     print(out,flush=True)
     assert ' NO queries=' in out
   ds.append(maxd)
  print('CUTOFF',n,ds,flush=True)

if __name__=='__main__':
 start=int(sys.argv[1]) if len(sys.argv)>1 else 35
 end=int(sys.argv[2]) if len(sys.argv)>2 else 39
 with TemporaryDirectory() as td:
  exe=str(Path(td)/'diameter')
  subprocess.check_call(['g++','-std=c++17','-O3',str(Path(__file__).with_suffix('.cpp')),'-o',exe])
  run(exe,start,end)
