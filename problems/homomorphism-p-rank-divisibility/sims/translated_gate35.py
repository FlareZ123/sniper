#!/usr/bin/env python3
"""Exact finite diagnostics for translated-cross saturation (not group enumeration).

Enumerates every scalar-invariant two-axis cone at p=2,3,5,7 and tests the
translated cross. Tests the rank decomposition against direct reduced-row
enumeration with arbitrary older mixed-fiber masks and arbitrary old linear
pairs. Tests additive Newton profile counts by exhaustive small polynomial
function enumeration. All tests are deterministic; no external dependencies.
"""
from itertools import product
from functools import lru_cache
from math import gcd, prod
import random


def cone(p, mask, u, v):
    return u == 0 or v == 0 or bool(mask & (1 << ((v * pow(u, -1, p)) % p - 1)))


def cross(p, mask, u, v, r):
    return all(cone(p, mask, (u+a*r)%p, v) and cone(p, mask, u, (v+a*r)%p) for a in range(p))


def cone_tests():
    n = 0
    for p in (2, 3, 5, 7):
        full = (1 << (p-1)) - 1
        for mask, u, v, r in product(range(full+1), range(p), range(p), range(1,p)):
            assert cross(p, mask, u, v, r) == (mask == full or u == v == 0)
            n += 1
    return n


def rank2(p, x, y):
    return any((a*d-b*c)%p for a,b in zip(x,y) for c,d in zip(x,y))


def rank_kind(p, rows):
    nonzero = [x for x in rows if any(x)]
    if not nonzero:
        return 0
    return 2 if any(rank2(p, nonzero[0],x) for x in nonzero[1:]) else 1


def vecadd(p, x, y, a):
    return tuple((u+a*v)%p for u,v in zip(x,y))


def linform(p, d, coeffs, rows):
    return tuple(sum(a*x[i] for a,x in zip(coeffs,rows))%p for i in range(d))


def old_gate(p, mask, independent, x, y):
    if not any(x) or not any(y):
        return True
    if rank2(p,x,y):
        return independent
    i = next(i for i,a in enumerate(x) if a)
    return cone(p,mask,x[i],y[i])


def scalar_rank(p, forms):
    a = [list(row) for row in forms]
    r = 0
    if not a:
        return 0
    for j in range(len(a[0])):
        z = next((i for i in range(r,len(a)) if a[i][j]%p), None)
        if z is None:
            continue
        a[r],a[z] = a[z],a[r]
        v = pow(a[r][j]%p,-1,p)
        a[r] = [v*x%p for x in a[r]]
        for i in range(r+1,len(a)):
            c = a[i][j]%p
            a[i] = [(x-c*y)%p for x,y in zip(a[i],a[r])]
        r += 1
        if r == len(a):
            break
    return r


def test_graph(p, d, h, C0, gates, blocks, padding, exclusive):
    """All lower rows in F_p^d, all top rows in its last h-dimensional subspace.
    Old gate = (two coefficient forms, slope mask, independent weight).
    Exact formula without modular padding, so unrestricted factor retained.
    """
    low = tuple(product(range(p),repeat=d))
    top = tuple((0,)*(d-h)+a for a in product(range(p),repeat=h))
    X, Z = len(top), len(low)
    zero = (0,)*d
    full = (1<<(p-1))-1
    old_assign = []
    for old in product(low,repeat=C0):
        xy = [(linform(p,d,a,old),linform(p,d,b,old),mask,ind) for a,b,mask,ind in gates]
        if all(old_gate(p,mask,ind,x,y) for x,y,mask,ind in xy):
            old_assign.append((old,xy))
    P0 = len(old_assign)
    C = sum(a for k,a in blocks)+padding
    L = sum(k for k,a in blocks)
    Tblock = [i for i,(k,a) in enumerate(blocks) for _ in range(k)]
    Lblock = [i for i,(k,a) in enumerate(blocks) for _ in range(a)] + [-1]*padding
    equations = [f for a,b,mask,ind in gates if mask!=full for f in (a,b)]
    K = p**(C0-scalar_rank(p,equations))
    Kdirect = 0
    for c in product(range(p),repeat=C0):
        if all(cross(p,mask,sum(x*y for x,y in zip(a,c))%p,sum(x*y for x,y in zip(b,c))%p,1) for a,b,mask,ind in gates):
            Kdirect += 1
    assert K == Kdirect
    direct = [0,0,0]
    for tv in product(top,repeat=L):
        rk = rank_kind(p,tv)
        if any((any(x) and any(y) if exclusive else rank2(p,x,y))
               for i,x in enumerate(tv) for j,y in enumerate(tv[:i]) if Tblock[i]!=Tblock[j]):
            continue
        n_old = 0
        for old,xy in old_assign:
            if any(rank2(p,x,y) for x in tv for y in old):
                continue
            if not all(old_gate(p,mask,ind,vecadd(p,x,r,a),y) and old_gate(p,mask,ind,x,vecadd(p,y,r,a))
                       for x,y,mask,ind in xy for r in tv for a in range(p)):
                continue
            n_old += 1
        n_low = prod(sum(all(Tblock[i]==block or not rank2(p,r,x) for i,r in enumerate(tv)) for x in low) for block in Lblock)
        direct[rk] += n_old*n_low
    S = lambda k:(p**k-1)//(p-1)
    W = lambda k:X**k-1-S(k)*(X-1)
    rank0 = P0*Z**C
    rank2count = sum(W(k)*Z**a for k,a in blocks)
    if exclusive:
        rank1 = (X-1)*K*sum(S(k)*p**(C-a)*Z**a for k,a in blocks)
    else:
        rank1 = (X-1)*K*(S(L)*p**C+sum(S(k)*p**(C-a)*(Z**a-p**a) for k,a in blocks))
    assert direct == [rank0,rank1,rank2count], (p,d,h,C0,gates,blocks,padding,exclusive,direct,[rank0,rank1,rank2count])
    return direct


