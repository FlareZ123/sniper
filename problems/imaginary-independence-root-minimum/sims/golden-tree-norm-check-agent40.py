#!/usr/bin/env python3
import sys
from functools import lru_cache
from math import isqrt
from pathlib import Path
lines=Path(sys.argv[2]).read_text().splitlines();C=int(lines[0]);W={int(p):int(w) for p,w in map(str.split,lines[1:])}
assert C==148 and len(W)==130 and all(w and p>=2 and all(p%d for d in range(2,isqrt(p)+1)) for p,w in W.items())
def norm(a):
 a0,a1,a2,a3=a;c2=a2*a2-2*a1*a3;c3=-a3*a3
 u=a0*a0-c2+3*c3;v=2*a0*a2-a1*a1-3*c2+8*c3
 n=u*u-3*u*v+v*v;assert n>0;return n
@lru_cache(None)
def data(n):
 s=0
 for p,w in W.items():
  x=n
  while x%p==0:x//=p;s+=w
 return n**C,s
from collections import Counter
counts=Counter()
for l in open(sys.argv[1]):
 z=tuple(map(int,l.split()));assert len(z)==9;n=z[0];na,nb=norm(z[1:5]),norm(z[5:]);a,u=data(na);b,v=data(nb);m=u-v
 if m>=0:assert a<<m>b,(n,na,nb,m)
 else:assert a>b<<(-m),(n,na,nb,m)
 counts[n]+=1
assert [counts[k] for k in range(1,18)]==[1,1,2,4,9,20,48,114,283,703,1790,4597,11964,31391,83135,221605,594685] and sum(counts.values())==950352
print('PASS',sum(counts.values()),'rooted-tree types; distinct norms',data.cache_info().currsize,'weights',len(W),'baseline',C)
print(sorted(counts.items()))
