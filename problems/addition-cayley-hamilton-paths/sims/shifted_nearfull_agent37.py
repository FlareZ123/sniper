#!/usr/bin/env python3
"""One-extra-pair shifted near-full construction, d=1 mod 4 lift."""
from math import gcd
from multiwind_agent37 import components
from nearfull_agent37 import direct


def shifted(n,A,B):
    E=[]
    for arr,s in [((A,2,n-A-2),1),((1,n-1) if B==-1 else (B,2,n-B-2),0)]:
        p=0
        for l in arr:
            assert l>=0
            for i in range(p,p+l//2):E.append(((i-s)%n,(2*p+l-1-i-s)%n))
            p+=l
        assert p==n
    return components(n,E)


def reduced(n,A,B):
    q=A-B-2;assert q>=3 and q%2
    al=(-B-1)%q;be=(al+n+2)%q
    S=(0,1,2)
    ids={(i,j):i if j==0 or i not in S else q+S.index(i) for i in range(q) for j in (0,1)}
    E=[]
    for side,c in enumerate((al,be)):
        for i in range(q):
            k=(c-i)%q
            if i<k:E.append((ids[i,side],ids[k,side]))
    extra=[((0,0),(1,0)),((1,1),(2,1)),((2,0),(0,1))]
    E += [(ids[u],ids[v]) for u,v in extra]
    return components(q+3,E)


def order_test(q,u,t):
    j=[(t+i)*u%q for i in range(3)]
    p=[2*x-1 if 0<x<=q//2 else (2*(q-x) if x else 0) for x in j]
    bits=''.join(str(x%2)for x in p)
    even=((p[0]<p[1])+(p[1]<p[2])+(p[2]<p[0]))==2
    return (bits in ('000','010','011','110'))==even


def unit_witness(q,delta):
    u=pow(delta,-1,q)
    if 3*u<=q or (2*u>q and (3*u<=2*q or 4*u>3*q)):return 0
    if 2*u<=q:return (u-1)//(q-2*u)
    return 1


def witness(m,h):
    """For normalized nontrivial d=5 carry, return (reflected carry, hole t)."""
    h%=m
    if h<=5:return None
    h=min(h,m+5-h)
    q=h-3 if h%2==0 else h-4
    g=gcd(m+1,q)
    if g>3:return None
    if m==11 and h==7:return 9,0
    t=2 if g==3 else unit_witness(q,m+1)
    return h,t


if __name__=='__main__':
    tests=0
    for n in range(6,122,2):
        for A in range(2,n-1,2):
            for B in range(-1,A-4,2):
                assert shifted(n,A,B)==reduced(n,A,B),(n,A,B)
                tests+=1
    print(tests,'three-split contraction comparisons PASS')
    tests=0
    for q in range(3,302,2):
        for delta in range(1,q):
            if gcd(delta,q)!=1:continue
            u=pow(delta,-1,q);t=unit_witness(q,delta)
            assert 0<=t<=(q-3)//2 and order_test(q,u,t),(q,delta,u,t)
            tests+=1
    print(tests,'unit witness comparisons PASS')
    tests=0;directs=0
    for m in range(7,502,2):
        for h in range(6,(m+5)//2+1):
            q=h-3 if h%2==0 else h-4
            z=witness(m,h)
            assert (z is not None)==(gcd(m+1,q)<=3)
            if z is None:continue
            hh,t=z;H=(hh+2*t)%m;A=2*(H//2)-2;B=2*t-1
            assert H>=2 and A-B-2>=3 and shifted(m-1,A,B)==1
            tests+=1
            if m<=101:
                for d in (5,9,13):
                    C=(d-5)//4;actual=(hh+2*C)%m
                    assert direct(m,d,actual,t,C)==1
                    directs+=1
    print(tests,'d=5 sufficient carry certificates,',directs,'direct higher-index lifts PASS')
