#!/usr/bin/env python3
"""Exact finite proof certificate for the index-19 self-inclusive clique theorem."""
from math import gcd
from itertools import combinations
from collections import Counter

def cd(p,x,y):
    return min(p,x+y-1) if x and y else 0
def ceil(x,y):
    return (x+y-1)//y

def profiles():
    for n in range(19,180):
        if gcd(n,255255)!=1 or n%4==0:
            continue
        divs=[j for j in range(1,n) if n%j==0]
        for c in range(1,n):
            for b in range(1,(n+3-4*c)//2+1):
                hi=min(n-2*c+1,max(209*b*c//(12*n),209*b*(c-1)//(12*n-57)))
                if hi<2*b+c-1:
                    continue
                L=min(n//2+2*b-1 if 2*k==n else
                      (2*ceil(b,j)-1)*j+(ceil(b,k)+ceil(c,k)-1)*k
                      for j in divs for k in divs if gcd(j,k)==1 and
                      2*j!=n and (2*k!=n or j==1))
                lo=max(2*b+c-1,min(b+2*c+int(b>=4),L))
                if lo<=hi:
                    yield n,b,c,lo,hi,n+3-2*b-4*c

def parity(n,b,c,hi):
    p=n//2
    for b0 in range(b+1):
        for c0 in range(c+1):
            b1,c1=b-b0,c-c0
            a0,a1=b0+c0,b1+c1
            if max(a0,a1)>p:
                continue
            d0=max(cd(p,c0,c0),cd(p,c1,c1)); d1=cd(p,c0,c1)
            e0=max(cd(p,c0,b0),cd(p,c1,b1)); e1=max(cd(p,c0,b1),cd(p,c1,b0))
            s0=max(cd(p,a0,b0),cd(p,a1,b1)); s1=max(cd(p,a0,b1),cd(p,a1,b0))
            if d0+2*e0<=p and d1+2*e1<=p and s0+d0<=p and s1+d1<=p and s0+s1<=hi and e0+e1<=b+c-1:
                yield b0,b1,c0,c1,s0,s1

def mask(v,n):
    return sum(1<<x for x in {t%n for t in v})
def rotate(a,k,n):
    return ((a<<k)|(a>>(n-k)))&((1<<n)-1)
def add(a,b,n):
    c=0
    while a:
        bit=a&-a
        a-=bit
        c|=rotate(b,bit.bit_length()-1,n)
    return c
def ap(n,i,b):
    return mask(range(i,i+b),n)
def good(n,B,C,lo,hi):
    if B&C:
        return False
    S=add(B,B|C,n)
    return lo<=S.bit_count()<=hi and not (S&add(C,C,n))
def prod(A,B,p):
    return add(A[0],B[0],p)|add(A[1],B[1],p),add(A[0],B[1],p)|add(A[1],B[0],p)

def main():
    rs=list(profiles())
    assert len(rs)==42
    assert Counter((n%2,z) for n,b,c,lo,hi,z in rs)=={(1,0):33,(0,1):8,(1,2):1}
    witnesses=[]; splits=[]
    for n,b,c,lo,hi,z in rs:
        if n%2 and z==0:
            assert b>=2 and c>=2 and b+c-1<=n-2
            C=ap(n,0,c)
            for i in range(n):
                B=ap(n,i,b)
                if good(n,B,C,lo,hi):
                    witnesses.append((n,b,c,i,add(B,B|C,n).bit_count()))
        elif n%2:
            assert (n,b,c,lo,hi,z)==(19,4,3,11,11,2)
            assert all(not good(n,mask(B,n),ap(n,0,c),lo,hi)
                       for B in combinations(range(c,n),b))
        else:
            p=n//2
            for b0,b1,c0,c1,s0,s1 in parity(n,b,c,hi):
                splits.append((n,b0,b1,c0,c1))
                assert b0==b1 and abs(c0-c1)<=1
                if c0!=c1:
                    assert s0+s1==hi and s0==2*b0+max(c0,c1)-1 and s0<=p-2
                    continue
                assert p>=2*(b0+c0-1)-1 and min(b0,c0)>=2
                for x in range(p):
                    C=(ap(p,0,c0),ap(p,x,c1)); D=prod(C,C,p)
                    for y in range(p):
                        for zz in {(y+x)%p,(y-x)%p}:
                            B=(ap(p,y,b0),ap(p,zz,b1))
                            if B[0]&C[0] or B[1]&C[1]:
                                continue
                            S=prod(B,(B[0]|C[0],B[1]|C[1]),p)
                            assert S[0]&D[0] or S[1]&D[1] or not lo<=S[0].bit_count()+S[1].bit_count()<=hi
    assert splits==[(38,4,4,3,3),(46,5,5,3,4),(46,5,5,4,3),
                    (58,6,6,4,5),(58,6,6,5,4),(62,6,6,5,5),
                    (74,7,7,6,6),(82,8,8,6,7),(82,8,8,7,6),
                    (86,8,8,7,7),(94,9,9,7,8),(94,9,9,8,7)]
    assert witnesses==[(19,3,4,7,11),(19,3,4,13,11)]
    print("PASS profiles",len(rs),"parity splits",len(splits),"witnesses",witnesses)

if __name__=="__main__":
    main()
