#!/usr/bin/env python3
"""Exact weak/covered vertex-path separation in K_(a,b), Python 3 stdlib.

Colors -1,0,+1 denote the smaller side, unused words, and larger side.
Run this file to replay the constructive and independent tiny-cube tests.
"""
from collections import Counter, deque
from itertools import combinations, product
from math import comb
import random


def H(k,a,e=0):
    s=0
    for w in range(k,e-1,-1):
        x=min(a,comb(k,w)); a-=x; s+=w*x
    assert a==0
    return s


def L(k,b,e=0):
    return k*(1<<(k-1))-H(k,(1<<k)-e-b,e)


def feasible(k,a,b,e=0):
    n=a+b; N=(1<<k)-e
    return n<=N and L(k,b,e)<=H(k,a,e)+(0 if k>=2 and n==N else k)


def optimum(a,b,e=0):
    return next(k for k in range(1,a+b+1) if feasible(k,a,b,e))


def layer(k,w):
    for S in combinations(range(k),w): yield sum(1<<i for i in S)


def extreme(k,a,b,e):
    C={}
    for color,num,weights in ((1,b,range(e,k+1)),(-1,a,range(k,e-1,-1))):
        for w in weights:
            if not num: break
            for x in layer(k,w):
                if x not in C:
                    C[x]=color; num-=1
                    if not num: break
        assert not num
    return C


def deg(k,C,c):
    return [sum((w>>i)&1 for w,v in C.items() if v==c) for i in range(k)]


def swap(C,x,y):
    u,v=C.pop(x,0),C.pop(y,0)
    if u: C[y]=u
    if v: C[x]=v


def sparse_balance(k,C):
    """Simultaneously balance both used colors and their implicit complement."""
    C=dict(C)
    while True:
        a,b=deg(k,C,-1),deg(k,C,1)
        ds={-1:a,1:b,0:[-x-y for x,y in zip(a,b)]} # omit common constant
        changed=False
        for i in range(k):
            if changed: break
            for j in range(k):
                D={c:d[i]-d[j] for c,d in ds.items()}
                source=next((c for c in D if D[c]>=2),None)
                if source is None: continue
                edges={c:{} for c in D}; mask=(1<<i)|(1<<j)
                for w in C:
                    if (w>>i&1)==(w>>j&1): continue
                    x=w if w>>i&1 else w^mask; y=x^mask
                    c,d=C.get(x,0),C.get(y,0)
                    if c!=d: edges[c][d]=(x,y)
                Q=deque([source]); parent={source:None}; target=None
                while Q:
                    c=Q.popleft()
                    if D[c]<0: target=c; break
                    for t in edges[c]:
                        if t not in parent: parent[t]=c; Q.append(t)
                assert target is not None
                while parent[target] is not None:
                    c=parent[target]; swap(C,*edges[c][target]); target=c
                changed=True; break
        if not changed: return C


def approach_zero(k,C,e):
    D=sum(c*w.bit_count() for w,c in C.items())
    while D<0:
        buckets={}
        for w,c in C.items(): buckets.setdefault((w.bit_count(),c),[]).append(w)
        def present(w,c):
            return bool(buckets.get((w,c))) if c else comb(k,w)>sum(len(buckets.get((w,t),[])) for t in (-1,1))
        def pick(w,c):
            return buckets[w,c][0] if c else next(x for x in layer(k,w) if x not in C)
        choice=next(((w,c,d) for w in range(e,k) for c,d in ((1,-1),(1,0),(0,-1)) if present(w,c) and present(w+1,d)),None)
        assert choice is not None
        w,c,d=choice; x,y=pick(w,c),pick(w+1,d); swap(C,x,y); D+=c-d
    assert D in (0,1)
    return C


def balance_family(k,F):
    F=set(F)
    while True:
        d=[sum(w>>i&1 for w in F) for i in range(k)]
        i=max(range(k),key=d.__getitem__); j=min(range(k),key=d.__getitem__)
        if d[i]-d[j]<=1: break
        mask=(1<<i)|(1<<j)
        w=next(w for w in F if w>>i&1 and not (w>>j&1) and w^mask not in F)
        F.remove(w); F.add(w^mask)
    perm=sorted(range(k),key=lambda i:-d[i])
    return {sum((w>>i&1)<<j for j,i in enumerate(perm)) for w in F}


