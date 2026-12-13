#!/usr/bin/env python3
"""Finite diagnostics for sharp cyclic-source and improved class-two hosts.

Uses integer arithmetic only.  The proofs in sharp-class-two-hosts-agent40.md
are not inferred from these finite tests.
"""
from itertools import product, combinations
from random import Random
from math import gcd


def mul(x, y, b, n):
    m = 2**b
    u, w = x; v, z = y
    return (tuple((a+c)%m for a,c in zip(u,v)),
            tuple((a+c-u[j]*v[i])%m for (i,j),a,c in zip(combinations(range(n),2),w,z)))


def power(x, k, b, n):
    y = ((0,)*n, (0,)*(n*(n-1)//2))
    while k:
        if k&1: y=mul(y,x,b,n)
        k//=2
        if k: x=mul(x,x,b,n)
    return y


def counts_formula(b,n,e):
    c=n*(n-1)//2
    return [2**(k*(n+c)) if k<b else
            (n+1)*2**((b-1)*n+b*c) if k==b else 2**(b*(n+c))
            for k in range(1,e+1)]


def cyclic_counts():
    checked=0; powers=0
    for b,n in [(1,0),(1,1),(1,2),(1,3),(1,4),(1,5),(2,1),(2,2),(2,3),(3,1),(3,2),(4,2)]:
        c=n*(n-1)//2; m=2**b; e=b+2
        h=list(product(range(m),repeat=n)); w=list(product(range(m),repeat=c))
        zero=((0,)*n,(0,)*c)
        literal=[0]*e
        for x in product(h,w):
            for k in range(1,e+1):
                literal[k-1]+=power(x,2**k,b,n)==zero; powers+=1
        assert literal==counts_formula(b,n,e),(b,n,literal)
        checked+=e
    return checked,powers


def order_mod_two(M):
    v=2%M; o=1
    while v!=1: v=v*2%M; o+=1
    return o


def inverse_min(v,o):
    # t_k=sum_h min(k,h)*n_h; consecutive differences are suffix sums.
    d=[x-y for x,y in zip(v,[0]+v[:-1])]+[0]
    return [(x-y)%o for x,y in zip(d,d[1:])]


def independent_padding():
    rng=Random(4022); tests=0
    for M in [3,5,7,9,15,21,25,27,33,45,63,105]:
        o=order_mod_two(M)
        for e in range(2,7):
            for _ in range(30):
                desired=[rng.randrange(M) for _ in range(e-1)]+[pow(2,rng.randrange(o),M)]
                exps=[0]*e; values=[1]*e
                for b in range(1,e):
                    n=(desired[b-1]-1)%M; c=n*(n-1)//2
                    for k in range(1,e+1):
                        exps[k-1]+=k*(n+c) if k<b else (b-1)*n+b*c if k==b else b*(n+c)
                        if k==b: values[k-1]=values[k-1]*(n+1)%M
                t=next(i for i in range(o) if pow(2,i,M)==desired[-1])
                pad=inverse_min([-a for a in exps[:-1]]+[t-exps[-1]],o)
                actual=[v*pow(2,exps[k-1]+sum(min(k,h)*pad[h-1] for h in range(1,e+1)),M)%M
                        for k,v in enumerate(values,1)]
                assert actual==desired,(M,e,desired,actual,pad)
                tests+=1
    return tests


def sparse_annihilators():
    tests=0
    for p in (2,3,5):
        for h in range(1,5):
            for k in range(1,5):
                l=min(h,k)
                for a in range(h+1):
                    for b in range(k+1):
                        c=max(0,a-h+l,b-k+l)
                        for z in range(p**l):
                            support=(p**(h-l)*z)%p**a==0 and (p**(k-l)*z)%p**b==0
                            assert support==(z%p**c==0)==(p**(l-c)*z%p**l==0)
                            tests+=1
    return tests


def min_valuation(x,p,h):
    if x==0: return h
    a=0
    while x%p==0: x//=p; a+=1
    return a


def same_height_pairs(mat,p,h):
    """Return row pairs F,G whose alternating products sum to mat mod p^h."""
    q=p**h; n=len(mat); M=[r[:] for r in mat]; out=[]
    for _ in range(n//2):
        if not any(x%q for row in M for x in row):break
        v,i,j=min((min_valuation(M[i][j]%q,p,h),i,j) for i in range(n) for j in range(i+1,n) if M[i][j]%q)
        d=p**v; u=(M[i][j]%q)//d; inv=pow(u,-1,q//d)
        # M[i,k]/d = G[k]; M[k,j]/(d*u) = F[k].  This clears both pivot rows.
        F=[((M[k][j]%q)//d)*inv%(q//d) for k in range(n)]
        G=[M[i][k]%q for k in range(n)]
        for a,b in product(range(n),repeat=2):M[a][b]=(M[a][b]-F[a]*G[b]+G[a]*F[b])%q
        assert not any(M[i]) and not any(M[j])
        out.append((F,G))
    assert not any(x for row in M for x in row)
    return out


def hybrid_factorization():
    rng=Random(4056); tests=0; entries=0
    for p in (2,3,5):
        for H in range(1,6):
            for A in range(2,7):
                e=H+1; q=p**e
                for _ in range(20):
                    hs=[h for h in range(1,H+1) for i in range(rng.randrange(A+1))];n=len(hs)
                    M=[[0]*n for _ in hs]
                    for i,j in combinations(range(n),2):
                        l=min(hs[i],hs[j]);M[i][j]=p**(e-l)*rng.randrange(p**l);M[j][i]=(-M[i][j])%q
                    rows=[]
                    for i,h in enumerate(hs):
                        if h==H:continue
                        F=[int(i==j) for j in range(n)];G=[M[i][j]//p**(e-h) if j>i else 0 for j in range(n)]
                        rows.append((h,F,G))
                    top=[i for i,h in enumerate(hs) if h==H]
                    mat=[[M[i][j]//p**(e-H) for j in top] for i in top]
                    for f,g in same_height_pairs(mat,p,H):
                        F=[0]*n;G=[0]*n
                        for i,a,b in zip(top,f,g):F[i]=a;G[i]=b
                        rows.append((H,F,G))
                    assert sum(h==H for h,_,_ in rows)<=A//2
                    for h,F,G in rows:
                        assert sum(k==h for k,_,_ in rows)<=(A//2 if h==H else A)
                        for k,f,g in zip(hs,F,G):
                            assert p**k*f%p**h==0 and p**k*g%p**h==0
                    for i,j in product(range(n),repeat=2):
                        assert sum(p**(e-h)*(F[i]*G[j]-G[i]*F[j]) for h,F,G in rows)%q==M[i][j]
                        entries+=1
                    tests+=1
    return tests,entries


if __name__=='__main__':
    print('cyclic formula entries, direct powers:',cyclic_counts(),flush=True)
    print('independent composite-modulus padding tables:',independent_padding(),flush=True)
    print('sparse pair annihilator tests:',sparse_annihilators(),flush=True)
    print('mixed-height hybrid factors, matrix entries:',hybrid_factorization(),flush=True)
