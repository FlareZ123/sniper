"""Exact verification of the Gray-code six-tag lift, Agent 11, 2026-12-04."""
from itertools import combinations

def gray(i):
    return i ^ (i >> 1)

def ports(x, m):
    p = (x & -x).bit_length() - 1 if x else m
    a = (x >> 1).bit_count() % 2
    b = 2 if p >= m-1 else (3*(p%2)+(x>>(p+2)).bit_count())%6
    codes = [(1<<i)|(1<<j) for i,j in combinations(range(4),2)]
    return 15*a, codes[b]

def cycle(m):
    out=[]
    for i in range(1<<m):
        x=gray(i)
        a,b=ports(x,m)
        l=1<<(4+x.bit_count()%2)
        u=a^((a^b)&-(a^b))
        fiber=(a,a|l,u|l,b|l,b)
        if i%2==0:
            fiber=fiber[::-1]
        out.extend((x<<6)|t for t in fiber)
    return out

def verify(vertices,n):
    S=set(vertices)
    assert len(S)==len(vertices)>3
    assert all(0<=x<1<<n for x in S)
    L=len(vertices)
    for i,x in enumerate(vertices):
        assert {x^(1<<j) for j in range(n)} & S == {vertices[(i-1)%L],vertices[(i+1)%L]}, (n,i,x)
    U=set(S)
    for r in range(n+1):
        if len(U)==1<<n:
            return r
        U |= {x^(1<<j) for x in U for j in range(n)}
    raise AssertionError("uncovered vertices")

if __name__=="__main__":
    square=[0,1,3,2]
    c4=[0,1,3,7,6,14,12,8]
    c5=[0,1,3,7,6,14,10,26,27,25,29,21,20,16]
    assert verify(c4,4)==verify(c5,5)==1
    for n in range(2,18):
        C=square if n<=5 else c4 if n==6 else c5 if n==7 else cycle(n-6)
        radius=verify(C,n)
        assert radius<=3
        print(n,len(C),radius)
