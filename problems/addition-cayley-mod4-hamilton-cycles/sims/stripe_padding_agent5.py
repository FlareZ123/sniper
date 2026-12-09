#!/usr/bin/env python3
"""Exact replay of the folded-dual periodic padding theorem (Agent5)."""
from math import gcd

BASE={9:'11100',13:'0011100',17:'110100011',21:'11100011100',25:'1110001011100',29:'111000011100011',33:'10011011001100110',37:'0010111000111000011',41:'100110110011001100110',45:'10011011001100100110110',49:'1001101100110011001100110',53:'100110110011001100100110110',57:'10011011001100110011001100110'}

def word(n):
    assert n>=9 and n%4==1
    if n in BASE:return BASE[n]
    m=(n-1)//2
    cap='100110' if m%4==0 else '100110110'
    w=len(cap)
    return cap+''.join(str(i//2%2) for i in range(w,m+1-w))+cap

def fold(n,x):
    x%=n;return min(x,n-x)

def dual_edges(n,a,b):
    for d in (a,b-a,b):
        seen=set()
        for x in range(n):
            y=(x+d)%n;u,v=sorted((fold(n,x),fold(n,y)))
            if u!=v and (u,v) not in seen:
                seen.add((u,v));yield u,v

def certify(n,a,b,w,primal=True):
    m=(n-1)//2;assert len(w)==m+1
    par=list(range(m+1));cnt=0
    def root(x):
        while x!=par[x]:par[x]=par[par[x]];x=par[x]
        return x
    E=list(dual_edges(n,a,b));assert len(E)==3*m
    for u,v in E:
        if w[u]==w[v]:
            cnt+=1;u,v=root(u),root(v);assert u!=v
            par[u]=v
    assert cnt==m-1 and len({root(x) for x in range(m+1)})==2
    if primal:
        c=((b-a)*((n+1)//2))%n
        p=list(range(n));deg=[0]*n
        def rt(x):
            while x!=p[x]:p[x]=p[p[x]];x=p[x]
            return x
        for j,s in enumerate((0,a,b)):
            for x in range(n):
                y=(s-x)%n
                if x>=y:continue
                def face(z):return fold(n,(z-c) if j==0 else (-z-c) if j==1 else (z-a-c))
                u,v=face(x),face(y);assert u!=v
                if w[u]!=w[v]:deg[x]+=1;deg[y]+=1;p[rt(x)]=rt(y)
        assert all(x==2 for x in deg) and len({rt(x) for x in range(n)})==1
    return tuple(sum(z==c for z in w) for c in '01')

def shift(a,b):
    h,r=divmod(b,a);g=gcd(a,b)
    return (a//g)*(b-(r if h%2==0 else a-r))

def successor(a,b,x):
    return x+(b if (x//a)%2==((x+b)//a)%2 else b-a)

def check_tracks(a,b):
    g=gcd(a,b);T=shift(a,b)
    assert T>0 and T%(2*a)==0
    for x in range(2*a):
        y=x
        for _ in range(a//g):
            z=successor(a,b,y);assert z>y and z//a%2==x//a%2;y=z
        assert y-x==T,(a,b,x,y,T)

if __name__=='__main__':
    for n in range(9,74,4):print(n,word(n),certify(n,2,5,word(n)))
    count=0
    for n in range(9,4002,4):
        certify(n,2,5,word(n));count+=1
    tracks=0
    for a in range(1,51):
        for b in range(a+1,101):check_tracks(a,b);tracks+=1
    print('all PASS:',count,'direct dual and primal cycles;',tracks,'periodic track shifts')
