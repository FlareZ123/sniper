#!/usr/bin/env python3
"""Finite catenary-spectrum witnesses for numerical monoids.
Pure standard library; companion to the general finite-presentation proof.
Run without arguments for independent factorization-graph checks, or with
positive coprime minimal generators as arguments for a witness table.
"""
from itertools import product
from math import gcd, lcm
from functools import reduce
import sys


def add(x,y): return tuple(a+b for a,b in zip(x,y))
def sub(x,y): return tuple(a-b for a,b in zip(x,y))
def le(x,y): return all(a<=b for a,b in zip(x,y))
def join(x,y): return tuple(max(a,b) for a,b in zip(x,y))
def key(x): return (sum(x),x)
def dist(x,y): return max(sum(max(0,a-b) for a,b in zip(x,y)),sum(max(0,b-a) for a,b in zip(x,y)))
def degree(x,gens): return sum(a*b for a,b in zip(x,gens))


def orient(x,y):
    if x==y: return None
    return (x,y) if key(x)>key(y) else (y,x)


def normal(x,rules):
    while True:
        for a,b in rules:
            if le(a,x):
                y=add(sub(x,a),b)
                assert key(y)<key(x)
                x=y
                break
        else: return x


def complete(moves):
    """Commutative critical-overlap completion. No external CAS."""
    rules=list(dict.fromkeys(r for x,y in moves if (r:=orient(x,y)) is not None))
    i=0
    while i<len(rules):
        a,b=rules[i]
        for c,d in rules[:i]:
            m=join(a,c)
            u=normal(add(sub(m,a),b),rules)
            v=normal(add(sub(m,c),d),rules)
            if u!=v:
                rules.append(orient(u,v))
        i+=1
    # New rules may have changed old normal forms, but old forks still join.
    return rules


def minimal_leads(rules):
    leads=sorted({a for a,_ in rules},key=key)
    out=[]
    for a in leads:
        if not any(le(b,a) for b in out): out.append(a)
    return tuple(sorted(out))


