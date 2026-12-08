"""Exact rotation / matching / gap-law diagnostics; stdlib only."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import comb
import argparse

@lru_cache(None)
def linear_matchings(a,b):
    if a>=b:
        return ((),)
    out=list(linear_matchings(a+1,b))
    for j in range(a+2,b):
        for left in linear_matchings(a+1,j):
            for right in linear_matchings(j+1,b):
                out.append(((a,j),)+left+right)
    return tuple(out)

def dual(chords,n):
    op={a:b for a,b in chords}; cl={b:a for a,b in chords}
    stack=[0]; parents=[]; children=[[]]
    for v in range(n):
        if v in op:
            u=len(children); parents.append((stack[-1],u))
            children[stack[-1]].append(u); children.append([]); stack.append(u)
        elif v in cl:
            stack.pop()
    assert len(stack)==1
    def shape(u): return tuple(shape(v) for v in children[u])
    return parents,shape(0)

@lru_cache(None)
def shapes(k):
    # root ordered forest with k descendant edges
    if k==0: return ((),)
    return tuple((left,)+right for i in range(k) for left in shapes(i)
                 for right in shapes(k-1-i))

def leaves(s): return sum(map(leaves,s)) if s else 1

def C(n,k): return comb(n,k) if 0<=k<=n else 0

def weight(n,k,s):
    if k==0:return 1
    l=leaves(s)
    return C(n-l,2*k)-(C(n-l-2,2*k-2) if len(s)==1 else 0)

def maxmatching(edges,mask):
    # Independent exhaustive enumeration of matching masks contained in mask.
    best=0; sub=mask
    while True:
        used=0; m=0
        for i,(a,b) in enumerate(edges):
            if sub>>i&1:
                x=(1<<a)|(1<<b)
                if used&x: break
                used|=x; m+=1
        else: best=max(best,m)
        if not sub: return best
        sub=(sub-1)&mask

def matching_hist(edges):
    return Counter(maxmatching(edges,s) for s in range(1<<len(edges)))

def rotations(n,chords):
    # Planar rotation order prev, chord, next at chord endpoints; every flip is a swap.
    mate={a:b for e in chords for a,b in (e,e[::-1])}
    verts=sorted(mate); hist=Counter()
    for bits in product((0,1),repeat=len(verts)):
        flip=dict(zip(verts,bits)); rho={}
        for v in range(n):
            ns=[(v-1)%n]
            if v in mate: ns.append(mate[v])
            ns.append((v+1)%n)
            if flip.get(v): ns.reverse()
            for a,b in zip(ns,ns[1:]+ns[:1]): rho[(v,a)]=(v,b)
        remaining=set(rho); f=0
        while remaining:
            d=next(iter(remaining)); f+=1
            while d in remaining:
                remaining.remove(d); d=rho[d[::-1]]
        assert (len(chords)+2-f)%2==0 and f<=len(chords)+2
        hist[(len(chords)+2-f)//2]+=1
    return hist

def verify(nmax):
    total=0; embeddings=0; law=0
    for n in range(3,nmax+1):
        counts=Counter()
        for chords in linear_matchings(0,n):
            if (0,n-1) in chords: continue
            k=len(chords); edges,s=dual(chords,n)
            counts[(k,s)]+=1
            expected={j:m*(1<<k) for j,m in matching_hist(edges).items()}
            assert rotations(n,chords)==expected,(n,chords,expected)
            total+=1; embeddings+=1<<(2*k)
        for k in range(n//2+1):
            for s in shapes(k):
                assert counts[(k,s)]==weight(n,k,s),(n,k,s,counts[(k,s)],weight(n,k,s))
                law+=1
    print(f'PASS graphs={total} rotations={embeddings} exact_tree_weights={law}')

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--nmax',type=int,default=10)
    verify(p.parse_args().nmax)
