#!/usr/bin/env python3
"""Replay 24 finite binary witnesses. Python standard library only."""
from itertools import combinations

CERT = """
7 131 1 14 2 56 0 17 1 124
9 515 1 62 165 259 131 384 3 0
11 2053 1 245 656 1031 640 2002 1 0
13 8219 1 1887 7701 3865 0 3584 1209 6246
15 32771 1 4502 11519 27852 0 6144 25114 2514
17 131081 1 86388 73223 50826 0 65536 86091 58321
19 524327 1 121913 205032 458585 0 393216 394900 380439
21 2097157 1 1881507 1568267 62119 0 131072 232264 61409
23 8388641 1 814906 3444512 2510324 0 4194304 6072833 1739072
25 33554441 1 6572108 3633571 1375103 0 8388608 31260673 32061281
27 134217767 1 19484022 31548059 61279723 0 67108864 7602176 114162288
29 536870917 1 163018865 393716329 196626426 0 134217728 318701568 394491392
31 2147483657 1 954177448 365057472 207788538 0 33554432 516440065 682989697
33 8589934667 1 8072740376 4274206197 5803589431 0 1073741824 7631536128 5024659584
35 34359738373 1 24169208621 28675066391 11598516916 0 17179869184 9663676416 21541863424
37 137438953535 1 115958037142 24874242355 111241001811 0 103079215104 33839644672 89492324352
39 549755813905 1 58276557801 423530716691 209299743331 0 206158430208 272864641024 118801129472
41 2199023255561 1 1263045685830 298081637038 1264209241280 0 549755813888 752693018624 1515537956865
43 8796093022297 1 4048510420606 594274876214 3896967325155 0 6597069766656 1958639304704 4212904689664
45 35184372088859 1 25422425792318 15888448666332 15959660551922 0 26388279066624 34789235097600 3926881730560
47 140737488355361 1 88290260418200 68034131662283 48796877018385 0 70368744177664 100880191848449 21974759768065
49 562949953421425 1 37336182999648 140195189784672 272717211602810 0 281474976710656 10582799417344 164618915807232
51 2251799813685323 1 1857420622657113 1343507742314395 2202253863072984 0 1125899906842624 1899131459076096 215983369224192
53 9007199254741063 1 6145123732278795 8013450925812229 5823945164307534 0 1125899906842624 1508529953308672 5995977349529600
"""

def mod(a,b):
    while a and a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def gcd(a,b):
    while b:
        a,b=b,mod(a,b)
    return a

def mul(a,b,f,m):
    r=0
    while b:
        if b&1:r^=a
        b>>=1
        a<<=1
        if a>>m:a^=f
    return r

def powr(a,e,f,m):
    r=1
    while e:
        if e&1:r=mul(r,a,f,m)
        a=mul(a,a,f,m)
        e>>=1
    return r

def irreducible(f,m):
    if f.bit_length()!=m+1 or not f&1:return False
    # Every reducible degree-m polynomial has an irreducible factor of degree <=m//2.
    # An irreducible factor of degree i divides T^(2^i)-T.
    a=2
    for i in range(1,m+1):
        a=mul(a,a,f,m)
        if i<=m//2 and gcd(a^2,f)!=1:return False
    return a==2

def lin(A,u):
    x=0
    for i in range(4):
        if u>>i&1:x^=A[i]
    return x

def verify(m,f,Y,L):
    assert irreducible(f,m),(m,"reducible")
    assert all(0<=a<1<<m for a in Y+L)
    M=lambda a,b:mul(a,b,f,m)
    I=lambda a:powr(a,(1<<m)-2,f,m)
    def tr(a):
        s=a
        for _ in range(m-1):
            a=M(a,a)
            s^=a
        assert s in (0,1)
        return s
    ys=[lin(Y,u) for u in range(16)]
    assert len(set(ys))==16
    planes={tuple(sorted((u,v,u^v))) for u,v in combinations(range(1,16),2)}
    assert len(planes)==35
    for u,v,w in sorted(planes):
        a=M(ys[v],I(ys[u]))
        a2=M(a,a)
        den=a2^a
        assert den and M(den,I(den))==1
        b=M(M(a,lin(L,u))^lin(L,v),I(den))
        assert tr(b) or tr(M(a2,b)),(m,u,v)
    return len(planes)

def main():
    rows=[list(map(int,l.split())) for l in CERT.strip().splitlines()]
    assert [r[0] for r in rows]==list(range(7,54,2))
    for m,f,*b in rows:
        assert len(b)==8
        print(m,verify(m,f,b[:4],b[4:]),"planes checked")
    # Also verify the particular witness used in the original proof text.
    verify(7,131,[1,14,2,56],[109,57,1,0])
    print("All 24 odd degrees 7..53 and the original m=7 seed verified.")

if __name__=="__main__":
    main()
