#!/usr/bin/env python3
"""Literal graph verification of the two-path 2-tree construction."""
from itertools import product
import random

E = [(0,1),(0,2),(1,2)]
WORDS = [
[(0,1),(1,0),(2,0),(2,1),(0,2),(2,1)],
[(0,1),(0,2),(2,0),(2,1),(0,1),(0,2)],
[(0,1),(0,2),(1,0),(2,1),(0,1),(0,2)],
[(0,1),(0,2),(0,1),(2,0),(0,1),(0,2)],
[(0,1),(1,0),(2,0),(2,1),(0,1),(1,2)],
[(0,1),(0,1),(2,0),(2,1),(0,1),(0,2)],
[(0,1),(0,1),(1,0),(2,1),(0,1),(0,2)],
[(0,1),(0,1),(0,1),(2,0),(0,1),(0,2)],
]
def quota(b,t):
    return 0 if b==t else 1 if t==(b+1)%3 else 2

def inward(b,a,c):
    return any(abs(quota(b,t)-(int(a==t)+int(c==t)))==1 for t in range(3) if t!=b)

def word(b,c,a,z,L):
    # DP with exact endpoint/inward and distance-two conditions.
    states={(a,x):(a,x) for x in range(3) if inward(b,a,x)}
    for _ in range(2,L):
        states={(y,x):w+(x,) for (p,y),w in states.items() for x in range(3) if p!=x}
    return next(w for (y,x),w in states.items() if x==z and inward(c,z,y))

def construct(n,parents,direct,bundles,longpaths,leaves):
    bulk=[0,1,2];skel=E[:]
    for v,(u,w) in enumerate(parents,3):
        bulk.append(3-bulk[u]-bulk[w]);skel += [(u,v),(w,v)]
    direct=set(direct);pairs={};edges=[];N=n
    def new():
        nonlocal N
        v=N;N+=1;return v
    def add(u,v,c):edges.append((u,v,c))
    def path(u,v,w):
        for c in w[:-1]:
            x=new();add(u,x,c);u=x
        add(u,v,w[-1])
    for i,(u,v) in enumerate(skel):
        if (u,v) in direct:
            # Later in elimination: parent, except root sorted by color.
            add(u,v,bulk[v] if i<3 else bulk[u])
        pairs[u,v]=[(bulk[u],bulk[v])]*len(bundles[u,v])
    mask=sum(1<<i for i,e in enumerate(E) if e in direct)
    for i,e in enumerate(E):pairs[e][:2]=WORDS[mask][2*i:2*i+2]
    for v,(u,w) in enumerate(parents,3):
        b=bulk[v]
        for p,q in [(u,w),(w,u)]:
            t=bulk[q];r=quota(b,t)-int((q,v) in direct)
            assert 0<=r<=2
            for i in range(r):pairs[p,v][i]=(bulk[p],t)
    for u,v in skel:
        for kind,(a,z) in zip(bundles[u,v],pairs[u,v]):
            assert a!=z
            if kind==2:
                x=new();y=new();add(u,x,a);add(x,v,z);add(x,y,3-a-z)
            else:path(u,v,word(bulk[u],bulk[v],a,z,3))
    for u,v,L in longpaths:path(u,v,word(bulk[u],bulk[v],bulk[u],bulk[v],L))
    for v in range(n):
        for _ in range(leaves[v]):add(v,new(),bulk[v])
    counts=[[0]*3 for _ in range(N)];seen=set()
    for u,v,c in edges:
        assert u!=v and tuple(sorted((u,v))) not in seen;seen.add(tuple(sorted((u,v))))
        counts[u][c]+=1;counts[v][c]+=1
    for v,b in enumerate(bulk):
        assert all(counts[v][t]==quota(b,t) for t in range(3) if b!=t)
    for u,v,c in edges:assert any(abs(a-b)==1 for a,b in zip(counts[u],counts[v]))
    return len(edges)

def run():
    # All root masks, independent choices of decorated or length-three paths.
    total=0;graphs=0
    for mask in range(8):
        for kinds in product((2,3),repeat=6):
            total+=construct(3,[],[e for i,e in enumerate(E) if mask>>i&1],{e:kinds[2*i:2*i+2] for i,e in enumerate(E)},[],[0]*3);graphs+=1
    rng=random.Random(141412)
    for _ in range(2000):
        n=rng.randrange(3,35);parents=[];skel=E[:]
        for v in range(3,n):
            u,w=rng.choice(skel);parents.append((u,w));skel.extend([(u,v),(w,v)])
        direct=[e for e in skel if rng.randrange(2)]
        bundles={e:[rng.choice([2,3]) for _ in range(rng.randrange(2,7))] for e in skel}
        longpaths=[(*rng.choice(skel),rng.randrange(4,11)) for _ in range(rng.randrange(12))]
        # Returning long paths, with fresh interior vertices.
        for _ in range(rng.randrange(4)):
            v=rng.randrange(n);longpaths.append((v,v,rng.randrange(4,11)))
        total+=construct(n,parents,direct,bundles,longpaths,[rng.randrange(4) for _ in range(n)]);graphs+=1
    print('PASS graphs',graphs,'literal edges',total)
if __name__=='__main__':run()
