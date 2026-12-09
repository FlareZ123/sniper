#!/usr/bin/env python3
"""Independent exact two-mixed reduction-number test. No CAS/library dependency."""
from collections import defaultdict
from itertools import combinations
from math import gcd, lcm
from random import Random


def order(d, w):
    return d // gcd(d, *w)


def formula(d, u, v):
    Lu, Lv = order(d,u), order(d,v)
    U = {tuple((s*x) % d for x in u): s for s in range(Lu)}
    V = {tuple((t*x) % d for x in v): t for t in range(Lv)}
    g = len(U.keys() & V.keys())
    P, Q = Lu//g, Lv//g
    # P*u = lambda*Q*v in the common cyclic subgroup.
    lam = V[tuple(P*x % d for x in u)]//Q if g > 1 else 0
    assert g == 1 or gcd(lam,g)==1
    assert all(U[z]%P==0 and V[z]%Q==0 for z in U.keys() & V.keys())
    alpha = next(i for i in range(1,g+1)
                 if all(P*i*x>=Q*((lam*i)%g)*y for x,y in zip(u,v)))
    beta = next(j for j in range(1,g+1)
                if all(Q*j*y>=P*((pow(lam,-1,g)*j)%g if g>1 else 0)*x for x,y in zip(u,v)))
    A,B = P*alpha,Q*beta
    best = -1
    limit = g
    H = set()
    for i in range(alpha):
        if i:
            limit = min(limit,(-lam*i)%g)
        top = min(beta,limit)-1
        best = max(best,P*i+Q*top)
        for j in range(top+1):
            H.update((P*i+s,Q*j+t) for s in range(P) for t in range(Q))
    R = P+Q-2+best
    assert R == max(s+t for s,t in H)
    return (R,H,A,B,g,Lu,Lv)


def literal(d,u,v):
    """Test exponent domination by EVERY shorter congruent mixed product.

    Residue-order compression of a putative shorter representation only
    decreases its exponents and length, so the complete original period
    rectangle suffices. No support/intersection/axis formula is used.
    """
    Lu,Lv=order(d,u),order(d,v)
    groups=defaultdict(list)
    for s in range(Lu):
        for t in range(Lv):
            z=tuple(s*x+t*y for x,y in zip(u,v))
            groups[tuple(x%d for x in z)].append((s+t,s,t,z))
    H=set()
    for same in groups.values():
        same.sort()
        for k,s,t,z in same:
            if not any(j<k and all(a<=b for a,b in zip(w,z)) for j,_,_,w in same):
                H.add((s,t))
    return max(s+t for s,t in H),H


def compositions(d,n):
    if n==1:
        yield (d,)
        return
    for a in range(d+1):
        for tail in compositions(d-a,n-1):
            yield (a,)+tail


def check(d,u,v):
    R,H,A,B,g,Lu,Lv=formula(d,u,v)
    r,h=literal(d,u,v)
    assert (R,H)==(r,h),(d,u,v,R,r,H^h)
    assert R <= max(Lu,Lv)+min(Lu,Lv)//g-2
    assert A==1+max(s for s,t in H) and B==1+max(t for s,t in H)
    E=[j for j,(a,b) in enumerate(zip(u,v)) if a and not b]
    F=[j for j,(a,b) in enumerate(zip(u,v)) if b and not a]
    C=[j for j,(a,b) in enumerate(zip(u,v)) if a and b]
    if E and F:
        assert (A,B)==(Lu,Lv)
        assert R==max(Lu,Lv)+min(Lu,Lv)//g-2
        if len(C)<=1: assert g==1
        if len(C)==2:
            au=lcm(*(d//gcd(d,u[j]) for j in E))
            av=lcm(*(d//gcd(d,v[j]) for j in F))
            gu=d//gcd(d,au*u[C[0]])
            gv=d//gcd(d,av*v[C[0]])
            assert (Lu,Lv,g)==(au*gu,av*gv,gcd(gu,gv))
    return len(H),bool(E and F),bool(E and F and len(C)==2),A+B-1<Lu+Lv-1


def main():
    rng=Random(20261208)
    count=states=exclusive=two_shared=improve=0
    for n,dmax in [(2,16),(3,10),(4,7),(5,5)]:
        for d in range(2,dmax+1):
            vv=[w for w in compositions(d,n) if max(w)<d]
            for u,v in combinations(vv,2):
                h,e,t,b=check(d,u,v)
                count+=1;states+=h;exclusive+=e;two_shared+=t;improve+=b
    for _ in range(1000):
        n=rng.randrange(2,9);d=rng.randrange(2,37)
        def randw():
            w=[0]*n
            for i in range(d):w[rng.randrange(n)]+=1
            return tuple(w)
        u,v=randw(),randw()
        if u==v or max(u)==d or max(v)==d: continue
        h,e,t,b=check(d,u,v)
        count+=1;states+=h;exclusive+=e;two_shared+=t;improve+=b
    print(f'PASS {count} ideal pairs, {states} irreducible states; {exclusive} both-exclusive, {two_shared} exactly-two-shared both-exclusive; {improve} strict axis-bound improvements')
    for d,u,v in [(4,(1,3),(2,2)),(10,(4,1,5,0),(4,1,0,5)),(12,(1,5,6,0),(5,1,0,6))]:
        R,H,A,B,g,Lu,Lv=formula(d,u,v)
        print(f'd={d}, u={u}, v={v}: R={R}, axis caps={A},{B}, orders={Lu},{Lv}, g={g}, all-defect threshold {A+B-1}')

if __name__=='__main__':main()
