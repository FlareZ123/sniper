#!/usr/bin/env python3
"""Exhaustive small cut/clique replay and larger construction checks; no dependencies."""
import itertools, random, sys

def tilings(h):
    def visit(a,b,covered):
        if len(covered)==h:
            yield tuple(sorted(a)),tuple(sorted(b))
            return
        x=next(i for i in range(h) if i not in covered)
        for left in (True,False):
            new={x+y for y in (b if left else a)}
            if max(new)>=h or new&covered: continue
            yield from visit(a|{x} if left else a,b if left else b|{x},covered|new)
    yield from visit({0},{0},{0})

def compat(p,q,cut):
    return abs(p[0]-q[0]) not in cut and p[0]!=q[0] or abs(p[1]-q[1]) in cut

def charges(a,b,tail,v):
    h=max(a)+max(b)+1
    assert len(a)*len(b)==h and len({x+y for x in a for y in b})==h
    assert {x-y for x in a for y in b}==set(range(-max(b),max(a)+1))
    reps={x+y:(x,y) for x in a for y in b}
    xs=[p for p in tail if p[0]>=h]; ys=[p for p in tail if p[1]>=h]
    assert len(xs)+len(ys)==len(tail)
    xc=[]; yc=[]
    for i,j in xs:
        x,y=reps[v-i-j]; xc.append(i+y)
    for i,j in ys:
        x,y=reps[v-i-j]; yc.append(j+x)
    assert len(set(xc))==len(xc) and len(set(yc))==len(yc)
    if xs and ys:
        forward=min(i for i,j in xs)>max(j for i,j in ys)+max(a)
        backward=max(i for i,j in xs)+max(b)<min(j for i,j in ys)
        assert forward!=backward
        if forward: assert min(xc)>max(yc)
        else: assert max(xc)<min(yc)
    assert len(set(xc+yc))==len(tail)
    assert all(h<=c<=v for c in xc+yc)
    assert len(tail)<=v-h+1
    return bool(xs and ys),bool(xs and ys and max(xc)<min(yc))

def maximal_cliques(points,cut):
    n=len(points); adj=[0]*n
    for i in range(n):
        for j in range(i):
            if compat(points[i],points[j],cut):
                adj[i]|=1<<j; adj[j]|=1<<i
    def indices(x):
        while x:
            b=x&-x; x-=b; yield b.bit_length()-1
    def rec(r,p,x):
        if not (p|x):
            yield [points[i] for i in r]; return
        pivot=max(indices(p|x),key=lambda i:(p&adj[i]).bit_count())
        for i in indices(p&~adj[pivot]):
            yield from rec(r+[i],p&adj[i],x&adj[i])
            p&=~(1<<i); x|=1<<i
    yield from rec([], (1<<n)-1,0)

def audit(max_h):
    cases=cliques=mixed=backward=0
    for h in range(2,max_h+1):
        for a,b in tilings(h):
            base=list(itertools.product(a,b))
            forced_in={abs(x-y) for x in b for y in b}-{0}
            forced_out={abs(x-y) for x in a for y in a}
            assert not forced_in&forced_out
            for v in range(h,2*h):
                free=sorted(set(range(1,v+1))-forced_in-forced_out)
                points=[(i,s-i) for s in range(h+1,v+1) for i in range(s+1)]
                for mask in range(1<<len(free)):
                    cut=forced_in|{x for i,x in enumerate(free) if mask>>i&1}
                    assert all(compat(p,q,cut) for p,q in itertools.combinations(base,2))
                    usable=[p for p in points if all(compat(p,q,cut) for q in base)]
                    cases+=1
                    for t in maximal_cliques(usable,cut):
                        cliques+=1
                        m,w=charges(a,b,t,v); mixed+=m; backward+=w
        print(f'h={h}: cumulative cuts={cases} maximal cliques={cliques} mixed={mixed} backward={backward}',flush=True)
    return cases,cliques,mixed,backward

def random_tiling(rng):
    a,b={0},{0}; h=1
    for _ in range(rng.randint(2,5)):
        radix=rng.randint(2,4)
        if rng.randrange(2): a={x+i*h for x in a for i in range(radix)}
        else: b={x+i*h for x in b for i in range(radix)}
        h*=radix
        if h>=72: break
    return sorted(a),sorted(b),h

def random_audit(n=2000):
    rng=random.Random(501215); mixed=backward=total=0
    for _ in range(n):
        a,b,h=random_tiling(rng); v=rng.randrange(h,2*h)
        inside={abs(x-y) for x in b for y in b}-{0}
        outside={abs(x-y) for x in a for y in a}
        cut=inside|{i for i in range(1,v+1) if i not in outside and rng.randrange(2)}
        tail=[]
        for _ in range(150):
            if v<=h: break
            s=rng.randrange(h+1,v+1); i=rng.randrange(s+1); p=(i,s-i)
            if p not in tail and all(compat(p,q,cut) for q in tail) and all(compat(p,q,cut) for q in itertools.product(a,b)):
                tail.append(p)
        m,w=charges(a,b,tail,v); mixed+=m; backward+=w; total+=len(tail)
    print(f'random tilings={n} accepted tail words={total} mixed={mixed} backward={backward}')

if __name__=='__main__':
    audit(int(sys.argv[1]) if len(sys.argv)>1 else 7)
    random_audit()
