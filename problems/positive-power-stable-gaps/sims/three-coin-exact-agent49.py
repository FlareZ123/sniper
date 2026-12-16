#!/usr/bin/env python3
"""Small exact certificate for the Agent 49 three-coin proof; no DP."""
from math import gcd

def check(k, D, a, b, m, primes, J, expected):
    P = lambda z: z**k - 1
    F = a*b-a-b
    X = sum((p-1)*P(5 if k==11 else p) for p in primes)
    assert gcd(a,b)==1 and P(2)==D*a and P(3)==D*b and P(4)==D*m*a
    def in_H(u):
        c = (u*pow(b,-1,a)) % a
        return u>=b*c
    # Canonical representatives and carries.
    ws=[0]
    for p in primes:
        base = 5 if k==11 else p
        ws=[w+j*P(base) for w in ws for j in range(p)]
        assert (p*P(base))%D==0 and in_H(p*P(base)//D)
    assert len(ws)==D and len({w%D for w in ws})==D and max(ws)==X
    assert sum(p-1 for p in primes)==22
    rep={w%D:w for w in ws}
    z=2
    while P(z)<=X+D*F:
        assert in_H((P(z)-rep[P(z)%D])//D)
        z+=1
    # Finite residue bounds and exact interval-extension certificate.
    def C(J):
        return max(min(a*j-b*j//m+v-b*j%m
                       for j in range(J+1) if b*j%m<=v) for v in range(m))
    L=b*(a*J+a-1)
    assert L>F and P(6)%D==0
    R0=L+P(6)//D-1
    qmax=R0//(a*m)
    if k==11:
        assert (m,b//m,b%m,qmax)==(2049,3,1555,97)
        assert a-1+2+m-1==2138
        assert a-1+qmax+max(1554,a-3+(m-1-1555))<2138
        ustar=b*88+a*6146
        s=X+D*ustar
        assert s==1102388438 and s<min(P(7),23*P(5))
        assert [P(z)%23 for z in range(2,7)]==[0,0,0,21,0]
        assert s-22*P(5)<P(6)
        assert ustar//b==159 and (ustar*pow(b,-1,a))%a==88
        assert ustar-b*88==a*6146 and divmod(6146,m)==(2,2048)
        assert 22+88+2+2048==2160
        maximum=2160
    else:
        assert (m,qmax,C(7))==(4097,135,645)
        assert max(b*j//m for j in range(8))<=1
        assert a-1+2*a+b-1==1193
        assert a-1+3*a+(m-1-3*b)<1193
        assert a-1+qmax+C(7)<1193
        ustar=b*8+a*3503
        s=X+D*ustar
        assert s==279661064351761 and s<min(P(16),13*P(13))
        rem=s-12*P(13)
        assert rem<min(P(14),7*P(7))
        rem-=6*P(7)
        assert rem<min(P(10),5*P(5))
        rem-=4*P(5)
        assert rem==D*ustar==18596305 and rem<P(5)
        counts=[j for j in range(ustar//b+1) if (ustar-j*b)%a==0]
        assert counts==[8,17,26]
        units=[(ustar-j*b)//a for j in counts]
        assert units==[3503,2335,1167] and max(units)<m
        assert min(j+t for j,t in zip(counts,units))+22==1215
        maximum=1215
    B=a-1+qmax+C(J)
    R=R0
    A=X+D*L
    n=0
    while D*R-A+1<(16*k)**k:
        z=2
        chosen=None
        while P(z)<=D*(R-L+1):
            if P(z)%D==0:
                chosen=z
            z+=1
        assert chosen is not None
        R+=P(chosen)//D
        n+=1
    assert (C(J),L,R0,B,n,R,A)==expected
    assert 2*k*k**220>(446*k**6+1)*(k-1)**220
    assert D*R-A+1>=301
    assert B+n+22+300<maximum
    print(k, "PASS exact", maximum, "unique offset", s,
          "C_J",C(J),"extensions",n,"global high bound",B+n+22+300)

check(11,23,89,7702,2049,[23],2,
      (1060,2048732,17822516,1245,125,257120831496304026087374,1121339564))
check(12,455,9,1168,4097,[5,7,13],21,
      (609,230096,5014232,752,130,5541289530167775961992233,279661150449136))
