"""Exact seeded regression for the circular interval soft-weight theorem."""
from collections import defaultdict
from itertools import product
from math import comb
from random import Random

def lc_factor(length,rng):
    l=rng.randrange(length+1); u=rng.randrange(l,length+1)
    if rng.random()<.6:l,u=0,length
    r=rng.randrange(1,4)
    return [comb(length,k)*r**k if l<=k<=u else 0 for k in range(length+1)]

def prefix(x):
    p=[0]
    for xi in x:p.append(p[-1]+xi)
    return p

def arcs(n):
    return sorted({tuple(sorted((i+j)%n for j in range(l))) for i in range(n) for l in range(1,n+1)})

def interpolate(A,B,t):
    a,b=sum(A),sum(B); d=b-a
    X,Y=prefix(A),prefix(B)
    U=[((d-t)*x+t*y)//d for x,y in zip(X,Y)]
    V=[x+y-u for x,y,u in zip(X,Y,U)]
    assert U[0]==V[0]==0 and U[-1]==a+t and V[-1]==b-t
    return tuple(tuple(p[i+1]-p[i] for i in range(len(A))) for p in (U,V))

def check_instance(caps,rng,pair_trials):
    n=len(caps); E=arcs(n); N=sum(caps)
    fs=[(e,lc_factor(sum(caps[i] for i in e),rng)) for e in rng.sample(E,rng.randint(1,min(5,len(E))))]
    states=list(product(*(range(c+1) for c in caps)))
    W={}; groups=[[] for _ in range(N+1)]
    for x in states:
        w=1
        for e,v in fs:w*=v[sum(x[i] for i in e)]
        W[x]=w
        if w: groups[sum(x)].append(x)
    def pair_poly(g,h):
        out=defaultdict(int)
        for A in g:
            for B in h:out[tuple(a+b for a,b in zip(A,B))]+=W[A]*W[B]
        return out
    fibers=0
    for k in range(1,N):
        outer=pair_poly(groups[k-1],groups[k+1]); middle=pair_poly(groups[k],groups[k])
        assert all(v<=middle[z] for z,v in outer.items())
        fibers+=len(outer)
    pairs=0
    for _ in range(pair_trials):
        A,B=sorted(rng.choices(states,k=2),key=sum)
        d=sum(B)-sum(A)
        if d<2:continue
        t=rng.randrange(1,d)
        U,V=interpolate(A,B,t)
        assert U in W and V in W
        assert tuple(a+b for a,b in zip(A,B))==tuple(u+v for u,v in zip(U,V))
        for e in E:
            x,y,u,v=(sum(s[i] for i in e) for s in (A,B,U,V))
            assert u+v==x+y and min(x,y)<=min(u,v)<=max(u,v)<=max(x,y)
        assert W[A]*W[B]<=W[U]*W[V]
        pairs+=1
    return pairs,max(0,N-1),fibers

def main():
    rng=Random(3112026); totals=[0,0,0]; box_totals=[0,0,0]
    for n in range(2,10):
        for trial in range(80):
            for i,a in enumerate(check_instance([1]*n,rng,60)):totals[i]+=a
    for n in range(2,7):
        for trial in range(80):
            for i,a in enumerate(check_instance([rng.randrange(3) for _ in range(n)],rng,60)):box_totals[i]+=a
    print('binary: %d interpolation pairs; %d adjacent coefficientwise inequalities; %d nonzero outer monomial fibers'%tuple(totals))
    print('capacities: %d interpolation pairs; %d adjacent coefficientwise inequalities; %d nonzero outer monomial fibers'%tuple(box_totals))
if __name__=='__main__':main()