def presentation(gens):
    """Explicit finite presentation using bounded tails modulo smallest atom."""
    r=len(gens); a=gens[0]; e=[tuple(int(i==j) for i in range(r)) for j in range(r)]
    rules=[]
    for j in range(1,r):
        rules.append((tuple(a*t for t in e[j]),tuple(gens[j]*t for t in e[0])))
    reps={}; tails=[]
    for rest in product(range(a),repeat=r-1):
        x=(0,)+rest; n=degree(x,gens); tails.append((n,x))
        if n%a not in reps or (n,x)<reps[n%a]: reps[n%a]=(n,x)
    for n,x in tails:
        m,y=reps[n%a]
        z=add(y,((n-m)//a,)+(0,)*(r-1))
        if x!=z: rules.append((x,z))
    return rules


def bounded_vectors(r,N):
    if r==0:
        yield ()
    else:
        for t in range(N+1):
            for v in bounded_vectors(r-1,N-t): yield (t,)+v


def threshold_leads(gens):
    """Return B_N for each N up to first N attaining the full congruence."""
    pres=presentation(gens)
    full=minimal_leads(complete(pres))
    J=max((dist(x,y) for x,y in pres),default=0)
    moves=[]; groups={}; result=[()]
    if not full: return result
    # Insert exactly length N vectors, avoiding enumerating all pairs each round.
    for N in range(1,J+1):
        for x in bounded_vectors(len(gens),N):
            if sum(x)!=N: continue
            n=degree(x,gens); g=groups.setdefault(n,[])
            moves.extend((x,y) for y in g if all(min(a,b)==0 for a,b in zip(x,y)))
            g.append(x)
        bn=minimal_leads(complete(moves)); result.append(bn)
        if bn==full: return result
    raise AssertionError('presentation bound not attained')


def conductor_bound(gens):
    """For gcd g, all multiples of g >= (min/g-1)*max belong."""
    return (min(gens)//reduce(gcd,gens)-1)*max(gens)


def difference_boxes(full,small,gens):
    """Disjoint exponent boxes of B_full minus B_small, projected as
    finite bases plus free submonoids. Base may repeat after projection."""
    r=len(gens)
    intervals=[]
    for i in range(r):
        b=sorted({0}|{x[i] for x in full+small})
        intervals.append([(a,z-1) for a,z in zip(b,b[1:])]+[(b[-1],None)])
    for box in product(*intervals):
        low=tuple(a for a,_ in box)
        if not any(le(x,low) for x in full) or any(le(x,low) for x in small): continue
        free=tuple(gens[i] for i,(_,b) in enumerate(box) if b is None)
        grids=[range(a,b+1) if b is not None else (a,) for a,b in box]
        for x in product(*grids): yield degree(x,gens),free


def reachable(gens,B):
    arr=bytearray(B+1); arr[0]=1
    for n in range(1,B+1): arr[n]=any(n>=g and arr[n-g] for g in gens)
    return arr


def finite_witnesses(gens):
    gens=tuple(sorted(gens)); assert len(set(gens))==len(gens) and min(gens)>0 and reduce(gcd,gens)==1
    for i,a in enumerate(gens):
        assert not reachable(gens[:i]+gens[i+1:],a)[a], 'nonminimal atom list'
    leads=threshold_leads(gens); full=leads[-1]
    projections=[tuple(set(difference_boxes(full,b,gens))) for b in leads]
    B=conductor_bound(gens); L=lcm(*gens)
    for boxes in projections:
        for base,free in boxes: B=max(B,base+(conductor_bound(free) if free else 1))
    limit=B+L-1
    # Every threshold and membership are L-periodic from B, so the scan is complete.
    vals=[0]*(limit+1); cache={}
    for N,boxes in enumerate(projections):
        for base,free in boxes:
            if free not in cache: cache[free]=reachable(free,limit)
            for n in range(base,limit+1):
                if cache[free][n-base]: vals[n]=N+1
    mem=reachable(gens,limit); witnesses={}
    for n,v in enumerate(vals):
        if mem[n]: witnesses.setdefault(v,n)
    return witnesses,B,L,vals,mem


def fibers(gens,n):
    if len(gens)==1:
        if n%gens[0]==0: yield (n//gens[0],)
        return
    for t in range(n//gens[0]+1):
        for z in fibers(gens[1:],n-t*gens[0]): yield (t,)+z


def graph_catenary(F):
    """Independent bottleneck spanning tree via Kruskal, full fiber."""
    if len(F)<2:return 0
    parent=list(range(len(F)))
    def root(i):
        while parent[i]!=i:
            parent[i]=parent[parent[i]]; i=parent[i]
        return i
    comps=len(F)
    for d,i,j in sorted((dist(x,y),i,j) for i,x in enumerate(F) for j,y in enumerate(F[:i])):
        a,b=root(i),root(j)
        if a!=b:
            parent[a]=b; comps-=1
            if comps==1:return d
    raise AssertionError


def verify(gens,check=150):
    W,B,L,values,mem=finite_witnesses(gens)
    for n in range(check+1):
        F=list(fibers(gens,n))
        if not F: continue
        r=n if n<B else B+(n-B)%L
        assert mem[r] and values[r]==graph_catenary(F),(gens,n,values[r],graph_catenary(F))
    for j,n in W.items(): assert graph_catenary(list(fibers(gens,n)))==j
    print(f'{gens}: witnesses {W}, onset <= {B}, period | {L}; checked n <= {check}')

if __name__=='__main__':
    if len(sys.argv)>1: verify(tuple(map(int,sys.argv[1:])))
    else:
        for g in [(2,3),(4,6,9),(3,5,7),(5,7,9),(6,9,20),(5,8,11,14),(7,9,11,13),(4,7,13),(8,11,13)]: verify(g)