def signed_layer(k,j,C):
    """Complete j-layer, k=2j-1 or 2j, B count=A count+1, unused nonempty.
    Return a coloring whose signed coordinate degrees are all 0 or 1.
    At most two zero-potential exchanges precede a decreasing exchange.
    """
    assert k in (2*j-1,2*j) and j>=2
    C=dict(C); U=list(layer(k,j))
    assert set(C)<=set(U) and len(C)<len(U)
    assert sum(C.values())==1 and all(c in (-1,1) for c in C.values())
    pairs={}
    for i in range(k):
        for t in range(k):
            if i!=t:
                pairs[i,t]=[(w,w^(1<<i)^(1<<t)) for w in U if w>>i&1 and not(w>>t&1)]
    zero_pending=False; repairs=0
    while True:
        d=[sum(c*(w>>i&1) for w,c in C.items()) for i in range(k)]
        if all(x in (0,1) for x in d): return C,repairs
        direct=None
        for (i,t),P in pairs.items():
            if d[i]<=d[t]+1: continue
            direct=next(((x,y) for x,y in P if 0<C.get(x,0)-C.get(y,0)<d[i]-d[t]),None)
            if direct: break
        if direct:
            swap(C,*direct); zero_pending=False; repairs+=1; continue
        hi,lo=max(d),min(d)
        assert hi-lo==2 and (lo,hi) in ((-1,1),(0,2))
        Hs=[i for i in range(k) if d[i]==hi]; Z=[i for i in range(k) if d[i]==lo]
        M=[i for i in range(k) if d[i]==lo+1]
        fixed=False
        for i in Hs:
            if fixed: break
            for t in Z:
                P=pairs[i,t]
                edge=next(((x,y) for x,y in P if abs(C.get(x,0)-C.get(y,0))==1),None)
                if edge is None: continue
                assert C.get(edge[0],0)-C.get(edge[1],0)==-1
                two=next((x,y) for x,y in P if C.get(x,0)-C.get(y,0)==2)
                swap(C,*two); swap(C,*edge); fixed=True; repairs+=1; break
        if fixed: zero_pending=False; continue
        # No boundary between the extremes: unused family is invariant under
        # all permutations of the extreme coordinates. A favorable step-one
        # exchange with a middle coordinate must exist by the orbit argument.
        assert not zero_pending, 'a zero move cannot lead to another invariant bad state'
        edge=None
        for (i,t),P in pairs.items():
            if d[i]-d[t]!=1: continue
            edge=next(((x,y) for x,y in P if C.get(x,0)-C.get(y,0)==1),None)
            if edge: break
        assert edge is not None, 'nonempty proper unused family cannot be fully invariant'
        swap(C,*edge); zero_pending=True


def certificate(k,a,b,e,C):
    A={w for w,c in C.items() if c==-1}; B={w for w,c in C.items() if c==1}
    assert len(A)==a and len(B)==b and all(e<=w<(1<<k) for w in A|B)
    assert all(abs(x-y)<=1 for x,y in zip(deg(k,C,-1),deg(k,C,1)))
    return A,B


def construct(k,a,b,e=0):
    if not feasible(k,a,b,e): return None
    if k==1: return certificate(k,a,b,e,{1:-1,0:1})
    C=extreme(k,a,b,e); D=L(k,b,e)-H(k,a,e)
    if D<=0:
        C=sparse_balance(k,approach_zero(k,C,e))
    else:
        A={w for w,c in C.items() if c==-1}; B={w for w,c in C.items() if c==1}
        j=min(w.bit_count() for w in A); t=max(w.bit_count() for w in B)
        if j>t:
            A=balance_family(k,A); B=balance_family(k,B)
            assert A.isdisjoint(B)
            C={**{w:-1 for w in A},**{w:1 for w in B}}
        else:
            assert j==t and k==2*j-1
            sub={w:c for w,c in C.items() if w.bit_count()==j}
            assert sum(sub.values())==1
            sub,_=signed_layer(k,j,sub)
            C={w:c for w,c in C.items() if w.bit_count()!=j}; C.update(sub)
    return certificate(k,a,b,e,C)


def brute(k,e):
    U=list(range(e,1<<k)); out=set()
    for cs in product((-1,0,1),repeat=len(U)):
        a,b=cs.count(-1),cs.count(1)
        if 1<=a<=b and all(abs(sum(c*(w>>i&1) for w,c in zip(U,cs)))<=1 for i in range(k)):
            out.add((a,b))
    return out


def test():
    tiny=certs=rejected=layers=repairs=0
    for k in range(1,7):
        for e in (0,1):
            N=(1<<k)-e; f=brute(k,e) if k<=3 else None
            for a in range(1,N//2+1):
                for b in range(a,N-a+1):
                    ok=feasible(k,a,b,e)
                    if f is not None: assert ok==((a,b) in f); tiny+=1
                    z=construct(k,a,b,e)
                    assert (z is not None)==ok
                    certs+=ok; rejected+=not ok
    rng=random.Random(4218)
    for k in (7,8,9,10):
        for e in (0,1):
            N=(1<<k)-e
            for _ in range(10):
                a=rng.randrange(1,N//2+1); b=rng.randrange(a,N-a+1)
                z=construct(k,a,b,e); assert (z is not None)==feasible(k,a,b,e)
                certs+=z is not None; rejected+=z is None
    for k,j in ((3,2),(4,2),(5,3)):
        U=list(layer(k,j))
        for cs in product((-1,0,1),repeat=len(U)):
            if sum(cs)!=1 or 0 not in cs: continue
            C={w:c for w,c in zip(U,cs) if c}; z,r=signed_layer(k,j,C)
            assert Counter(z.values())==Counter(C.values())
            assert all(sum(c*(w>>i&1) for w,c in z.items()) in (0,1) for i in range(k))
            layers+=1; repairs+=r
    for k,j in ((7,4),(8,4),(9,5),(10,5)):
        U=list(layer(k,j))
        for _ in range(30):
            p=rng.randrange((len(U)-1)//2+1)
            if 2*p+1==len(U): p-=1
            rng.shuffle(U); C={w:(-1 if i<p else 1) for i,w in enumerate(U[:2*p+1])}
            z,r=signed_layer(k,j,C)
            assert Counter(z.values())==Counter(C.values())
            assert all(sum(c*(w>>i&1) for w,c in z.items()) in (0,1) for i in range(k))
            layers+=1; repairs+=r
    # Sparse construction with k far above log n: no full cube allocation.
    for a,b in ((1,100),(2,150),(5,200),(10,400)):
        for e in (0,1): assert construct(optimum(a,b,e),a,b,e) is not None; certs+=1
    print('tiny exhaustive comparisons:',tiny,'constructive certificates:',certs,'formula rejections:',rejected,'signed-layer initial states:',layers,'decreasing repairs:',repairs)

if __name__=='__main__': test()
