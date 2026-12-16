"""Exact checks for unit-run decomposition and compressed embeddings.
Requires check_nested_critical56.py in the same directory.
"""
from itertools import product
from random import Random
from check_nested_critical56 import F, B, S, add, sub, mul, blocks


def gaps(w):
    a=[0]; b=[]
    for x in w:
        if x==1: a[-1]+=1
        else: b.append(x); a.append(0)
    return a,b


def H(a): return (1,)*(a+1)


def unfold(w, i):
    # Return G,Q for the leaf i in the maximum-splitting tree (the i-th
    # contiguous unit gap), using reordering of sibling blocks.
    a,b=gaps(w)
    if not b:
        assert i==0
        return (1,),(0,),a[0]
    q=max(b); bb=list(blocks(w,q)); j=0
    for k,v in enumerate(bb):
        nv=len(gaps(v)[0])
        if i<j+nv: break
        j+=nv
    G,Q,aa=unfold(v,i-j)
    oth=bb[:k]+bb[k+1:]
    R=tuple(x for j,u in enumerate(oth) for x in ((q,) if j else ())+u)
    return mul(B(q,R),G),add(F(R),mul(B(q,R),Q)),aa


def unim(f):
    falling=False
    for x,y in zip(f,f[1:]):
        if y<x: falling=True
        if y>x and falling: return False
    return True


def check(w):
    a,b=gaps(w); f=F(w); q=max(w,default=1); W=sum(w)
    g=(1,)
    for k in a: g=mul(g,H(k))
    for x in b: g=mul(g,add((1,),S(x)))
    assert min(sub(g,f))>=0
    assert min(sub(mul(S(q),g),B(q,w)))>=0
    n=0
    for i,k in enumerate(a):
        G,Q,aa=unfold(w,i)
        assert aa==k and min(G)>=0 and min(Q)>=0
        assert f==add(mul(H(k),G),Q)
        R=W-k; assert len(G)-1==R and G[-1]==1
        if b:
            assert G[0]==0
            assert Q==(0,) or len(Q)-1<=R-2
        if k>=R-1:
            assert unim(f); n+=1
    return n


def main():
    n=d=0
    for l in range(7):
        for w in product(range(1,5),repeat=l): d+=check(w); n+=1
    rng=Random(5656)
    for _ in range(300):
        r=rng.randint(1,6); a=[rng.randint(0,30) for _ in range(r)]
        if rng.randrange(3)==0: a[rng.randrange(r)]=sum(a)+20*r
        b=[rng.randint(2,8) for _ in range(r-1)]
        w=tuple(x for j,k in enumerate(a) for x in ((b[j-1],) if j else ())+(1,)*k)
        d+=check(w); n+=1
    # Integer instances of the cap-ratio inequality (the proof works over R).
    for A in range(1,101):
        for a in range(1,A+1):
            for c in range(1,101): assert min(a,c)*A>=a*min(A,c)
    print(f'{n} hosts: exact unit-gap decompositions and embedding bounds passed; {d} dominant-run instances; 505000 cap inequalities')

if __name__=='__main__': main()
