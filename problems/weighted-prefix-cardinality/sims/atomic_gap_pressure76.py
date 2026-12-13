#!/usr/bin/env python3
"""Exact diagnostics for A76's normalized gap-atom and chain pressure bounds.

Uses only the Python standard library. The diagnostics are not the proof.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random
from math import comb


def ud(code):
    code = tuple(code)
    if len(set(code)) != len(code) or any(not w for w in code):
        return False
    residual = {v[len(w):] for w in code for v in code
                if w != v and v.startswith(w)}
    seen = set()
    while residual:
        if '' in residual:
            return False
        new = residual - seen
        if not new:
            return True
        seen |= new
        residual = {v[len(r):] for r in new for v in code if v.startswith(r)}
        residual |= {r[len(v):] for r in new for v in code if r.startswith(v)}
    return True


def stats(code, p):
    q = 1-p
    gaps = [tuple(map(len, w.split('b'))) for w in code]
    a = [w.count('a') for w in code]
    b = [w.count('b') for w in code]
    w = [p**x*q**y for x,y in zip(a,b)]
    i = [g[0] for g in gaps]
    j = [g[-1] for g in gaps]
    K = max(map(len,code))
    F = sum(w)
    B = sum(x*y for x,y in zip(b,w))
    T, L = defaultdict(Q), defaultdict(Q)
    for c, g in enumerate(gaps):
        for s in g[1:-1]:
            v = w[c]/(q*p**s)
            T[s] += v
            L[s] += (b[c]-1)*v
    for c in range(len(code)):
        for d in range(len(code)):
            s = j[c]+i[d]
            v = w[c]*w[d]/(q*p**s)
            T[s] += v
            L[s] += (b[c]+b[d]-1)*v
    return K,w,b,i,j,F,B,T,L


def check(code,p,rng):
    K,w,b,i,j,F,B,T,L = stats(code,p)
    delta = 1-F
    n = len(code)
    q = 1-p
    assert delta >= 0
    assert sum(q*p**s*v for s,v in T.items()) == B-F*delta
    atoms=surplus=chains=deletions=0
    for s in range(2*K+2):
        e = T[s]-B
        if e > 0:
            assert L[s] >= T[s] > e
            assert 4*L[s]*delta >= e*e, (code,p,s,e,L[s],delta)
            surplus += 1
        for theta in (Q(1,9),Q(1,2),Q(7,8)):
            assert delta >= theta*e-theta*theta*L[s]
            atoms += 1
    for _ in range(3):
        # Arbitrary rare-atom mixture and all positive chain terms.
        hi = list(range(K, 2*K+1))
        rng.shuffle(hi)
        hi = hi[:min(3,len(hi))]
        v = [rng.randint(1,5) for _ in hi]
        nu = {s:Q(x,sum(v)) for s,x in zip(hi,v)}
        theta = Q(rng.randint(1,9),10)
        x = 1-theta
        z = [ww*x**bb for ww,bb in zip(w,b)]
        E = [[z[d]*theta*nu.get(j[c]+i[d],0)/(x*q*p**(j[c]+i[d]))
              for d in range(n)] for c in range(n)]
        f = [Q(1)]*n
        total = Q(0)
        for r in range(n):
            total += sum(z[c]*f[c] for c in range(n))
            f = [sum(E[c][d]*f[d] for d in range(n)) for c in range(n)]
        assert all(t == 0 for t in f)
        assert total <= 1, (code,p,nu,theta,total)
        # Exact two-edge coefficients and second-order Taylor certificate.
        P1 = sum(nu[s]*T[s] for s in nu)
        M1 = sum(nu[s]*L[s] for s in nu)
        P2=M2=Q(0)
        for c,d,e in product(range(n),repeat=3):
            s,t=j[c]+i[d],j[d]+i[e]
            if s in nu and t in nu:
                beta=w[c]*w[d]*w[e]*nu[s]*nu[t]/(q*q*p**(s+t))
                P2 += beta
                M2 += beta*(b[c]+b[d]+b[e]-2)
        B2=sum(ww*comb(bb,2) for ww,bb in zip(w,b))
        B3=sum(ww*comb(bb,3) for ww,bb in zip(w,b))
        assert delta >= theta*(P1-B)+theta**2*(B2-M1+P2)-theta**3*(B3+M2)
        chains += 1
        # All-gap subset deletion, including gaps that occur internally.
        S=set(rng.sample(range(2*K+1),min(3,2*K+1)))
        u=sum(q*p**s for s in S)
        assert 0 < u < 1
        good=[c for c,word in enumerate(code) if not S.intersection(map(len,word.split('b')[1:-1]))]
        zz={c:w[c]/(1-u)**b[c] for c in good}
        H=sum(zz.values())
        M=sum(zz[c]*zz[d] for c in good for d in good if j[c]+i[d] in S)
        assert H <= 1+M
        # The exact high-only, no-internal subset simplification.
        S=set(hi)
        u=sum(q*p**s for s in S)
        M=sum(w[c]*w[d]/(1-u)**(b[c]+b[d]) for c in range(n) for d in range(n) if j[c]+i[d] in S)
        assert delta >= u*B-M
        Tbar=sum(q*p**s*T[s] for s in S)/u
        assert delta >= u*B-u*Tbar/(1-u)**(2*K)
        deletions += 1
    return atoms,surplus,chains,deletions


def separation(K):
    p=Q(2,3);q=1-p;c=3;L=K-c-1;m=L//2
    code=['a'*i+'b' if i<=m else 'b'+'a'*i for i in range(1,L+1)]
    code+=['b'*j+'a' for j in range(1,K)]
    K0,w,b,i,j,F,B,T,M=stats(code,p)
    assert K0==K and 1-F==p**(K-c)+q**K
    u=p**K
    H=sum(ww/(1-u)**bb for ww,bb in zip(w,b))
    assert H<=1  # Dominates every high-gap deletion matrix row sum.
    e=T[K]-B
    assert T[K]>=q*(m-c)
    assert e>0 and e*e>4*M[K]*(1-F), (K,e,M[K],1-F)
    assert not ud(code)
    return len(code),str(F),str(T[K]),str(B)


def main():
    rng=Random(7604203)
    pool=[''.join(x) for k in range(1,5) for x in product('ab',repeat=k) if 'b' in x]
    candidates=[]
    for n in range(1,4):
        candidates.extend(combinations(pool[:11],n))
    for _ in range(1000):
        n=rng.randint(2,7)
        candidates.append(tuple(rng.sample(pool,n)))
    counts=[0,0,0,0,0]
    for code in candidates:
        if not ud(code):
            continue
        for p in (Q(1,3),Q(2,3),Q(3,4)):
            result=check(code,p,rng)
            counts[0]+=1
            for k,v in enumerate(result,1):
                counts[k]+=v
    print('UD code/bias pairs, atomic tests, positive-surplus tests, chain tests, deletion tests:',counts)
    for K in (30,40,60,100):
        print('strict high-deletion separation',K,separation(K))


if __name__=='__main__':
    main()
