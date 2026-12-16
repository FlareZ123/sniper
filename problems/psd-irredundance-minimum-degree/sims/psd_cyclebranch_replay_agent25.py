#!/usr/bin/env python3
"""Literal exchange/rank and support checks for cycle-branch PSD graphs."""
from itertools import combinations, product
from collections import Counter
from psd_defect_recovery_agent25 import literal, bits


def construct(ns):
    n = sum(ns)
    branches = []
    edges = []
    pos = 0
    for i, k in enumerate(ns):
        A = tuple(range(pos,pos+k))
        b,c = n+2*i,n+2*i+1
        p,q = A[1],A[-1]
        P = [(A[j],A[j+1]) for j in range(1,k-1)]
        R = [(A[0],p),(A[0],q),(A[0],b),(A[0],c)]
        edges.extend(P+R+[(x,y) for x in (p,q) for y in (b,c)])
        branches.append((A,(b,c),P,R))
        pos += k
    labels = [x for _,B,_,_ in branches for x in B]
    edges.extend((x,y) for x,y in combinations(labels,2) if (x-n)//2!=(y-n)//2)
    return n+2*len(ns),edges,branches


def mask(xs):
    return sum(1<<x for x in xs)


def predicted_rank(w,branches):
    rank = 0
    h = False
    for A,B,_,_ in branches:
        S = w&mask(A)
        k = (w&mask(B)).bit_count()
        a = 1<<A[0]
        r = len(A)-2
        rank += min(r,(S|(a if k else 0)).bit_count())
        h |= k==2 or (k==1 and (bool(S&a) or S.bit_count()>=r))
    return rank+int(h)


def check(ns,counts,full_support=True):
    n,e,bs=construct(ns)
    g,V,H,co,cyc,rk=literal(n,e)
    for w in range(V+1):
        assert rk[w]==predicted_rank(w,bs)
    counts['rank comparisons'] += V+1
    counts['positive graphs'] += 1
    L=mask(x for A,_,_,_ in bs for x in A)
    assert cyc[L]==L and len(list(co(L)))==len(ns)
    assert H(L)==0 and rk[V]==rk[L]+1
    assert all(rk[L|b]>rk[L] for b in bits(V^L))
    # True-twin-free and biconnected, independently from the proof.
    assert len({g[i]|1<<i for i in range(n)})==n
    assert all(len(list(co(V^1<<i)))==1 for i in range(n))
    counts['strict defect-one examples'] += 1
    if not full_support:return
    safe=set()
    rootpairs=[]
    for _,_,P,R in bs:
        safe.update(tuple(sorted(x)) for x in P+R)
        rootpairs.extend(tuple(tuple(sorted(x)) for x in z) for z in combinations(R,2))
    edges=[tuple(sorted(x)) for x in e]
    bad=[x for x in edges if x not in safe]
    cyclic=[w for w in range(1,V+1) if cyc[w]==w]
    byX={}
    def witnesses(I):
        X=0
        for x,y in I:X|=(1<<x)|(1<<y)
        threshold=X.bit_count()-len(I)
        key=(X,threshold)
        if key not in byX:
            byX[key]=[w for w in cyclic if w&X==X and rk[w]-rk[w&~X]>=threshold]
        gg=g.copy()
        for x,y in I:gg[x]&=~(1<<y);gg[y]&=~(1<<x)
        for w in byX[key]:
            left=w
            while left:
                frontier=left&-left;C=frontier
                while frontier:
                    t=frontier&-frontier;frontier^=t
                    z=gg[t.bit_length()-1]&left&~C;C|=z;frontier|=z
                if any(bool(C>>x&1)!=bool(C>>y&1) for x,y in I):break
                left&=~C
            else:return w
        return None
    for ed in edges:
        assert bool(witnesses([ed]))==(ed in bad)
        counts['singleton classifications']+=1
    for I in rootpairs:
        assert witnesses(I) is not None
        counts['forbidden root pairs']+=1
    # Enumerate ALL supports which satisfy the proposed condition, not just
    # those with at most one selected interior-path edge. Each literal rank
    # and deletion test uses the old full graph and its dual rank table.
    choices=[]
    for _,_,P,R in bs:
        opts=[]
        for j in range(len(P)+1):
            for T in combinations(P,j):
                opts.extend([T]+[T+(x,) for x in R])
        choices.append(opts)
    for I in product(*choices):
        J=sum(I,())
        if not J:continue
        assert witnesses(J) is None, (ns,J)
        counts['admissible supports']+=1
    counts['cyclic residuals']+=len(cyclic)


if __name__=='__main__':
    counts=Counter()
    for ns in [(4,4),(4,5),(5,5),(4,6),(4,4,4)]:
        check(ns,counts)
        print(ns,'PASS',dict(counts),flush=True)
    print('PASS',dict(sorted(counts.items())))
