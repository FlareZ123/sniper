#!/usr/bin/env python3
"""Exact finite regressions for the critical even-coset reduction.
No numerical optimization or tolerance is used.
"""
from itertools import product, combinations
from fractions import Fraction as F

def signvec(i):
    return tuple((-1 if i & (1 << j) else 1) for j in range(4))

def parity(i):
    return i.bit_count() % 2

def matmul(G, x):
    return tuple(sum(g*y for g,y in zip(row,x)) for row in G)

def extreme(u,v):
    a,b=signvec(u),signvec(v)
    return tuple(tuple(F(a[i]*a[j]+b[i]*b[j],2) for j in range(4)) for i in range(4))

def test_extremes():
    mats=[]
    for u,v in product(range(8),repeat=2):
        if parity(u) == parity(v): continue
        a,b=signvec(u),signvec(v)
        singleton=next(i for i in range(4) if sum((a[j]*b[j]) == (a[i]*b[i]) for j in range(4)) == 1)
        G=extreme(u,v)
        assert G[singleton][singleton] == 1
        assert all(G[singleton][j] == 0 for j in range(4) if j != singleton)
        for i,j in product(range(4),repeat=2):
            if i != singleton and j != singleton:
                assert G[i][j] == a[i]*a[j]
        for w in range(8):
            x=signvec(w)
            q=1+sum(G[i][j]*x[i]*x[j] for i,j in combinations(range(4),2))
            assert q == (4 if w in (u,v) else 0)
        if G not in mats: mats.append(G)
    assert len(mats)==16
    pairs=0
    for A,B in combinations(mats,2):
        # If both kernels contain a vector, they contain a nonzero vector
        # on exactly two coordinates with equal magnitude. Since two
        # distinct extreme kernels are planes, their intersection is at
        # most one-dimensional. This independently checks the finite
        # support conclusion of the real-linear-algebra proof.
        witnesses=set()
        for i,j in combinations(range(4),2):
            for s in (-1,1):
                x=tuple(1 if k==i else s if k==j else 0 for k in range(4))
                if not any(matmul(A,x)) and not any(matmul(B,x)):
                    witnesses.add(x)
        assert len(witnesses) <= 1
        # Compute rank exactly by rational elimination.
        rows=[list(r) for r in A+B]
        rank=0
        for c in range(4):
            i=next((i for i in range(rank,len(rows)) if rows[i][c]),None)
            if i is None: continue
            rows[rank],rows[i]=rows[i],rows[rank]
            s=rows[rank][c]
            rows[rank]=[x/s for x in rows[rank]]
            for j in range(rank+1,len(rows)):
                s=rows[j][c]
                rows[j]=[x-s*y for x,y in zip(rows[j],rows[rank])]
            rank+=1
        assert rank in (3,4)
        assert len(witnesses)==4-rank
        pairs+=1
    print(f"PASS: {len(mats)} extreme Gram matrices; {pairs} distinct pairs of kernels")

def test_cosets():
    cases=0
    for r in range(1,4):
        for mask in range(1<<(1<<r)):
            A=[x for x in range(1<<r) if mask>>x&1]
            span={0}
            for a in A:
                span |= {a^b for b in span}
            if len(span) != 1<<r: continue
            ev={0}
            for a,b in product(A,repeat=2):
                ev |= {a^b^x for x in ev}
            for x in ev:
                if x == 0 or x in A or any(a^b == x for a,b in combinations(A,2)):
                    pass
                else:
                    # Only possible residual case of rank 3: zero class
                    # plus three independent nonzero classes.
                    assert r==3 and len(A)==4 and 0 in A
                    a,b,c=filter(None,A)
                    assert x==a^b^c
                cases+=1
    print(f"PASS: {cases} generating-mask/even-coset cases")

def test_fcc():
    roots=[]
    for i,j in combinations(range(3),2):
        for s in (-1,1):
            roots.append(tuple(1 if k==i else s if k==j else 0 for k in range(3)))
    vals=[]
    for signs in product((-1,1), repeat=6):
        w=[sum(e*u[k] for e,u in zip(signs,roots)) for k in range(3)]
        vals.append(F(sum(x*x for x in w),2))
    # Divide by sqrt(2) to make all six roots unit.
    assert min(vals)==2
    print(f"PASS: six distinct FCC directions have minimum squared norm {min(vals)}")

if __name__=="__main__":
    test_extremes()
    test_cosets()
    test_fcc()