def graph_tests():
    rng=random.Random(3505031)
    n=0
    for p in (2,3,5):
        for rep in range(24):
            d = 2 if p<5 else 1
            h = rng.randrange(d+1)
            C0 = rng.randrange(3)
            gates = []
            for i in range(rng.randrange(4)):
                a,b = (tuple(rng.randrange(p) for _ in range(C0)) for _ in range(2))
                gates.append((a,b,rng.randrange(1<<(p-1)),bool(rng.randrange(2))))
            blocks = [(rng.randrange(1,3),rng.randrange(2)) for _ in range(rng.randrange(1,3))]
            # Keep literal top enumeration small while checking rank >=2 cases.
            if sum(k for k,a in blocks)>3 and p>2:
                blocks[-1]=(1,blocks[-1][1])
            for exclusive in (False,True):
                test_graph(p,d,h,C0,gates,blocks,rng.randrange(2),exclusive)
                n += 1
    # Deliberate rank >=2 with a proper old cone, a full cone, and old linear forms.
    for p in (2,3):
        for exclusive in (False,True):
            test_graph(p,2,2,2,[((1,1),(0,1),0,True),((1,0),(1,1),(1<<(p-1))-1,False)],[(2,1),(1,1)],1,exclusive)
            n += 1
    return n


def newton(p,j,x,M):
    return prod((x-p**v)%M for v in range(j))%M


def D(p,j):
    return prod(p**j-p**v for v in range(j))


def newton_tests():
    """Exhaustive additive coefficient normal forms in small rings; no group enumeration."""
    cases = 0
    for p,M,t in [(2,3,2),(2,5,1),(3,4,2),(3,5,1),(3,8,2),(5,6,2),(5,8,2),(7,9,1)]:
        if gcd(p,M)!=1:
            continue
        B=[1]
        x=p%M
        while x!=1:
            B.append(x);x=x*p%M
        m=len(B)
        qs=[q for q in product(range(m),repeat=t) if any(q)]
        orders={q:M//gcd(M,prod(D(p,j) for j in q)) for q in qs}
        active=[q for q in qs if orders[q]>1]
        pts=list(product(B,repeat=t))
        basis={q:tuple(prod(newton(p,j,x,M) for j,x in zip(q,pt))%M for pt in pts) for q in active}
        if prod(orders[q] for q in active)>100000:
            continue
        profiles=set()
        for cs in product(*(range(orders[q]) for q in active)):
            f=tuple((1+sum(c*basis[q][i] for c,q in zip(cs,active)))%M for i in range(len(pts)))
            assert f not in profiles
            profiles.add(f)
        assert len(profiles)==prod(orders[q] for q in active)
        # Every eligible Newton coordinate differs on its diagonal and vanishes on smaller ranks.
        for q in active:
            assert prod(newton(p,j,p**j,M) for j in q)%M
            for n in product(range(sum(q)),repeat=t):
                if sum(n)<sum(q):
                    assert prod(newton(p,j,p**a,M) for j,a in zip(q,n))%M==0
        cases+=1
    return cases


if __name__=='__main__':
    print('translated-cone comparisons:',cone_tests())
    print('literal relative graph counts:',graph_tests())
    print('exhaustive Newton normal forms:',newton_tests())
    print('PASS')
