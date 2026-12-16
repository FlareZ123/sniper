#!/usr/bin/env python3
"""Independent total-odd-sum replay of the transverse census's centered survivors."""
from collections import Counter
from itertools import product
import sys

H=((0,0,1,1),(0,0,4,4),(0,0,1,4))
PAT=((0,0,0),(1,0,0),(0,1,0),(2,2,0),(0,2,2))
C=Counter()
for path in sys.argv[1:]:
    for line in open(path):
        if not line.startswith('SURV '):
            continue
        _,p,c,b,*rows=line.split()
        p=int(p)
        X=[tuple(map(int,row.strip(',').split(','))) for row in rows]
        h=[H[i] for i in PAT[p]]
        C['centered']+=1
        # All actual rows are double, with repeated labels aligned in each pair.
        assert all(r[0]==r[1] and r[2]==r[3] for r in X)
        assert all(r[2]==r[3] for r in h)
        U=[tuple((r[0]//5**k)%5 for k in range(3)) for r in X]
        V=[tuple((r[2]//5**k)%5 for k in range(3)) for r in X]
        for t in range(6):
            for m in product(range(2),repeat=5):
                mt=6-sum(m)
                if mt not in (1,2):
                    continue
                out=list(m);out.insert(t,mt)
                # Global sign reversal is allowed: lambda=2*h_at_mark.
                if (sum((2*out[i]+1)*h[i//2][2+i%2] for i in range(6))
                    +2*h[t//2][2+t%2])%5:
                    continue
                C['outside-profiles']+=1
                target=[sum(2*(out[2*r]+out[2*r+1]+1)*V[r][k]
                            for r in range(3)) for k in range(3)]
                # The six off-support pair multiplicities have total seven.
                # Their row aggregates M have sum 7 mod 5. Relax integrality
                # and nonnegativity: all 25 possibilities mod 5 suffice.
                for a,b in product(range(5),repeat=2):
                    M=(a,b,(7-a-b)%5)
                    C['projected-total-tests']+=1
                    if all((target[k]+sum(2*(M[r]+1)*U[r][k] for r in range(3)))%5==0
                           for k in range(3)):
                        C['PASS']+=1
                        print('PASS',X,t,out,M)
print(dict(C))
assert C['centered']==156 and C['outside-profiles']==3936
assert C['projected-total-tests']==98400 and C['PASS']==0
