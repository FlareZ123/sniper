#!/usr/bin/env python3
"""Generate and certify the rational tables for the exact GMP prefix replay.
Usage: python prepare-low-degree-gmp-agent13.py [degree] > input.txt
Requires check-universal-low-degree-agent13.py in the same directory.
"""
from pathlib import Path
from functools import lru_cache
from fractions import Fraction as Q
from math import factorial, isqrt, lcm, prod
import runpy,sys
D=int(sys.argv[1]) if len(sys.argv)>1 else 10
p=Path(__file__).with_name('check-universal-low-degree-agent13.py')
sys.argv=[str(p),str(D)]
g=runpy.run_path(str(p));R=next(r for r in range(3,500) if g['big_enough'](r,r*(r-2),D));assert R>=2*isqrt(D)
assert all(x>0 for x in g['loglam'][1:])
lam,C,F,loglam=g['lam'],g['C'],g['F'],g['loglam'];tables,fdet,U=g['tables'],g['fdet'],g['U']
# Scaling q -> SCALE*q clears coefficient denominators. Each normalized
# perturbation entry is binom(a+b,a) f_(a+b), so this suffices for all minors.
series=(lam,C,*[g['scale'](f,Q(1,factorial(n))) for n,f in enumerate(F)])
SCALE=lcm(*(x.denominator for p in series for x in p))
small=prod(i for i in range(2,D+1) if all(i%j for j in range(2,isqrt(i)+1)))
if all((x*small**j).denominator==1 for p in series for j,x in enumerate(p)):SCALE=small

def scaled(seq):
 out=[]
 for j,x in enumerate(seq):
  x=x*SCALE**j;assert x.denominator==1;out.append(int(x))
 return tuple(out)

@lru_cache(maxsize=256)
def signed_table(r,s):
 out=[]
 for k,A,B,m,bounds in tables(D):
  if A[0]+B[0]!=s or k>r or not m:continue
  c=fdet(A,B); v=[a/c[0] for a in c[:m+1]]
  for delta in range(1,m+1):
   w=Q((r-k)**delta,factorial(delta))
   for j,a in enumerate(bounds[delta]):v[delta+j]-=w*a
  out.append(tuple(v))
 return out

def exact_big_enough(r,t,s):
 if any((t+2*r)*loglam[j] < Q(r,j) for j in range(1,D+1)):return False
 u=U(r,t+r,D)
 # Coefficientwise lower bound for each central cofactor block, using
 # translation budget (2) and the original rational coefficient table.
 for v in signed_table(r,s):
  for j in range(1,len(v)):
   if sum(v[i]*u[j-i] for i in range(j+1))<0:return False
 return True

def threshold(r,s):
 lo=max(1,r*(r-2+s));hi=lo
 while not exact_big_enough(r,hi,s):hi*=2
 while lo<hi:
  m=(lo+hi)//2
  if exact_big_enough(r,m,s):hi=m
  else:lo=m+1
 assert exact_big_enough(r,lo,s)
 return lo

print(D,R,SCALE)
tab=tables(D);print(len(tab))
for k,A,B,m,bounds in tab:
 e=sum(A)+sum(B)+k;v=fdet(A,B);den=prod(factorial(x) for x in A+B)
 c=scaled((Q(0),)*e+tuple(x/den for x in v))
 print(sum(1<<x for x in A),sum(1<<x for x in B),e,*c)
for r in range(3,R):
 ts=[threshold(r,s) for s in range(D-1)]
 lo=r*(r-1);hi=r+max(ts)
 print(r,*ts,lo,hi)
 for S in range(lo,hi+1):print(*scaled(U(r,S,D)))
