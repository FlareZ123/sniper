#!/usr/bin/env python3
"""Independent exact continuous-weight M1 certificate using the Rayleigh domain."""
from functools import lru_cache
import sympy as sp
from sympy.polys.polytools import intervals
x=sp.Symbol('x')
def coefficients(g):
 n=len(g);f=(1<<n)-1;R=[(1,0,0,0,0)];cl=[True]*(f+1)
 for m in range(1,f+1):
  bit=m&-m;i=bit.bit_length()-1;t=m^bit;cl[m]=cl[t] and not(t&~g[i]);v=[0]*5
  N=t&g[i];S=N
  while True:
   if cl[S]:
    k=S.bit_count()
    for j in range(5-k):v[j+k]+=R[t^S][j]
   if not S:break
   S=(S-1)&N
  R.append(tuple(v))
 return R[-1]
def add(g,N):
 return [a|((1<<len(g)) if N>>i&1 else 0) for i,a in enumerate(g)]+[N]
@lru_cache(None)
def poly(a):return sp.Poly.from_list([(-1)**i*v for i,v in enumerate(a)],x,domain=sp.QQ)
@lru_cache(None)
def safe(D,A,q):
 if D.is_zero:return True
 signs=[sp.sign(f.LC()) for f in [D,A,q]]
 if signs[0]<0 and signs[1]*signs[2]>0:return False
 for (a,b),m in reversed(intervals([D,A,q],inf=0)):
  if a==b==0:break
  for i,k in m.items():
   if k%2:signs[i]=-signs[i]
  if signs[0]<0 and signs[1]*signs[2]>0:return False
 return True
def main():
 g=[(1<<((i+1)%5))|(1<<((i-1)%5)) for i in range(5)];q=poly(coefficients(g)[:3]);assert q.as_expr()==x*x-5*x+5
 masks=[poly(coefficients(add(g,N))[:4]) for N in range(32)]
 for N,A in enumerate(masks):
  a=N.bit_count();b=sum(bool(N>>i&1 and N>>((i+1)%5)&1) for i in range(5))
  assert A.as_expr().expand()==((x-a)*q.as_expr()-(2*a-b)*(x-2)).expand()
  if a: assert 2*a-b>0 and A.eval(0)<0
 counts=[0,0,0];quad=set()
 for N,A in enumerate(masks):
  for M,B in enumerate(masks):
   for d in (0,1):
    P=poly(coefficients(add(add(g,N),M|(d<<5))));D=A*B-P*q;quad.add((A,B,P))
    if N and safe(D,A,q):counts[0]+=1
    elif M and safe(D,B,q):counts[1]+=1
    else:
     assert not (N or M) and P==sp.Poly(x*x-d*x,x)*q
     counts[2]+=1
 print('M1 exact Rayleigh:',counts,'distinct ordered triples',len(quad),'safe cache',safe.cache_info());assert sum(counts)==2048
if __name__=='__main__':main()
