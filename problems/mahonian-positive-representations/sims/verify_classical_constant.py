#!/usr/bin/env python3
"""Exact constant-direction minimum length certificates (standard library)."""
import itertools as it
from collections import Counter
from pathlib import Path
import sys

# p lists selected-position indices in increasing VALUE order.
# Mask bit 0 = left anchor, k = right anchor, 1..k-1 = internal adjacency.
P = [(k,p,mask) for k in (2,3) for p in it.permutations(range(k))
     for mask in range(1<<(k+1)) if k!=3 or mask!=0]
W = [w for n in range(2,7) for w in it.permutations(range(n))]
assert len(P)==106 and len(W)==872

def pattern_row(w):
    n=len(w); counts=Counter()
    for k in (2,3):
        for J in it.combinations(range(n),k):
            p=tuple(sorted(range(k),key=lambda j:w[J[j]]))
            avail=int(J[0]==0)+(int(J[-1]==n-1)<<k)
            for i in range(1,k):
                avail|=int(J[i]==J[i-1]+1)<<i
            m=avail
            while True:
                counts[(k,p,m)]+=1
                if m==0:break
                m=(m-1)&avail
    return tuple(counts[p] for p in P)

A=[pattern_row(w) for w in W]

def target(w,sh):
    c,dp,dm=sh; a,b=w[0],w[-1]; e=int(a>b)
    d=(dp,dm)[e]; C=c^e; lo,hi=sorted((a,b)); mid=w[1:-1]
    return C+sum(d[int(x>lo)+int(x>hi)] for x in mid)+sum(
        x>y for i,x in enumerate(mid) for y in mid[i+1:])

shifts=[]
for c in (0,1):
    for a,b in [((0,1,2),(0,1,2)),((0,1,1),(1,1,2))]:
        for u,v in it.product(sorted(set(it.permutations(a))),sorted(set(it.permutations(b)))):
            shifts.append((c,u,v) if c==0 else (c,v,u))
assert len(shifts)==len(set(shifts))==90
lines=Path(sys.argv[1] if len(sys.argv)>1 else
           Path(__file__).with_name('classical_constant_cert.txt')).read_text().splitlines()
ids=list(map(int,lines[0].split(',')))
assert len(ids)==len(shifts) and set(ids)==set(range(len(lines)-1))
good=bad=0; ordinary=(0,(1,0,1),(1,2,1))
for sh,i in zip(shifts,ids):
    sign,record=lines[i+1].split(' ')
    terms=[tuple(map(int,p.split(':'))) for p in record.split(',')]
    cert=dict(terms); assert len(cert)==len(terms)
    y=[target(w,sh) for w in W]
    if sign=='+':
        p=cert
        assert all(0<=i<len(P) and v>0 for i,v in p.items())
        assert all(sum(a[i]*v for i,v in p.items())==t for a,t in zip(A,y))
        good+=1
    else:
        assert sign=='-' and sh!=ordinary
        lam=cert
        assert all(0<=i<len(W) and isinstance(v,int) for i,v in lam.items())
        assert sum(y[i]*v for i,v in lam.items())<0
        for j in range(len(P)):
            if any(t==0 and a[j]>0 for a,t in zip(A,y)):continue
            assert sum(A[i][j]*v for i,v in lam.items())>=0
        bad+=1
assert (good,bad)==(47,43)
print('PASS: 90 shifts; 47 integral positive <=3 certificates; 43 exact exclusions')
print('Length-3 classical input: min 2 = 2, min 3 =',12*25+2*(good-1),
      ', min 4 =',12*65+2*bad)
