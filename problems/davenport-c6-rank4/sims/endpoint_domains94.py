#!/usr/bin/env python3
"""Necessary pair-sum domains from punctures and binary-zero masks only."""
from collections import Counter
from functools import reduce
from pathlib import Path
import sys

V = [tuple(x // 5**k % 5 for k in range(4)) for x in range(625)]
ad = [[sum((a+b)%5*5**k for k,(a,b) in enumerate(zip(x,y))) for y in V] for x in V]
neg = [sum(-a%5*5**k for k,a in enumerate(x)) for x in V]
ms = [m for m in range(1,4095) if reduce(int.__xor__, (4+j for j in range(12) if m>>j&1),0)==0]
assert len(ms)==254
h=Counter();total=0
for i,line in enumerate(Path(sys.argv[1]).read_text().splitlines()):
    a=list(map(int,line.split()));y=a[:12];p=12;types={}
    for g in range(12):
        n=a[p];ep=a[p+1:p+1+n];p+=n+1
        assert y[g] in ep
        for u in ep:
            for w in ep:
                x=ad[u][w];types[x]=types.get(x,0)|(1<<g)
    assert p==len(a)
    S=reduce(lambda u,w:ad[u][neg[w]],y,0)
    F={reduce(lambda u,j:ad[u][neg[y[j]]],(j for j in range(12) if m>>j&1),0) for m in ms}
    assert S and 0 not in F and S not in F
    D=sorted(u for u in types if u not in {0,S} and u not in F and ad[S][neg[u]] not in F)
    h[len(D)]+=1;total+=len(D)
    print(*[i,S,len(F),*sorted(F),len(D),*(x for u in D for x in (u,types[u]))])
print(h,total,file=sys.stderr)
assert total==14349 and h=={21:527,18:174,15:4,22:3,12:2}
