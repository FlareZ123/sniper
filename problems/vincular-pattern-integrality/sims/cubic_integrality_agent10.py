#!/usr/bin/env python3
"""Exact local checks for the cubic integrality compiler. Standard library only."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import permutations, product, combinations
from random import Random
import math

def std(w):
    z = {v: i for i,v in enumerate(sorted(w))}
    return tuple(z[v] for v in w)

def blocks(k, cuts):
    return tuple(b-a for a,b in zip((0,)+cuts,cuts+(k,)))

def occ(w, p, lens, spanning=False):
    k=sum(lens); n=len(w)
    if n<k: return 0
    r=len(lens); count=0
    if spanning:
        if r==1:
            return int(n==k and std(w)==p)
        starts=[0]
        if r==2:
            starts.append(n-lens[-1])
            return int(std(w[:lens[0]]+w[starts[-1]:])==p)
        a,b,c=lens
        return sum(std(w[:a]+w[j:j+b]+w[n-c:])==p for j in range(a,n-b-c+1))
    for pos in combinations(range(n),k):
        q=0; good=True
        for l in lens:
            if any(pos[i+1]!=pos[i]+1 for i in range(q,q+l-1)):
                good=False; break
            q+=l
        if good and std(tuple(w[i] for i in pos))==p: count+=1
    return count

def extensions(p, lens, gap):
    """For a genuine gap insert its first/last missing entry; both sums equal."""
    j=sum(lens[:gap+1]); k=len(p)
    ext=[tuple(x+(x>=a) for x in p[:j])+(a,)+tuple(x+(x>=a) for x in p[j:]) for a in range(k+1)]
    l=list(lens); l[gap]+=1
    r=list(lens); r[gap+1]+=1
    return [(v,tuple(l)) for v in ext], [(v,tuple(r)) for v in ext]

def make_expr(D,seed):
    rng=Random(seed); e=defaultdict(Q)
    for _ in range(8):
        k=rng.randint(2,D-1); r=rng.randint(2,min(k,3)); cuts=tuple(sorted(rng.sample(range(1,k),r-1)))
        p=list(range(k)); rng.shuffle(p); p=tuple(p); lens=blocks(k,cuts)
        l,rr=extensions(p,lens,rng.randrange(r-1)); t=Q(rng.randrange(1,5),5)
        for p0 in l:e[p0]+=t
        for p0 in rr:e[p0]+=1-t
    for _ in range(4):
        k=rng.randint(1,D); p=list(range(k));rng.shuffle(p);r=rng.randint(1,min(k,3)); cuts=tuple(sorted(rng.sample(range(1,k),r-1)))
        e[tuple(p),blocks(k,cuts)]+=rng.randint(1,3)
    return dict(e)

def f(e,w):
    return sum(c*occ(w,p,lens,True) for (p,lens),c in e.items())

def A_V(e,P,Y,S):
    L=len(P); w=P+Y+S;n=len(w); A=Q(0); V=Q(0)
    for (p,lens),c in e.items():
        if len(lens)==2:
            a,z=lens
            A+=c*(std(P[:a]+S[-z:])==p)
        elif len(lens)==3:
            a,b,z=lens
            for j in range(a,n-b-z+1):
                if std(w[:a]+w[j:j+b]+w[-z:])==p:
                    if j<L: A+=c
                    else: V+=c
    return A,V

def W(e,P,Z,S):
    return sum(c*(std(P[:lens[0]]+Z[:lens[1]]+S[-lens[2]:])==p)
               for (p,lens),c in e.items() if len(lens)==3)

def rounded_span(e,w,D):
    L=D-1; M=D-2; N0=2*L+M-1
    if len(w)<N0:
        v=f(e,w); assert v.denominator==1 and v>=0
        return v
    P=w[:L]; X=w[L:-L]; S=w[-L:];t=len(X)
    states=[A_V(e,P,X[h:h+M-1],S) for h in range(t-M+2)]
    th=[]
    for A,V in states:
        a=math.floor(A); theta=A-a; b=V+theta
        assert a>=0 and b.denominator==1 and b>=0
        assert A+V==f(e,P+X[len(th):len(th)+M-1]+S)
        th.append(theta)
    total=math.floor(states[0][0])+states[-1][1]+th[-1]
    for h in range(t-M+1):
        z=W(e,P,X[h:h+M],S)+th[h]-th[h+1]
        assert z.denominator==1 and z>=0
        total+=z
    return total

def run():
    rng=Random(10); nspan=nfull=0
    for D in (3,4,5,6):
        for seed in range(5):
            e=make_expr(D,seed)
            assert any(c.denominator>1 for c in e.values())
            for n in range(1,6):
                for w in permutations(range(n)):
                    assert rounded_span(e,w,D)==f(e,w); nspan+=1
            for n in (D,3*D-5,3*D-4,3*D-3,3*D+2,4*D+1):
                for _ in range(40):
                    w=list(range(n));rng.shuffle(w);w=tuple(w)
                    assert rounded_span(e,w,D)==f(e,w); nspan+=1
            for n in range(1,12):
                for _ in range(2):
                    w=list(range(n));rng.shuffle(w);w=tuple(w)
                    direct=sum(c*occ(w,p,lens) for (p,lens),c in e.items())
                    z=sum(rounded_span(e,w[i:j],D) for i in range(n) for j in range(i+1,n+1))
                    assert direct==z and z.denominator==1; nfull+=1
    print(f'PASS {nspan} exact spans, {nfull} full permutation statistics; D=3..6')
if __name__=='__main__': run()
