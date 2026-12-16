#!/usr/bin/env python3
"""Direct finite diagnostics for norm-one graph-orbit criterion (not proof)."""
from itertools import product
import random


def check(e, m, poly, exhaustive=False):
    q, d = 1 << e, 2 * m
    K, Q = 1 << (e*d), q**m
    def mul(a,b):
        c=0
        while b:
            if b&1: c ^= a
            b >>= 1; a <<= 1
            if a&K: a ^= poly
        return c
    def pw(a,n):
        b=1
        while n:
            if n&1: b=mul(b,a)
            n >>= 1; a=mul(a,a)
        return b
    mt=[[mul(a,b) for b in range(K)] for a in range(K)]
    mul=lambda a,b:mt[a][b]
    for a in range(1,K): assert pw(a,K-1)==1
    F=[a for a in range(K) if pw(a,q)==a]
    L=[a for a in range(K) if pw(a,Q)==a]
    U=[a for a in range(1,K) if pw(a,Q+1)==1]
    assert (len(F),len(L),len(U))==(q,Q,Q+1)
    def lincomb(v,c):
        z=0
        for x,y in zip(v,c): z ^= mul(x,y)
        return z
    def basis(values):
        b=[]; span={0}
        for a in values:
            if a not in span:
                b.append(a); span={x^mul(a,s) for x in span for s in F}
        return b
    kb=basis(range(K)); lb=basis(L)
    assert kb[0]==lb[0]==1 and len(kb)==d and len(lb)==m
    coords={lincomb(kb,c):c for c in product(F,repeat=d)}
    assert len(coords)==K
    u=kb[-1] # kernel of D; image of E consists of first d-1 coordinates
    def fun(z): return coords[z][-1]
    t0=next(t for t in range(K) if t^pw(t,Q)==1)
    assert {pw(l^1,K-2) for l in U if l!=1}=={t0^a for a in L}
    def bm(cols,x): return lincomb(cols,coords[x])
    def predicted(cols):
        b=bm(cols,u)
        f=lambda t:fun(bm(cols,mul(u,t))^mul(t,b))
        return all(f(t)==0 for t in lb) and f(t0)!=fun(b)
    orbit_tests=[(lam,pw(lam^1,K-2),mul(u,pw(lam^1,K-2))) for lam in U if lam!=1]
    def literal_scalar(cols):
        for lam,inv,v in orbit_tests:
            value=mul(inv,mul(lam,bm(cols,mul(lam,v)))^bm(cols,v))
            if fun(value)==0: return False
        return True
    def rank(cols):
        a=[list(c) for c in cols]; r=0
        for j in range(len(a[0])):
            p=next((i for i in range(r,len(a)) if a[i][j]),None)
            if p is None: continue
            a[r],a[p]=a[p],a[r]
            inv=pw(a[r][j],q-2)
            a[r]=[mul(inv,x) for x in a[r]]
            for i in range(r+1,len(a)):
                c=a[i][j]
                if c: a[i]=[x^mul(c,y) for x,y in zip(a[i],a[r])]
            r+=1
        return r
    def literal_matrix(cols):
        n=2*d-1
        for lam in U:
            if lam==1: continue
            a=[]
            for x in kb[:-1]:
                a.append((0,)*(d-1)+coords[mul(lam^1,x)])
            for w in kb:
                z=coords[mul(lam^1,w)][:-1]
                y=mul(lam,bm(cols,mul(lam,w)))^bm(cols,w)
                a.append(z+coords[y])
            if rank(a)!=n: return False
        return True
    rng=random.Random(93811+e*100+m)
    samples=0; positives=0
    maps=product(range(K),repeat=d) if exhaustive else (tuple(rng.randrange(K) for _ in range(d)) for _ in range(600))
    for cols in maps:
        a=predicted(cols); assert a==literal_scalar(cols)
        if samples<600: assert a==literal_matrix(cols)
        positives+=a; samples+=1
    if exhaustive: assert positives==(q-1)*q**(d*d-m)
    tr=lambda z: sumxor(pw(z,1<<i) for i in range(e*m))
    ns=[pw(a,Q+1) for a in range(K)]
    norms={n:[a for a in range(K) if ns[a]==n] for n in L}
    for n in L:
        for r in L:
            actual={ns[a^b] for a in norms[n] for b in norms[r]}
            if not n or not r: expected={n^r}
            else: expected={n^r}|{n^r^t for t in L if t and tr(mul(mul(n,r),pw(t,2*(Q-2))))==1}
            assert actual==expected,(n,r,actual,expected)
    print(f'PASS q={q} d={d} maps={samples} positives={positives} shell_pairs={Q*Q}',flush=True)


def sumxor(values):
    r=0
    for v in values: r^=v
    return r


if __name__=='__main__':
    check(1,1,0b111,True)
    check(2,1,0b10011,True)
    check(1,2,0b10011,True)
    check(1,3,0b1000011)
    check(2,2,0x11b)
