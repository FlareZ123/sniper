"""Exact GF(2) rank diagnostic of exceptional three-block one-free parity fiber."""
from itertools import combinations
from math import comb

def mask(xs):return sum(1<<x for x in xs)
for b in (2,3,4):
 n=3*b+1;X=set(range(n));idx={mask(U):i for i,U in enumerate(combinations(range(n),b+1))};piv={};count=0
 for x in range(n):
  Y=X-{x};y=min(Y)
  for B0 in combinations(sorted(Y-{y}),b-1):
   B={y,*B0};R=Y-B;z=min(R)
   for C0 in combinations(sorted(R-{z}),b-1):
    C={z,*C0};D=R-C
    row=(1<<idx[mask(B|{x})])^(1<<idx[mask(C|{x})])^(1<<idx[mask(D|{x})]);count+=1
    while row:
     p=row.bit_length()-1
     if p in piv:row^=piv[p]
     else:piv[p]=row;break
 nullity=len(idx)-len(piv)
 assert nullity==n-1
 print('b',b,'packings',count,'columns',len(idx),'rank',len(piv),'nullity',nullity)
