#!/usr/bin/env python3
"""Finite cross-check of the arbitrary-thin extremal word lemma (r <= 4).
An edge from mask a labelled x reaches b iff a xor x <= b <= a or x,
where <= means inclusion. No numerical prime restriction beyond oddness.
"""
from collections import Counter, deque
from argparse import ArgumentParser

def neighbors(a,x):
    lo=a^x
    both=a&x
    sub=both
    while True:
        yield lo|sub
        if not sub: break
        sub=(sub-1)&both

def check(r):
    n=1<<r; full=n-1
    rel=[[tuple(neighbors(a,x)) for x in range(n)] for a in range(n)]
    diam=Counter(); extremal=0; incidences=0
    for code in range(1,1<<full):
        S=[x for x in range(1,n) if code>>(x-1)&1]
        union=0
        for x in S: union|=x
        if union!=full: continue
        D=[-1]*n; D[0]=0; q=deque([0])
        while q:
            a=q.popleft()
            for x in S:
                for b in rel[a][x]:
                    if D[b]<0:
                        D[b]=D[a]+1; q.append(b)
        assert min(D)>=0 and max(D)<=r, (r,S,D)
        diam[max(D)]+=1
        for b in range(1,n):
            if D[b]!=r: continue
            extremal+=1
            for x in S:
                # Since sums are reversible and abelian, there is a shortest
                # word containing x iff some last-step neighbor has d=r-1.
                assert any(D[a]==r-1 for a in rel[b][x]),(r,S,b,x)
                incidences+=1
    print(f'r={r} generating={sum(diam.values())} diameters={dict(sorted(diam.items()))} extremal_targets={extremal} required_incidences={incidences} violations=0',flush=True)

if __name__=='__main__':
    ap=ArgumentParser(description=__doc__);ap.add_argument('--thin',type=int,default=4)
    a=ap.parse_args()
    if not 1<=a.thin<=4: ap.error('finite replay supports 1..4 thin coordinates')
    for r in range(1,a.thin+1):check(r)
