"""Exact coefficient checks for the fully canceled induced-rooted expansion.
No external dependencies. All arithmetic is rational; at p=1/2 signs equal +/-1.
"""
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from math import factorial, prod
import random


def fall(n,k):
    return prod(range(n-k+1,n+1)) if n>=k else 0


def feature(mask,b):
    return (-1)**((mask & ~b).bit_count())


def check(k, types, edges, counts):
    t=len(types); m=sum(counts); B=1<<k
    assert all(types.count(b)*B==t for b in range(B))
    sign=lambda x,y: 1 if tuple(sorted((x,y))) in edges else -1
    a=[[sum(sign(x,y) for x in range(t) for y in range(t)
            if x!=y and types[x]==b and types[y]==c)
        for c in range(B)] for b in range(B)]
    h=[[B*B*a[b][c] for c in range(B)] for b in range(B)]
    H=[[sum(sign(x,y)*feature(T,types[x])*feature(S,types[y])
            for x in range(t) for y in range(t) if x!=y)
        for S in range(B)] for T in range(B)]
    assert all(h[b][c]==sum(H[T][S]*feature(T,b)*feature(S,c)
                             for T in range(B) for S in range(B))
               for b in range(B) for c in range(B))
    assert H[0][0]==4*len(edges)-t*(t-1)
    actual=[]
    for b,n in enumerate(counts): actual += [b]*n
    vtypes=actual
    constant=0; coeff={e:0 for e in combinations(range(m),2)}
    for emb in permutations(range(m),t):
        if any(vtypes[emb[x]]!=types[x] for x in range(t)): continue
        constant+=1
        for x,y in combinations(range(t),2):
            coeff[tuple(sorted((emb[x],emb[y])))]+=sign(x,y)
    assert constant==prod(fall(counts[b],types.count(b)) for b in range(B))
    for (v,w),val in coeff.items():
        b,c=vtypes[v],vtypes[w]
        total=0
        for x in range(t):
            for y in range(t):
                if x==y or types[x]!=b or types[y]!=c: continue
                total+=sign(x,y)*prod(fall(counts[z]-int(z==b)-int(z==c),
                       types.count(z)-int(z==b)-int(z==c)) for z in range(B))
        assert val==total
    if t==B and len(set(counts))==1:
        for (v,w),val in coeff.items():
            assert Q(val)==Q(m**(t-2),B**t)*h[vtypes[v]][vtypes[w]]
    return H


def main():
    rng=random.Random(20261130)
    cases=0
    for k,t,counts in [(1,2,[3,3]),(1,4,[3,4]),(2,4,[2,2,2,2])]:
        types=list(range(1<<k))*(t//(1<<k))
        ep=list(combinations(range(t),2))
        for mask in range(1<<len(ep)):
            E={e for i,e in enumerate(ep) if mask>>i&1}
            check(k,types,E,counts);cases+=1
    H=check(1,[0,0,1,1],{(0,2),(0,3),(1,2)},[3,4])
    assert H==[[0,0],[0,-8]],H
    print('exact coefficient checks:',cases+1)
    print('fully canceled p=1/2 t=4 zero-common-shift Walsh matrix:',H)

if __name__=='__main__':main()
