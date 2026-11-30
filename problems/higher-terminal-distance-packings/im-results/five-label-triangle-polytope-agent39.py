"""Exact exhaustive vertex-integrality certificate for five-label triangle polytope.

No non-standard dependencies. See prescribed-multiplicity-bounds-agent39.md.
"""
from fractions import Fraction as F
from itertools import combinations, product

EDGES=list(combinations(range(5),2)); IDX={e:i for i,e in enumerate(EDGES)}
TRIPLES=[tuple(IDX[e] for e in combinations(t,2)) for t in combinations(range(5),3)]


def solve(rows):
    n=len(rows); a=[[F(x) for x in row] for row in rows]
    for i in range(n):
        pivot=next((j for j in range(i,n) if a[j][i]),None)
        if pivot is None:return None
        a[i],a[pivot]=a[pivot],a[i]
        v=a[i][i];a[i]=[x/v for x in a[i]]
        for j in range(n):
            if j==i or not a[j][i]:continue
            v=a[j][i];a[j]=[x-v*y for x,y in zip(a[j],a[i])]
    return [row[-1] for row in a]


def check():
    patterns=bases=fullrank=0
    for state in product(range(3),repeat=10):
        # 0/1 fixed at a bound; 2 strictly fractional.
        free=[i for i in range(10) if state[i]==2]; k=len(free); ones=state.count(1)
        if not k or ones>=6:continue
        if any(sum(state[i]==1 for i in t)==3 or
               (sum(state[i]==1 for i in t)==2 and any(state[i]==2 for i in t)) for t in TRIPLES):continue
        rows=[]
        for t in TRIPLES:
            nf=sum(state[i]==2 for i in t);no=sum(state[i]==1 for i in t)
            if nf==3 or (nf==2 and no==1):
                rows.append([int(i in t) for i in free]+[2-no])
        if ones<6<ones+k:rows.append([1]*k+[6-ones])
        if len(rows)<k:continue
        patterns+=1
        for selected in combinations(rows,k):
            bases+=1; q=solve(selected)
            if q is None:continue
            fullrank+=1
            if not all(0<x<1 for x in q):continue
            vals=list(state)
            for i,v in zip(free,q):vals[i]=v
            if sum(vals)>6 or any(sum(vals[i] for i in t)>2 for t in TRIPLES):continue
            raise AssertionError(('fractional vertex',state,vals))
    assert (patterns,bases,fullrank)==(1636,7406,3011)
    print('PASS',patterns,bases,fullrank)

if __name__=='__main__':check()
