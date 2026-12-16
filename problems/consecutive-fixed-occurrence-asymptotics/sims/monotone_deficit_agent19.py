#!/usr/bin/env python3
"""Exact integer recurrence and monotone near-maximal saddle diagnostics.
Uses mpmath only for numerical saddle evaluation; coefficients are exact.
"""
from math import comb, factorial
import mpmath as mp


def blocks(q,N,M):
    """Integer EGF block coefficients B_L(y), truncated at degree M."""
    ds=[[1]+[0]*M]
    for j in range(1,N-q):
        a=[0]*(M+1)
        for h in range(1,min(q,j)+1):
            prev=ds[j-h]
            for k in range(M-h+2):
                a[k+h-1] += prev[k]
                if k+h<=M: a[k+h] -= prev[k]
        ds.append(a)
    bs=[[] for _ in range(N+1)]
    bs[1]=[(1,1)]
    for L in range(q+1,N+1):
        a=ds[L-q-1]
        bs[L]=[(k,a[k-q]-(a[k-q-1] if k>q else 0)) for k in range(q,M+1)
               if a[k-q]-(a[k-q-1] if k>q else 0)]
    return bs


def exact(q,targets):
    N=max(n for n,m in targets); M=max(m for n,m in targets)
    bs=blocks(q,N,M)
    P=[[1]+[0]*M]
    for n in range(1,N+1):
        a=[0]*(M+1)
        for L in range(1,n+1):
            prev=P[n-L]; c=comb(n,L)
            if not bs[L]: continue
            terms=[(j,k) for j,k in enumerate(prev) if k]
            for i,b in bs[L]:
                if i>M: continue
                b*=c
                for j,k in terms:
                    if i+j>M: break
                    a[i+j]+=b*k
        assert all(v>=0 for v in a)
        P.append(a)
    return [P[n][m] for n,m in targets]


def B(q,y,v):
    # Sum exact scalar d_j(y) recurrence; numerical part only.
    d=[mp.mpf(1)]
    fac=(1-y)
    for j in range(1,180):
        d.append(fac*mp.fsum(y**(h-1)*d[j-h] for h in range(1,min(j,q)+1)))
    terms=[d[j]*v**(q+1+j)/factorial(q+1+j) for j in range(len(d))]
    assert abs(terms[-1]) < mp.mpf('1e-45') * max(1,abs(mp.fsum(terms)))
    return y*v+y**q*fac*mp.fsum(terms)


def R(q,y):
    L=-q*mp.log(y)
    return mp.findroot(lambda v:B(q,y,v)-1,(L*.99,L*1.01))


def saddle(q,n,m):
    def loglam(a):
        return -mp.log(R(q,mp.exp(a)))
    rho=mp.mpf(m)/n
    a0=-1/rho
    a=mp.findroot(lambda a:mp.diff(loglam,a)-rho,(a0-.05,a0+.05))
    y=mp.exp(a); r=R(q,y)
    variance=mp.diff(loglam,a,2)
    amp=1/(r*mp.diff(lambda v:B(q,y,v),r))
    base=factorial(n)*r**(-n)*y**(-m)*amp/mp.sqrt(2*mp.pi*n*variance)
    nu=n*y; e=m%q
    residue=mp.exp(-nu)*mp.fsum(nu**(e+q*j)/factorial(e+q*j) for j in range(100))
    k=m//q
    run=comb(k+e,e)*(factorial(n)//factorial(n-e))*k**(n-e)
    return nu,base,base*q*residue,run


def brute(q,N):
    from itertools import permutations
    from collections import Counter
    targets=[(n,m) for n in range(1,N+1) for m in range(1,n+1)]
    xs=exact(q,targets); cs={}
    for n in range(1,N+1):
        cnt=Counter()
        for p in permutations(range(n)):
            runs=[1]
            for a,b in zip(p,p[1:]):
                if a<b:runs[-1]+=1
                else:runs.append(1)
            cnt[sum(min(l,q) for l in runs)] += 1
        cs[n]=cnt
    assert xs==[cs[n][m] for n,m in targets]
    return len(xs)


def main():
    mp.mp.dps=55
    print('Exact small brute profile checks:',sum(brute(q,8) for q in (2,3,4)))
    cases={2:[(80,16),(80,17),(80,20),(120,23),(120,24),(120,30),(180,32),(180,33),(180,42)],
           3:[(80,15),(80,16),(80,17),(120,24),(120,25),(120,26),(180,33),(180,34),(180,35),(180,42)]}
    print('q n m nu exact/one-saddle exact/residue-saddle exact/run-equivalent')
    for q,targets in cases.items():
        vals=exact(q,targets)
        for (n,m),G in zip(targets,vals):
            assert G>0
            nu,one,multi,run=saddle(q,n,m)
            print(q,n,m,*[mp.nstr(v,10) for v in (nu,mp.mpf(G)/one,mp.mpf(G)/multi,mp.mpf(G)/run)],flush=True)


if __name__=='__main__':
    main()
