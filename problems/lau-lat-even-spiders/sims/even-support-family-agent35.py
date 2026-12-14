"""Exponential family of equal-sum supports, n>=5, k>=14."""
from random import Random
from pathlib import Path
from runpy import run_path
interval_sum=run_path(str(Path(__file__).with_name("even-support-agent35.py")))["interval_sum"]

def family(n,k,bits):
 assert n>=5 and 14<=k<=15*n-6
 t=(n-1)*k;m=t//2;e=t%2
 A=(n+1)*k+e;B=2*n*k+1;C=(4*n-2)*k
 H=A+B+m+C
 high=[]
 for r in range(k//2):
  rr=k-1-r
  q=rr if (bits>>r)&1 else r
  if k%2 and H%2 and r==k//2-1:q=rr
  high.extend([C+2*q+1,C+2*q+2])
 if k%2: high.append(C+k+(1-H%2))
 shift={}
 for y in high:
  c=H-y
  singleton=k%2 and y==C+k+(1-H%2)
  shift[c]=m if H%2==0 or singleton else m+1 if c%2 else m-1
 T=[]
 for f,count in ((0,m+e),(1,m)):
  for x in range(count):
   a=A+x if f==0 else A+m+1+x
   b=B+m+x if f==0 else B+x
   c=C-2*x-f
   d=shift.get(c,0)
   T.append((a-d,b,c+d))
 P=[(H-y,y) for y in high]
 G=interval_sum(k+1,H,1,A-m-2)
 assert len(T)==t and len(P)==k and len(G)==k+1 and sum(G)==H
 labs=[x for g in T+P for x in g]+G
 assert len(labs)==len(set(labs)) and 1<=min(labs)<=max(labs)<=4*n*k+1
 assert all(sum(g)==H for g in T+P)
 return H,T,P,G

if __name__=='__main__':
 rng=Random(5135); count=0
 for n in range(5,31):
  for k in range(14,min(120,15*n-6)+1):
   for _ in range(5):
    family(n,k,rng.getrandbits(k//2));count+=1
 print('PASS',count,'literal exponential-family partitions')
