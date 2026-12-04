#!/usr/bin/env python3
"""Exact replay of five new residual systems. No third-party dependencies."""
from math import gcd,lcm
from itertools import combinations

# Original labels (C,a,b,c,u,v), then selected insider index (0-based).
CASES=[((14281,120,2380,1426,21,51),1),
       ((14281,120,2380,3565,21,51),1),
       ((14281,141,303,2380,40,21),2),
       ((14281,141,303,2380,40,42),2),
       ((14311,54,2385,4767,10,106),1)]

def coeff(den,num,D):
    p=[0]*(D+1);p[0]=1
    for d in den:
        for k in range(d,D+1): p[k]+=p[k-d]
    for t in num:
        for k in range(D,t-1,-1): p[k]-=p[k-t]
    return p

def check(row,selected):
    C,a,b,c,u,v=row;M=C-1;X=C-u;Y=C-v
    w0=[a,b,c,u,v];N0=[C-h for h in w0]+[M]
    assert all(1<h and 2*h<C for h in w0)
    assert M%u==M%v==0 and X%u and X%v
    assert all(g%h for h in w0 for g in [C-a,C-b,C-c,Y])
    for e in range(1,max(w0)+1):
        n=sum(h%e==0 for h in [1]+w0)
        if n: assert n<=sum(t%e==0 for t in N0)
    S=[bytearray(2*C+1) for _ in range(32)];S[0][0]=1
    for m in range(1,32):
        bit=m&-m;h=w0[bit.bit_length()-1];S[m][:]=S[m^bit]
        for t in range(h,2*C+1): S[m][t]|=S[m][t-h]
    def rep(m,ns): return sum(S[m][t] for t in ns)
    assert all(rep(m,N0)>=2 for m in range(1,32) if m.bit_count()==2)
    assert S[7][X] and S[7][M] and rep(7,N0)==2
    assert all(rep(m,N0)>=3 for m in [19,21,22])
    # The preceding double-insider theorem fails either primitivity or its X-pair hypothesis.
    if gcd(a,b,c)==1:
        assert X%a==X%b==0 and M%c==0 and not S[20][X]
    i=w0[selected]
    assert M%i==0 and X%i
    rest=[p for p in range(3) if p!=selected]
    kidx=next(p for p in rest if X%w0[p]==0)
    jidx=next(p for p in rest if p!=kidx)
    j,k=w0[jidx],w0[kidx];W=C-j;Z=C-k;G=C-i;K=G+Y-1
    assert X%j==0 or M%j==0
    assert rep((1<<jidx)|8,[X,W,Z])>=1
    assert v<u+j+k and S[7][K]
    H=(1<<selected)|8|16
    if gcd(i,u,v)==1:
        assert S[H][K] and rep(H,[X,W,Z])>=1
    else: assert rep(H,[M,W,Z])==3
    if X%j:
        assert S[(1<<jidx)|8|16][K]
    n0=[X,M,W,Z,K];n1=[X,M,W,Z,M-i,M-v]
    checks=0
    for ns in [n0,n1]:
        for m in range(1,32):
            assert rep(m,ns)>=m.bit_count(),(row,m,ns)
            checks+=1
    den=[1]+w0;degree=sum(N0)-sum(den)
    p,p0,p1=coeff(den,N0,degree),coeff(w0,n0,degree),coeff(den,n1,degree)
    assert min(p)>=0 and min(p0)>=0 and min(p1)>=0
    assert all(p[t]==p0[t]+(p1[t-1] if t else 0) for t in range(degree+1))
    return gcd(a,b,c),checks,degree+1

if __name__=='__main__':
    g=[];checks=degrees=0
    for row,i in CASES:
        e,c,d=check(row,i);g.append(e);checks+=c;degrees+=d
    print(f'{len(CASES)} new residual systems, gcds={g}, C2 subsets={checks}, coefficient values={3*degrees}, identities={degrees}: PASS')
