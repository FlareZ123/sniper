#!/usr/bin/env python3
"""Exact diagnostics for width-five, rank-two phase balancing.
Independent direct Q enumeration vs analytic interval collision certificate.
Only standard library; optional exhaustive N<=5 and seeded N<=13 tests.
"""
from collections import Counter
from fractions import Fraction
from itertools import product, combinations_with_replacement
import random


def mul(A,B):
    out=Counter()
    for i,x in A.items():
        for j,y in B.items():
            out[i+j]+=x*y
    return +out if all(x>=0 for x in out.values()) else {i:x for i,x in out.items() if x}


def q(N,A):
    A=sorted(a for a in A if a)
    c=sum(N-a for a in A); out=Counter({c:1})
    for a in A:
        out[c+a]-=1
        c+=2*a-N
        out[c]+=1
    return dict(out)


def calc(N,types):
    out=Counter()
    Q={A:q(N,A) for p in range(4) for A in combinations_with_replacement(range(1,N),p)}
    for a in product(range(N),repeat=3):
        X=[];Y=[]
        for t,b in zip(types,a):
            if b: (Y if t>>(b-1)&1 else X).append(b)
        out.update(mul(Q[tuple(sorted(X))],Q[tuple(sorted(Y))]))
    return out


def coeffs(N,R):
    # W_R expressed directly as signed interval rank-one coefficients.
    out=Counter()
    for a in range(1,N):
        for b in range(a,N):
            l=b-a+1;j=R-N-l+1
            if j<0: continue
            if j>=N:
                out[a,b]+=2*N;continue
            low=max(0,min(b,j)-a+1)
            high=max(0,b-max(a,N-j)+1)
            out[a,b]+=2*(1+2*j)-low-high
            if 0<low<l:
                out[a,a+low-1]-=l-low
                out[a+low,b]+=low
            if 0<high<l:
                out[b-high+1,b]-=l-high
                out[a,b-high]+=high
    return out


def marginal_direct(N,R,a,b):
    out=Fraction(0)
    for r in range(1,min(a,b)+1):
      for s in range(max(a,b),N):
        l=s-r+1;j=R-N-l+1
        if j<0: continue
        S=1+2*j if j<N else N
        for c in range(r,s+1):
            med=sorted((a,b,c))[1]
            out+=Fraction(2*S,l)-(int(med<=j)+int(med>=N-j) if j<N else 0)
    return out


def triple_count(types,I):
    a,b=I;mask=((1<<(b-a+1))-1)<<(a-1);l=b-a+1
    cnt=[(t&mask).bit_count() for t in types]
    return cnt[0]*cnt[1]*cnt[2]+(l-cnt[0])*(l-cnt[1])*(l-cnt[2])


def direct_gap(N,types,bal,CR):
    D=bal.copy();D.subtract(calc(N,types))
    # Coefficients of Delta/(1-z)^3.
    g=[]; u=v=w=0
    for R in range(3*N+3):
        u+=D[R];v+=u;w+=v;g.append(w)
    for R,c in enumerate(CR):
        exact=sum(Fraction(x*triple_count(types,I),I[1]-I[0]+1) for I,x in c.items() if x)
        assert exact==g[R],(N,types,R,exact,g[R])
        assert g[R]>=0
    J=[I for I in CR[-1] if triple_count(types,I)]
    start=min((N+b-a for a,b in J),default=10**9)
    assert all((val>0)==(R>=start) for R,val in enumerate(g)),(N,types,start,g)


def main():
    rng=random.Random(5103);mats=entries=models=0
    for N in range(2,31):
        CR=[coeffs(N,R) for R in range(3*N+3)]
        for R,c in enumerate(CR):
            for a in range(1,N):
                for b in range(a,N):
                    assert (c[a,b]>0)==(R>=N+b-a),(N,R,a,b,c[a,b]);mats+=1
            # Independent median marginal, all entries for small N, sampled otherwise.
            ab=list(product(range(1,N),repeat=2)) if N<=7 else [(rng.randrange(1,N),rng.randrange(1,N)) for _ in range(3)]
            for a,b in ab:
                v=sum(x for (r,s),x in c.items() if r<=a<=s and r<=b<=s)
                assert v==marginal_direct(N,R,a,b);entries+=1
        if N<=13:
            lim=1<<(N-1)
            bal=calc(N,(0,0,lim-1))
            cases=list(combinations_with_replacement(range(lim),3)) if N<=5 else [tuple(rng.randrange(lim) for _ in range(40))[:3] for _ in range(40)]
            for types in cases:
                direct_gap(N,types,bal,CR);models+=1
    print(f'PASS {mats} interval signs, {entries} direct marginal checks, {models} phase models')

if __name__=='__main__':main()
