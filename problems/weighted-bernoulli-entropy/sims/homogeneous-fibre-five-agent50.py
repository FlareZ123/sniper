#!/usr/bin/env python3
"""Exact finite checks for the cardinality-homogeneous fibre-size-five theorem."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial

D=10**6
counts=[0,0]
largest=F(0)
where=None
for N in range(2,25):
    for k in range(N//2+1,N):
        if (2*k-N)**2>=N:
            upper=F((2*k-N)*comb(N,k),2**(N+1))
            counts[0]+=1
        else:
            a,b=0,D//2
            def increasing(j):
                return (k*D-N*j)**2>=N*j*(D-j)
            assert increasing(a) and not increasing(b)
            while b-a>1:
                j=(a+b)//2
                if increasing(j): a=j
                else: b=j
            assert increasing(a) and not increasing(b) and b==a+1
            upper=F((k*D-N*a)*comb(N,k)*b**k*(D-a)**(N-k),D**(N+1))
            counts[1]+=1
        assert upper<=F(1,4),(N,k,upper)
        if upper>largest:
            largest,where=upper,(N,k)
assert counts==[100,32] and largest==F(1,4) and where==(4,3)
assert 2*F(157,50)*F(2718,1000)*(1-F(61,250)**2)>16
assert sum(F(161,100)**i/factorial(i) for i in range(11))>5
assert sum(F(1,factorial(i)) for i in range(8))>F(2718,1000)>F(125,46)
assert (F(46,125)+F(1,4))*F(161,100)==F(49749,50000)
print("right-deviation cases:",counts,"largest:",largest,"at",where)

weights=(105,107,109,110,111,112,117,118)
n=len(weights)
assert sum(w-100 for w in weights)<100
fibres=defaultdict(list)
for mask in range(1<<n):
    fibres[sum(w for j,w in enumerate(weights) if mask>>j&1)].append(mask)
assert all(len({m.bit_count() for m in v})==1 for v in fibres.values())
relations=set()
for v in fibres.values():
    for x,y in combinations(v,2):
        relations.add(tuple(sorted((x&~y,y&~x))))
rows={}
for a,b in relations:
    v=[F((a>>j&1)-(b>>j&1)) for j in range(n)]
    for i,r in sorted(rows.items()):
        if v[i]: v=[x-v[i]*y for x,y in zip(v,r)]
    i=next((i for i,x in enumerate(v) if x),None)
    if i is not None: rows[i]=[x/v[i] for x in v]
result=(max(map(len,fibres.values())),len(rows),len(relations),
        sum(F(1,2**((a|b).bit_count()-1)) for a,b in relations))
assert result==(5,6,19,F(23,16))
print("example max fibre, rank, directions, sparse sum:",result)
