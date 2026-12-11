#!/usr/bin/env python3
"""Exact diagnostics for the analytic k=p boundary (not a finite cutoff)."""
from itertools import product
from math import gcd


def prime(p):
    return p>=2 and all(p%d for d in range(2,int(p**0.5)+1))


def arithmetic():
    row=ceil=rank=slope=0
    for e in range(3,42,2):
        for d in range(3,42,2):
            for L in range(121):
                for delta in range(min(e-1,L)+1):
                    assert (L+d-1)//d-(L-delta)//d<=(e+3)//3
                    row+=1
    for p in range(5,501,2):
        for e in range(3,p,2):
            assert ((p+e-1)//e)*((e+3)//3)<p
            ceil+=1
    for p in range(3,100,2):
        s=p*(p+1)//2-1
        for a in range(p*p,p*p+100):
            assert s+a//p<a
            rank+=1
    for q in range(3,100,2):
        m=(q-1)//2
        for a in range(1,100):
            p=q*(2*a+1)-2
            for T in range(a*q,p//2+1):
                assert 2*a*m<T
                assert (q-m)*(a+1)<=p-T
                slope+=1
    return row,ceil,rank,slope


def test_group(ds,pmax):
    G=list(product(*(range(d) for d in ds)))
    ids={x:i for i,x in enumerate(G)}
    m=len(G)
    add=[[ids[tuple((a+b)%d for a,b,d in zip(x,y,ds))] for y in G] for x in G]
    mul=[[ids[tuple(i*a%d for a,d in zip(x,ds))] for x in G] for i in range(max(pmax,m)+1)]
    dirs=([0]+[b for b in range(1,m) if gcd(b,m)==b]
          if len(ds)==1 else list(range(m)))
    profiles=div_surv=endpoint_surv=uniform_surv=quotient=0
    for p in range(5,pmax+1,2):
        if not prime(p) or m%p==0:continue
        # All other primes <=p: larger-prime cases are already solved.
        if any(m%q==0 and prime(q) for q in range(p+2,m+1,2)):continue
        for b in dirs:
            D=next(i for i in range(1,m+1) if mul[i][b]==0)
            B={mul[i][b] for i in range(D)}
            S=[[0]*m for _ in range(m)]
            for i in range(1,p):
                for j in range(p-i+1):
                    jb=mul[j][b]
                    for w,iw in enumerate(mul[i]):S[add[iw][jb]][w]+=1
            for t in range(m):
                profiles+=1
                if b and t not in B:
                    e=next(i for i in range(1,m+1) if mul[i][t] in B)
                    W={add[mul[r][t]][u] for r in range(1,e) if gcd(r,e)==1 for u in B}
                    if e>=p:assert 1<=S[t][t]<p
                    else:assert max(S[t][w] for w in W)-min(S[t][w] for w in W)<p
                    quotient+=1
                full=[w for w in range(m) if w not in (0,b)]
                assert any(S[t][w]>0 for w in full)
                if any(S[t][w]%p for w in full):continue
                div_surv+=1
                for T in range(p):
                    good=True
                    for w in full:
                        f0=sum(add[mul[i][w]][mul[T][b]]==t for i in range(1,min(p-1,p-T)+1))
                        L=T if T else p
                        f1=sum(add[mul[i][w]][mul[L-i][b]]==t for i in range(1,min(L,p-1)+1))
                        if f0!=f1 or p*f0!=S[t][w]:good=False;break
                    if not good:continue
                    endpoint_surv+=1
                    R=[[0]*p for _ in range(m)]
                    for i in range(1,p):
                        inv=pow(i,-1,p)
                        for j in range(p-i+1):
                            v=(T-j)*inv%p
                            jb=mul[j][b]
                            for w,iw in enumerate(mul[i]):
                                if add[iw][jb]==t:R[w][v]+=1
                    unif=all(len({R[w][v] for v in range(p) if (v,w) not in ((0,0),(1,b))})==1 for w in range(m))
                    uniform_surv+=unif
                    assert not unif,(ds,p,b,t,T)
    return profiles,quotient,div_surv,endpoint_surv,uniform_surv


if __name__=='__main__':
    print('arithmetic row, ceiling, rank, slope checks:',arithmetic())
    groups=[(m,) for m in range(3,46,2)]+[(3,3),(3,9),(5,5),(3,3,3)]
    totals=[0]*5
    for ds in groups:
        totals=[a+b for a,b in zip(totals,test_group(ds,61))]
    print('groups:',len(groups),'cyclic sizes 3..45 odd; noncyclic:',groups[-4:])
    print('direction-target-prime profiles, quotient checks, divisibility survivors, endpoint survivors, raw survivors:',tuple(totals))
