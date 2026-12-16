#!/usr/bin/env python3
"""Exact rank-five graded commutator certificates; no search, no dependencies."""
from itertools import product, combinations

PIVOTS = list(combinations(range(5), 2))
DATA = {
  2: (
    [[0,1,1,0,0],[0,0,1,0,1],[0,1,0,0,0],[1,0,1,1,1],
     [1,0,1,0,1],[1,0,0,0,1],[0,0,0,0,1],[1,0,0,1,1],[0,0,1,1,1],[0,1,1,0,1]],
    [[1,0,0,0,1,0,1,1,0,0,0,0,1,1,0,0,1,0,0,0,1,0,0,0,0],
     [1,1,0,0,1,1,1,1,1,1,0,1,0,1,0,0,0,1,0,1,0,1,0,1,1]]),
  3: (
    [[0,2,0,1,0],[0,2,0,0,0],[2,1,0,2,2],[0,0,1,1,0],
     [1,2,2,1,0],[1,2,0,0,0],[2,1,1,0,1],[1,0,1,1,1],[1,2,0,0,1],[0,2,0,0,2]],
    [[2,2,2,0,0,2,2,2,2,1,0,1,1,0,0,2,2,1,2,1,0,1,0,0,2],
     [1,0,1,2,2,1,2,1,1,0,0,0,2,1,0,0,1,2,0,0,1,2,0,1,1]])
}

def check(p):
    B, G = DATA[p]
    def beta(a,b):
        wedge = [a[i]*b[j]-a[j]*b[i] for i,j in PIVOTS]
        return tuple(sum(w*col[k] for w,col in zip(wedge,B))%p for k in range(5))
    def gamma(w,a):
        z = [x*y for x in w for y in a]
        return tuple(sum(x*y for x,y in zip(row,z))%p for row in G)
    units = [tuple(int(i==j) for j in range(5)) for i in range(5)]
    for a,b,c in product(units,repeat=3):
        assert all(sum(x)%p==0 for x in zip(gamma(beta(a,b),c),gamma(beta(b,c),a),gamma(beta(c,a),b)))
    planes = 0
    for i,j in PIVOTS:
        acols = [k for k in range(i+1,5) if k!=j]
        bcols = list(range(j+1,5))
        for ac,bc in product(product(range(p),repeat=len(acols)),product(range(p),repeat=len(bcols))):
            a = list(units[i]); b = list(units[j])
            for k,x in zip(acols,ac): a[k]=x
            for k,x in zip(bcols,bc): b[k]=x
            w=beta(a,b)
            assert any(gamma(w,a)+gamma(w,b)), (p,a,b)
            planes+=1
    assert planes==(p**5-1)*(p**4-1)//((p**2-1)*(p-1))
    # Independently enumerate every ordered independent pair, without RREF.
    vectors=list(product(range(p),repeat=5)); count=0
    for a in vectors[1:]:
        line={tuple(s*x%p for x in a) for s in range(p)}
        for b in vectors:
            if b in line: continue
            w=beta(a,b)
            assert any(gamma(w,a)+gamma(w,b)), (p,a,b)
            count+=1
    assert count==(p**5-1)*(p**5-p)
    print(f'p={p}: 125 basis triples, {planes} RREF planes, {count} ordered independent pairs PASS')

if __name__=='__main__':
    for p in (2,3): check(p)
