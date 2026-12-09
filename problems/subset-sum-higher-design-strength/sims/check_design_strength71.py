#!/usr/bin/env python3
"""Independent exact subset-sum DP and punctured pair-difference replay.

No numerical approximations or character sums enter the DP. The universal
proof is analytic; the finite test is a regression, not a proof by exhaustion.
"""
from itertools import product
from math import comb
from functools import lru_cache


@lru_cache(None)
def C(n, k):
    if k < 0: return 0
    if n < 0: return (-1)**k * comb(k-n-1, k)
    return comb(n, k) if k <= n else 0


@lru_cache(None)
def space(p, d):
    V = list(product(range(p), repeat=d))
    index = {x:i for i,x in enumerate(V)}
    neg = [index[tuple((-a)%p for a in x)] for x in V]
    shift = [[index[tuple((a+b)%p for a,b in zip(x,y))] for y in V] for x in V]
    return V, index, neg, shift


def profile(p, d, T, punctured=False):
    V, index, neg, shift = space(p,d)
    n=len(V); T=tuple(T); F=set(T)
    if punctured: F.add(0)
    assert len(set(T)) == len(T) and (not punctured or 0 not in T)
    target=0
    for u in T: target=shift[u][target]
    target=neg[target]
    dp=[[0]*n for _ in range(n-len(F)+1)]
    dp[0][0]=1
    steps=0
    for v in range(n):
        if v in F: continue
        steps+=1
        perm=shift[v]
        for k in range(steps,0,-1):
            prev=dp[k-1]; cur=dp[k]
            for i,j in enumerate(perm):
                if prev[i]: cur[j]+=prev[i]
    return [0]*len(T)+[row[target] for row in dp]


def puncture_weight(p,m,k,q):
    s,r=divmod(k,p)
    ell=(q-r+p-1)//p
    return (-1)**(r+ell) * C(m-3,s-ell)


def extra_pair(p,m,k,c):
    return sum(puncture_weight(p,m,k,a+(-c*a)%p) for a in range(1,p))


def A(p,c,r):
    return sum(a+(-c*a)%p<=r for a in range(1,p))


def closed(p,m,k,c):
    s,r=divmod(k,p)
    a=A(p,c,r); b=(p-1)//2-r+a
    return (-1)**r*(a*C(m-3,s) - (p-1-a-b)*C(m-3,s-1) + b*C(m-3,s-2))


def test():
    counts=[0,0,0]
    # All k in these literal small vector spaces; every dependent-pair orbit.
    for p,d in [(3,2),(3,3),(3,4),(5,1),(5,2),(5,3),(7,1),(7,2),(11,1),(11,2),(13,1),(17,1),(19,1)]:
        V, idx, _, _=space(p,d); n=p**d; m=n//p
        e=idx[(1,)+(0,)*(d-1)]
        dep={c:profile(p,d,[e,idx[(c,)+(0,)*(d-1)]],True) for c in range(2,p)}
        if d>=2:
            f=idx[(0,1)+(0,)*(d-2)]
            ref=profile(p,d,[e,f],True)
            ref_extra=lambda k:0
            # Original odd triple difference, independent literal replay.
            col=profile(p,d,[0,e,idx[(2,)+(0,)*(d-1)]])
            ind=profile(p,d,[0,e,f])
            for s in range(1,m):
                k=p*s
                assert col[k]-ind[k]==(p-1)//2*(C(m-3,s-1)-C(m-3,s-2)),(p,d,k)
                counts[0]+=1
        else:
            ref=dep[p-1]
            ref_extra=lambda k:extra_pair(p,m,k,p-1)
        for k in range(2,n-2):
            vals=[x[k] for x in dep.values()]+[ref[k]]
            assert max(vals)>min(vals),(p,d,k,vals)
            for c,prof in dep.items():
                assert prof[k]-ref[k]==extra_pair(p,m,k,c)-ref_extra(k),(p,d,k,c)
                counts[1]+=1
    for d in range(3,8):
        p=2; V,idx,_,_=space(p,d); n=2**d; m=n//2
        e=idx[(1,)+(0,)*(d-1)]; f=idx[(0,1)+(0,)*(d-2)]; g=idx[(0,0,1)+(0,)*(d-3)]; ef=idx[(1,1)+(0,)*(d-2)]
        a=profile(p,d,[0,e,f,ef]); b=profile(p,d,[0,e,f,g])
        for s in range(2,m-1):
            assert a[2*s]-b[2*s]==(-1)**(s-2)*C(m-4,s-2),(d,s)
            counts[0]+=1
    # Larger finite test of the closed formula and nonconstancy (not literal DP).
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47):
        for d in range(1,5):
            m=p**(d-1); n=p*m
            if m > 10000: continue
            ss=set(range(min(8,m))) | {max(0,m-1-j) for j in range(min(8,m))} | {m//2,max(0,m//2-1),min(m-1,m//2+1)}
            for s in sorted(ss):
                for r in range(p):
                    k=p*s+r
                    if not 2<=k<=n-3: continue
                    vals=[]
                    for c in range(2,p):
                        x=extra_pair(p,m,k,c)
                        assert x==closed(p,m,k,c),(p,m,k,c,x,closed(p,m,k,c))
                        vals.append(x)
                        counts[2]+=1
                    if d>=2: vals.append(0)
                    assert max(vals)>min(vals),(p,m,k)
    print('PASS: original triple/quadruple differences, literal punctured differences, algebraic closed values =',counts)

if __name__=='__main__': test()
