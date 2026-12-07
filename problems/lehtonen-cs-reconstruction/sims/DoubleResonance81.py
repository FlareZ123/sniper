#!/usr/bin/env python3
"""Literal and biclique-compressed graph diagnostics for p=2s."""
from math import gcd
from random import Random
from itertools import product

def swap(a,b,s):
    if gcd(a+1,b)!=1:return False
    if b>a:return s>=a-1+b//(a+1)
    if s<b-1:return False
    e=max(0,a-1-s);k,u=divmod(e,b)
    return 2*s>=2*k+(1 if u==0 else 2 if u==1 else 3)

def prediction(a,b,s):
    return swap(a,b,s) and (b-1)%gcd(a-1,b*b-1)==0 and not (s==b-1 and a%b==0)

def aligned(a,b,s,kind,compressed=False):
    N=(1+a+2*b)*s;par=list(range(2*N+2));size=[1]*(2*N+2)
    def root(x):
        while par[x]!=x:par[x]=par[par[x]];x=par[x]
        return x
    def link(x,y):
        x=root(x);y=root(N+1+y)
        if x==y:return
        if size[x]>size[y]:x,y=y,x
        par[x]=y;size[y]+=size[x]
    if kind=='swap':
        for i,j,v in product(range(s+1),range(s+1),range(2*s+1)):
            link(i+a*j+b*v,a*i+j+b*v)
    elif compressed:
        d=a-1
        for u,v in product(range(2*s+1),repeat=2):
            lo,hi=max(0,u-s),min(s,u);kl,kh=max(0,v-s),min(s,v)
            x=u+b*v+d*lo;y=b*u+v+d*kl
            for j in range(hi-lo+1):link(x+d*j,y)
            for l in range(1,kh-kl+1):link(x,y+d*l)
    else:
        for i,j,k,l in product(range(s+1),repeat=4):
            link(i+a*j+b*(k+l),b*(i+j)+k+a*l)
    return all(root(x)==root(N+1+x) for x in range(N+1))

def check():
    small=0;large=0;exception=0;modular=0;positive=0
    for a,b in product(range(2,15),repeat=2):
        if a==b:continue
        for s in range(1, min(9,max(a,b))+1):
            z=aligned(a,b,s,'swap');assert z==swap(a,b,s),(a,b,s,'swap')
            d=aligned(a,b,s,'double');assert d==aligned(a,b,s,'double',True),(a,b,s,'compression')
            assert (z and d)==prediction(a,b,s),(a,b,s,z,d)
            small+=1;positive+=z and d
    rng=Random(81202612071314)
    cases=set()
    for _ in range(120):
        a,b=rng.sample(range(2,65),2);s=rng.randint(1,min(35,max(a,b)))
        cases.add((a,b,s))
    for b in range(3,25):
        for a in [2*b,b*(b-2),b*(b-2)+b-1,b*(b-1)+1]:
            if a>b:cases.add((a,b,b-1))
    for a,b,s in sorted(cases):
        z=swap(a,b,s)
        if z:
            d=aligned(a,b,s,'double',True)
            assert d==prediction(a,b,s),(a,b,s,d)
            exception+=s==b-1 and a%b==0 and (b-1)%gcd(a-1,b*b-1)==0
            modular+=(b-1)%gcd(a-1,b*b-1)!=0
            positive+=d;large+=1
    print(f'PASS {small} literal swap/double/compression decisions, {large} larger candidate decisions, {positive} positive, {exception} digit obstructions and {modular} modular obstructions in larger candidates')
if __name__=='__main__':check()
