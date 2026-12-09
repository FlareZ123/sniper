"""Exact checks for the reciprocal-boundary construction, not a proof.
Run: python grid-boundary-agent28.py
"""
from fractions import Fraction as F
from itertools import product, permutations
from math import factorial

def formula(m):
    q = m+1
    lam = F(3,5) if m == 2 else F(1,2)
    p = F(m,q)**m
    z = [1] + [0]*m
    for d in range(1,m+1):
        z = [sum(z[(i-j)%q] for j in range(1,q)) for i in range(q)]
        same = F(z[0],m**d)
        assert same == F(1,q)*(1+F((-1)**d,m**(d-1)))
        diff = lam*(1-F(m-1,m)**d)+(1-lam)*(1-same)/m
        assert (diff == F(1,m)) if d == 1 else (diff > F(1,m))
        assert diff < 1
    ground_per_h = m*(lam/p+(1-lam)*F(q,m))
    assert ground_per_h < 2*m+1
    return ground_per_h

def enumerate_pairs(m):
    q=m+1
    xs=list(product(range(q),repeat=m))
    a=(0,)*m
    bs=[(1,)*d+(0,)*(m-d) for d in range(1,m+1)]
    pa=0; pb=[0]*m
    for u in xs:
        ma=all(i!=j for i,j in zip(a,u))
        pa+=ma
        for d,b in enumerate(bs):
            pb[d]+=ma and all(i!=j for i,j in zip(b,u))
    assert pa == m**m
    assert all(F(pb[d-1],pa)==F(m-1,m)**d for d in range(1,m+1))
    da=0; db=[0]*m
    for ps in product(list(permutations(range(q))),repeat=m):
        sa=sum(p[0] for p in ps)%q
        sb=[sum(p[b[i]] for i,p in enumerate(ps))%q for b in bs]
        for v in range(q):
            da += (sa!=v)
            for i,s in enumerate(sb):
                db[i]+=(sa!=v and s!=v)
    assert da==m*factorial(q)**m
    for d in range(1,m+1):
        same=F(1,q)*(1+F((-1)**d,m**(d-1)))
        assert F(db[d-1],da)==(m-1+same)/m
    print('full mask census:',m,'product masks',q**m,'dense masks',q*factorial(q)**m,'joint counts',pb,db)

if __name__=='__main__':
    for m in range(2,51): formula(m)
    for m in (2,3): enumerate_pairs(m)
    print('PASS: exact recurrence/probabilities m=2..50 and explicit mask counts m=2,3')
