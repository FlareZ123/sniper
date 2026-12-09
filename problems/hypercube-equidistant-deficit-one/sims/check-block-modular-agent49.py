#!/usr/bin/env python3
"""Exact diagnostics for block-character odd-prime Fourier mixing."""
from collections import Counter
from fractions import Fraction
from itertools import product
from random import Random
rng=Random(491659)
def signs(z,rows):
    return tuple(1-2*((z&r).bit_count()&1) for r in rows)
def phase_exponents(d,rows,p,lam,t):
    return tuple((p*((z&lam).bit_count()&1)+2*sum(a*b for a,b in zip(t,signs(z,rows))))%(2*p) for z in range(1<<d))
def finite_law(d,rows,p,ys,zs=None):
    h=len(rows);width=h if zs is None else 2*h
    states={(0,(0,)*width):1}
    X=[signs(a,rows) for a in range(1<<d)]
    for i,y in enumerate(ys[:-1]):
        new=Counter()
        for (u,S),c in states.items():
            for a,v in enumerate(X):
                delta=tuple(y*e for e in v)
                if zs is not None:delta+=tuple(zs[i]*e for e in v)
                new[u^a,tuple((s+w)%p for s,w in zip(S,delta))]+=c
        states=new
    total=(1<<d)**(len(ys)-1);assert sum(states.values())==total
    final=Counter()
    for (u,S),c in states.items():
        delta=tuple(ys[-1]*e for e in X[u])
        if zs is not None:delta+=tuple(zs[-1]*e for e in X[u])
        final[tuple((s+w)%p for s,w in zip(S,delta))]+=c
    assert sum(final.values())==total
    return total,final,states
def brute_law(d,rows,p,ys,zs=None):
    h=len(rows);counts=Counter()
    for aa in product(range(1<<d),repeat=len(ys)-1):
        last=0
        for a in aa:last^=a
        words=[signs(a,rows) for a in aa+(last,)]
        t=tuple(sum(y*w[j] for y,w in zip(ys,words))%p for j in range(h))
        if zs is not None:t+=tuple(sum(y*w[j] for y,w in zip(zs,words))%p for j in range(h))
        counts[t]+=1
    return counts
phase_cases=0
for d in range(1,5):
    for p in (3,5,7,11):
        allrows=list(range(1,1<<d))
        rowsets=[tuple(allrows[:min(3,len(allrows))]),tuple(allrows)]
        rowsets += [tuple(sorted(rng.sample(allrows,rng.randint(1,len(allrows))))) for _ in range(4)]
        for rows in rowsets:
            hs=len(rows)
            if p**hs<=150:coeffs=list(product(range(p),repeat=hs))
            else:coeffs=[(0,)*hs]+[tuple(rng.randrange(p) for _ in rows) for _ in range(50)]
            for t in coeffs:
                f=[sum(a*b for a,b in zip(t,signs(z,rows)))%p for z in range(1<<d)]
                for r,a in zip(rows,t):
                    assert sum(f[z]*signs(z,(r,))[0] for z in range(1<<d))%p==((1<<d)*a)%p
                for lam in range(1<<d):
                    exps=phase_exponents(d,rows,p,lam,t)
                    if lam or any(t):assert len(set(exps))>=2
                    else:assert set(exps)=={0}
                    phase_cases+=1
finite_cases=direct_cases=rational_checks=0
for d,rows in [(1,(1,)),(2,(1,2)),(2,(1,2,3))]:
    for p in (3,5):
        for n in (4,5,8,12):
            if len(rows)==3 and p==5 and n>5:continue
            for joint in (False,True):
                if joint and len(rows)==3 and p==5:continue
                for _ in range(2):
                    ys=tuple(rng.choice((-1,1)) for _ in range(n))
                    zs=tuple(rng.choice((-1,1)) for _ in range(n)) if joint else None
                    total,final,states=finite_law(d,rows,p,ys,zs);h=len(rows)*(2 if joint else 1)
                    if n<=5:
                        assert final==brute_law(d,rows,p,ys,zs);direct_cases+=1
                    s=n-1 if not joint else min(sum(y==z for y,z in zip(ys[:-1],zs[:-1])),sum(y!=z for y,z in zip(ys[:-1],zs[:-1])))
                    gap=Fraction(2,(1<<(2*d))*p*p);abs_bound=(1-gap)**s
                    group_size=(1<<d)*p**h
                    for a in range(1<<d):
                        for b in product(range(p),repeat=h):
                            assert abs(Fraction(states.get((a,b),0),total)-Fraction(1,group_size))<=abs_bound
                            rational_checks+=1
                    eps=group_size*abs_bound
                    good=sum(c for t,c in final.items() if all(t));q=Fraction((p-1)**h,p**h)
                    assert abs(Fraction(good,total)-q)<=eps*q
                    finite_cases+=1
blocker_cases=0
for h in range(4,13,2):
    patterns=[a for a in range(1<<h) if a.bit_count()%2==0]
    u=0;M=[0]*h
    for a in patterns:
        u^=a
        for i in range(h):
            if a>>i&1:M[i]^=a
    assert u==0 and not any(M)
    for x in range(1<<h):
        dset={(x^a).bit_count() for a in patterns};par=x.bit_count()%2
        assert dset==set(range(par,h+1,2))
        for q in range(2,h//2+1):
            assert {(d-par)//2%q for d in dset}==set(range(q));blocker_cases+=1
quad_cases=0;flat=[8+v for v in range(8)]
u=0;M=[0]*4
for a in flat:
    u^=a
    for i in range(4):
        if a>>i&1:M[i]^=a
assert u==0 and not any(M)
for quadratic in range(8):
    pairs=((0,1),(0,2),(1,2))
    def Q(v):return sum((quadratic>>k&1)*(v>>i&1)*(v>>j&1) for k,(i,j) in enumerate(pairs))%2
    errs=[sum(Q(v)!=(((v&a).bit_count()&1)^c) for v in range(8)) for a in range(8) for c in range(2)]
    assert min(errs)==(0 if quadratic==0 else 2);quad_cases+=1
assert (phase_cases,finite_cases,direct_cases,rational_checks,blocker_cases,quad_cases)==(36032,84,44,50544,25488,8)
print('mixed character and Walsh cases:',phase_cases)
print('exact finite tagged laws:',finite_cases,'direct brute comparisons:',direct_cases,'rational point bounds:',rational_checks)
print('blocker residue cases:',blocker_cases,'affine-three-flat quadratics:',quad_cases)
print('PASS')
