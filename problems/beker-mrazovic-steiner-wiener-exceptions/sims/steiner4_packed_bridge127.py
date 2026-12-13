#!/usr/bin/env python3
"""Finite packed-caterpillar bridge between path-subset intervals and n=2048."""
from collections import Counter
from math import comb

ORDERS = (350,400,512,640,1024)
EXPECTED = (
    (5609135051,10135002586,349),
    (9166971077,30443433484,399),
    (22690501041,212813243574,511),
    (52596994347,868533694417,639),
    (299182247827,15030746775452,1023),
)

def surplus(n,a):
    p=(a-1)*(n-a-1)*(2*n*n-10*n+12-a*(n-a))
    assert p % 12 == 0
    return p//12

def switch(r,ell):
    """Signed coefficient polynomial, retaining only uncancelled terms."""
    P={0:1}
    for i in range(r):
        d=1<<((ell+i)//r)
        Q=Counter()
        for a,b in P.items():
            Q[a]-=b
            Q[a+d]+=b
        P={a:b for a,b in Q.items() if b}
    E,O=Counter(),Counter()
    for a,b in P.items():
        (E if (-1)**r*b>0 else O)[a+1]=abs(b)
    assert sum(E.values())==sum(O.values())
    assert sum(a*m for a,m in E.items())==sum(a*m for a,m in O.items())
    return E,O

def packing_cost(c,n):
    assert all(1<=a<=n//2 or m==0 for a,m in c.items())
    h=cost=0
    for a in range(n//2,1,-1):
        if c[a]>h:
            cost+=a*(c[a]-h)
            h=c[a]
    return cost

def interval(n):
    c=Counter(); b=(n-1)*comb(n-1,3)
    def add(r,ell,copies=1):
        nonlocal b
        E,O=switch(r,ell)
        assert all(1<=a<=n//2 for a in E.keys()|O.keys())
        be=sum(surplus(n,a)*m for a,m in E.items())
        w=sum(surplus(n,a)*m for a,m in O.items())-be
        assert w>0
        b+=copies*be
        for a,m in (E|O).items():
            if a>1:c[a]+=copies*m
        return w
    q=n-5;W=ell=0
    while W<2*q-1:
        w=add(4,ell)
        assert w==2**(ell+1) and w<=W+2
        W+=w;ell+=1
    assert q%2==1 and q<=W
    assert add(3,0,2)==q
    L=W-q
    assert q<=L+1
    L+=q
    ell=1
    while L<comb(n-3,2)-1:
        w=add(3,ell);assert w<=L+1
        L+=w;ell+=1
    ell=0
    while L<surplus(n,2)-1:
        w=add(2,ell);assert w<=L+1
        L+=w;ell+=1
    cost=packing_cost(c,n)
    assert cost<=n-1
    def fill_free():
        nonlocal L
        h=0;free=[]
        for a in range(n//2,1,-1):
            h=max(h,c[a])
            if c[a]<h:free.append((a,h-c[a]))
        for a,m in reversed(free):
            w=surplus(n,a)
            if w>L+1:break
            assert w>0
            L+=m*w;c[a]+=m
        assert packing_cost(c,n)==cost
    fill_free()
    while cost<n-1:
        found=False
        for a in range(n//2,1,-1):
            w=surplus(n,a)
            if not 1<=w<=L+1:continue
            c[a]+=1
            newcost=packing_cost(c,n)
            if cost<newcost<=n-1:
                L+=w;cost=newcost;found=True
                fill_free();break
            c[a]-=1
        if not found:break
    assert packing_cost(c,n)==cost<=n-1
    return b+q,b+q+L,cost

def main():
    prev=(377078051,7681373020)
    for n,expected in zip(ORDERS,EXPECTED):
        cur=interval(n)
        assert cur==expected,(n,cur)
        assert cur[0]<=prev[1]+1 and prev[0]<=cur[1]+1
        print(n,*cur)
        prev=cur
    assert 4589398615207<=prev[1]+1
    print('packed bridge complete')

if __name__=='__main__':main()
