#!/usr/bin/env python3
"""Literal checks for the interval first-wrap atom/positive-start formulas."""
from argparse import ArgumentParser
from math import gcd
INF=10**9

def ceil(a,b):return (a+b-1)//b

def check(m,k,u,b):
    s=u*m+b;d=b-k*u;w=m+k;tau=(m-1)//b;L=m-b
    first=d*(tau+1)<=w
    c=m*ceil(m-1,k);X=2*c+2*m
    mem=[False]*(X+1);mem[0]=True
    for x in range(1,X+1):mem[x]=any(mem[x-g] for g in range(m,min(x,m+k)+1))
    assert all(mem[c:]) and not mem[s]
    H=[0]*(X+1);D=[1]*(X+1);lam=[-INF]*(X+1);lam[0]=0
    qi=[ceil(B+d*((m-1-B)//b),k) for B in range(m)]
    qp=[ceil(B+d*(B<L),k) for B in range(m)]
    split=[min(qi[V]+qp[(B-V)%m]+(V>B) for V in range(m)) for B in range(m)]
    a=ceil(d,k);ell=ceil(L,k);p=d//gcd(k,d)
    ucache={};records=set();rec=k
    for h in range(1,k//gcd(k,d)+1):
        r=(-d*h)%k
        if r<rec:records.add(h);rec=r
    for x in range(1,X+1):
        if not mem[x]:continue
        q,B=divmod(x,m);A=k*q-B
        h=0
        while x+(h+1)*s<c and mem[x+(h+1)*s]:h+=1
        H[x]=INF if x+(h+1)*s>=c else h
        if first:
            expect=INF if q>=qi[B] else A//d
            assert H[x]==expect,(m,k,u,b,x,H[x],expect)
        if H[x]<1:continue
        for y in range(1,x//2+1):
            if H[y] and H[x-y]:D[x]=max(D[x],min(INF,H[y]+H[x-y]))
        if first:
            if q>=split[B]:expect=INF
            elif q<2*a:expect=1
            else:
                if q not in ucache:
                    ucache[q]=max(k*j//d+k*(q-j)//d for j in range(a,q-a+1))
                    if q>=p+a:assert ucache[q]==k*q//d
                expect=max(1,min(A//d,ucache[q]))
            assert D[x]==expect,(m,k,u,b,x,q,B,D[x],expect)
            if H[x]<INF:
                for h in range(2,H[x]+1):
                    assert (h>D[x])==(h in records and q==ceil(d*h,k)),(m,k,u,b,x,h,D[x],records)
        lam[x]=max(1+lam[x-y] for y in range(1,x+1) if H[y] and lam[x-y]>=0)
        if b*2<m:
            expect=min(q//a,A//d)
            if B>=L:
                cl=max(0,k*ell-B)
                expect=max(expect,1+min((q-ell)//a,(A-cl)//d))
            assert lam[x]==expect,(m,k,u,b,x,lam[x],expect)
    return X,first,b*2<m

if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--max-m',type=int,default=20);a=p.parse_args()
    count=starts=first=low=0
    for m in range(2,a.max_m+1):
        for k in range(1,m):
            for b in range(1,m):
                for u in range((b-1)//k+1):
                    X,f,l=check(m,k,u,b);count+=1;starts+=X;first+=f;low+=l
        print(m,count,starts,first,low,flush=True)
    print('PASS',count,starts,first,low)
