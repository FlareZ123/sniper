#!/usr/bin/env python3
"""Exact replay of the double-insider split (no third-party dependencies).
All rows are labelled (C,a,b,c,u,v), with a,b in the shared target.
The first six are the old residual; the next eighteen are newly sampled
from the focused both-M-only scan 5001..10000, plus one later X example.
"""
from math import gcd, lcm

CASES = [
 (2311,70,231,328,15,6), (2731,70,273,388,15,6),
 (3421,36,190,1625,171,20), (4411,70,441,628,15,6),
 (4551,14,2275,643,50,26), (4621,28,1155,657,22,12),
 (5251,21,1750,748,15,6), (6161,176,385,555,56,10),
 (6469,28,1617,921,22,12), (6721,21,1120,958,15,6),
 (6931,55,1386,626,45,10), (7177,52,897,545,92,24),
 (7657,88,174,3669,319,12), (7855,154,561,711,34,21),
 (8191,63,910,1168,15,6), (8191,70,819,1168,15,6),
 (8401,105,400,1679,6,14), (8401,105,400,1679,6,28),
 (8611,246,1435,209,42,10), (9361,144,585,1039,10,26),
 (9577,36,1197,1061,28,8), (9661,21,3220,1378,15,6),
 (9691,82,236,969,15,10), (9901,275,396,896,45,10),
 (11371,68,334,1895,15,6),
]

def coeff(den,num,D):
    p=[0]*(D+1); p[0]=1
    for d in den:
        for k in range(d,D+1): p[k]+=p[k-d]
    for t in num:
        for k in range(D,t-1,-1): p[k]-=p[k-t]
    return p

def check(row):
    C,a,b,c,u,v=row; M=C-1; X=C-u; Y=C-v; A=C-a; B=C-b; D=C-c
    w=[a,b,c,u,v]; N=[A,B,D,X,Y,M]
    assert all(1<x and 2*x<C for x in w)
    assert M%u==M%v==0 and X%u and X%v
    assert all(g%h for h in w for g in [A,B,D,Y])
    for e in range(1,max(w)+1):
        den_count=sum(h%e==0 for h in [1]+w)
        if den_count: assert den_count<=sum(t%e==0 for t in N)
    S=[bytearray(2*C+1) for _ in range(32)];S[0][0]=1
    for m in range(1,32):
        bit=m&-m; h=w[bit.bit_length()-1];S[m][:]=S[m^bit]
        for k in range(h,2*C+1): S[m][k]|=S[m][k-h]
    def nrep(m,ns): return sum(S[m][t] for t in ns)
    assert all(nrep(m,N)>=2 for m in range(1,32) if m.bit_count()==2)
    assert S[7][X] and S[7][M] and nrep(7,N)==2
    assert gcd(a,b,c)==1
    assert all(nrep(m,N)>=3 for m in [19,21,22])
    if M%a==M%b==0 and X%a and X%b and X%c==0:
        branch='M';d=1;mask=31
        assert S[24][X] or S[24][D]
        K=A+B-1
        assert S[11][K]
        for h,m in [(a,25),(b,26)]:
            e=gcd(h,u,v)
            if e==1:
                assert min(lcm(h,u),lcm(h,v),lcm(u,v))<M
            assert S[m][K]
    else:
        branch='X';d=u;mask=23
        assert X%a==X%b==0 and M%c==0 and S[20][X]
        K=A+B-u
    N0=[D,X,Y,M,K];N1=[D,X,Y,M,A-d,B-d]
    checks=0
    for m,ns in [(mask,N0),(31,N1)]:
        for s in range(1,32):
            if s&m==s:
                assert nrep(s,ns)>=s.bit_count(),(row,branch,s,ns)
                checks+=1
    den=[1]+w;den0=den.copy();den0.remove(d)
    deg=sum(N)-sum(den)
    p,p0,p1=(coeff(den,N,deg),coeff(den0,N0,deg),coeff(den,N1,deg))
    assert min(p)>=0 and min(p0)>=0 and min(p1)>=0
    assert all(p[t]==p0[t]+(p1[t-d] if t>=d else 0) for t in range(deg+1))
    return branch,checks,deg+1

if __name__=='__main__':
    totals={'M':0,'X':0};checks=degrees=0
    for row in CASES:
        b,c,d=check(row);totals[b]+=1;checks+=c;degrees+=d
    print(f'{len(CASES)} exact systems: {totals}; C2 subsets={checks}; '
          f'coefficient comparisons={3*degrees}; identities={degrees}; PASS')
