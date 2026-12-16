"""Finite diagnostics for the near-full four-class construction (not a proof)."""
from itertools import product, combinations
from math import gcd, comb
from random import Random
from collections import Counter


def w(v):
    return sum(max(0, x) for x in v)


def add(v, u, a=1, b=1):
    return tuple(a*x+b*y for x,y in zip(v,u))


def rows(s,t,small,L):
    x3,x4,y1,y2,*Y=small
    d=(s-x3,-(s-x4-sum(L)),x3,-x4,*(-z for z in L))
    e=(y1,-y2,t-y1,-(t-y2-sum(Y)),*(-z for z in Y))
    assert sum(d)==sum(e)==0
    return d,e


def residue_coset(k,s,t,g):
    S=(s+t)//2; l=(s-t)//2; V=S-g
    u=[1,0,S-1,0]+[0]*(k-4)
    v=[0,1,l,V]+[0]*(k-4)
    u[-1]=-sum(u[:-1]); v[-1]=-sum(v[:-1])
    d=add(u,v); e=add(u,v,1,-1)
    small=[d[2],-d[3],e[0],-e[1],*(-x for x in e[4:])]
    L=[-x for x in d[4:]]
    assert sum(small)==2*g and rows(s,t,small,L)==(d,e)
    return small,L


def residue_rand(rng,lo,hi,r):
    a=lo+(r-lo)%4
    assert a<=hi
    return a+4*rng.randrange((hi-a)//4+1)


def gcd_minors(u,v):
    z=0
    for i,j in combinations(range(len(u)),2):
        z=gcd(z,u[i]*v[j]-u[j]*v[i])
    return z


def local_table(p):
    # k=5, n=4. Enumerate exactly all dependent ordered row pairs,
    # with p^5 pairs (u,v) in each affine fiber before rank restriction.
    bad=Counter()
    Z=(0,)*4
    for u in product(range(p),repeat=4):
        vs=product(range(p),repeat=4) if u==Z else (tuple(l*x%p for x in u) for l in range(p))
        for v in vs:
            bad[((u[0]+u[2])%p,(v[0]+v[2])%p,(v[0]+v[3])%p)]+=1
    assert len(bad)<=p**3 and max(bad.values())<=3*p**3<p**5
    return max(bad.values())


def main():
    rng=Random(3014588)
    counts=Counter()
    for k in range(5,10):
        h=10**8
        for _ in range(400):
            a=rng.randrange(h//250); b=rng.randrange(h//250)
            b += (a-b)%2
            c=(a+b)//2; g=rng.randrange(h//1000,h//500); z=c+g
            A=max(a,b,z); assert 100*A<=h
            s,t=h-a,h-b
            sr,Lr=residue_coset(k,s,t,g)
            mid=2*g//k; width=g//(100*k*k)
            small=[residue_rand(rng,mid-width,mid+width,r) for r in sr[:-1]]
            small.append(2*g-sum(small)); assert small[-1]%4==sr[-1]%4
            assert all(0<x<g for x in small) and small[0]+small[2]<g
            L=[residue_rand(rng,h//(4*(k-4)),h//(3*(k-4)),r) for r in Lr]
            d,e=rows(s,t,small,L)
            assert all((x-y)%2==0 for x,y in zip(d,e))
            u=tuple((x+y)//2 for x,y in zip(d,e)); v=tuple((x-y)//2 for x,y in zip(d,e))
            assert (w(d),w(e),w(u),w(v))==(s,t,h-c,h-z)
            assert (u[0]%2,u[1]%2,v[0]%2,v[1]%2)==(1,0,0,1)
            # Exact finite coefficient box and all pairwise join orientations.
            assert sum(w(add(u,v,m,n))<=h for m,n in product(range(-3,4),repeat=2))==9
            for x,y in combinations((d,e,u,v),2):
                for i,j in product((-1,1),repeat=2):
                    assert sum(max(0,i*a,j*b) for a,b in zip(x,y))>h
            counts[k]+=gcd_minors(u,v)==1
    print('saturated among 400 deterministic samples per k:',dict(counts))
    print('max dependent affine-fiber counts:',{p:local_table(p) for p in (3,5,7,11)})
    for a in range(1001):
        assert 384*comb(a+4,4)==((2*a+5)**2-5)**2-16
    print('all geometry, modular table, and quartic identity diagnostics PASS')


if __name__=='__main__':main()
