#!/usr/bin/env python3
"""Literal full-history diagnostics of two false encodings, independent of the analytic proof."""
from collections import Counter, defaultdict
from math import factorial

def choices(c):
    n=len(c); q=[]; s=0
    for v in c+(0,)*(2*n):
        s=max(0,s+v-1); q.append(s)
    hi=max((i for i,v in enumerate(c) if v==1),default=-1)
    for j in range(max(0,hi),n):
        if not c[j]: continue
        b=j
        while q[b]: b+=1
        cc=list(c); cc[j]-=1
        yield j,b-j,tuple(cc)

def paths(c,w,ignore_zeros=False,k=0,hist=()):
    if not any(c):
        if k==len(w): yield hist
        return
    for j,d,cc in choices(c):
        if ignore_zeros and d==0:
            yield from paths(cc,w,ignore_zeros,k,hist+((j,d),))
        elif k<len(w) and d==w[k]:
            yield from paths(cc,w,ignore_zeros,k+1,hist+((j,d),))

def mask(H,n):
    L=[(j,d) for j,d in H if d>=2]
    return next((k for k,(j,d) in enumerate(L) if j+d<n),-1)

C=(2,1,2,0,2,0,0,2,2,2)
POS=(5,4,3,1,1,1,1,1)
posseq=defaultdict(set); words=Counter()
for H in paths(C,POS,True):
    words[tuple(d for j,d in H)]+=1
    posseq[mask(H,len(C))].add(tuple(j for j,d in H if d))
print('positive sequences by mask:',{k:len(v) for k,v in sorted(posseq.items())})
print('all full histories:',sum(words.values()),'largest full fiber:',max(words.values()),'h!:',factorial(5))
assert {k:len(v) for k,v in posseq.items()}=={0:120,1:20}
assert sum(words.values())==985 and max(words.values())==120

C=(2,0,2,2,0,0,2,2)
W=(3,0,1,2,1,0,1,1,0,0)
U=defaultdict(set); Z=defaultdict(set); sample=defaultdict(dict)
for H in paths(C,W):
    m=mask(H,len(C))
    u=tuple('X' if j in (2,6) else j for j,d in H if d==1)
    z=tuple('Y' if j in (3,7) else j for j,d in H if d==0)
    U[m].add(u); Z[m].add(z); sample[m][u]=H
assert (0,7,3,'X') in U[0]&U[1]
assert not (Z[0]&Z[1])
print('normalized unit collision:',sample[0][(0,7,3,'X')],sample[1][(0,7,3,'X')])
print('normalized zero skeletons disjoint:',{m:len(s) for m,s in Z.items()})
