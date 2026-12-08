#!/usr/bin/env python3
"""Independent exact constants, marked-hub graph identity, cubic analytic example."""
from fractions import Fraction as Q
from itertools import product
from math import factorial, comb

def exp_bracket(x,n):
    p=sum(Q(x**j,factorial(j)) for j in range(n+1))
    return p,p+Q(x**(n+1),factorial(n+1))/(1-Q(x,n+2))

def a61_constants():
    elo,ehi=Q(7389,1000),Q(73891,10000)
    l,u=exp_bracket(2,11)
    assert elo<l<u<ehi
    assert exp_bracket(3,12)[1]<Q(201,10)
    a0,a1=Q(567,2500),Q(57,250); lo,hi=Q(41,10),Q(118,25)
    assert a0+Q(1,1000)<1/(ehi-3) and 1/(elo-3)<a1
    assert lo<1/a0<hi
    assert min(a0*x*x-2*x+elo-3 for x in (lo,hi))>0
    dlo=(elo-1-hi+a0*hi**2)/hi**3; dhi=(ehi-1-lo+a1*lo**2)/lo**3
    assert 0<dlo<dhi and 1/a0<3*(elo-1)
    assert 1+(1+a1)/dlo<Q(9,2)**2
    assert a0/(2*dhi)+1/(2*(1+a1+dhi))>Q(3,2)
    assert Q(1,1000)*Q(729,16)*Q(201,10)/(1-Q(81,2000))<1

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def hub_test(sizes):
    N=0; C=[]; I=[]; hubs=[]; adj=[]
    def addv():
        adj.append(0); return len(adj)-1
    def edge(v,w):
        adj[v]|=1<<w; adj[w]|=1<<v
    for s in sizes:
        base=[addv() for _ in range(s+1)]
        I.append(base[0]); C+=base[1:]
        for i,v in enumerate(base):
            for w in base[i+1:]: edge(v,w)
        h,l=addv(),addv(); C.append(h); I.append(l); hubs.append(h)
        for v in base[1:]+[l]: edge(h,v)
    for h,k in zip(hubs,hubs[1:]): edge(h,k)
    N=len(adj); k=len(I); imask=sum(1<<v for v in I)
    observed=[0]*(k+1)
    for mask in range(1<<len(C)):
        J=sum(1<<v for i,v in enumerate(C) if mask>>i&1)
        if any(J>>v&1 and adj[v]&J for v in C): continue
        nbr=0
        for v in C:
            if J>>v&1: nbr|=adj[v]&imask
        j=mask.bit_count(); w=nbr.bit_count()-j
        assert w>=0
        for t in range(w+1): observed[j+t]+=(-1)**t*comb(w,t)
    h=len(sizes); expected=[0]*(h+1)
    for mask in range(1<<h):
        if mask&(mask<<1): continue
        p=[1]
        for i,s in enumerate(sizes): p=mul(p,[0,1] if mask>>i&1 else [1,s])
        for i,x in enumerate(p): expected[i]+=x
    assert observed[:h+1]==expected and not any(observed[h+1:])
    assert expected[-1]>0 and expected[1]==len(C)

def main():
    a61_constants()
    count=0
    for h in range(1,5):
        for sizes in product(range(1,4),repeat=h):
            hub_test(sizes); count+=1
    x=Q(29,69); a=Q(20,69); b=Q(8,69)
    assert x+2*a==1
    c=a*a+b*b+2*x*a
    assert c==Q(1624,4761)>Q(1,3)
    assert 1+Q(3,4)+Q(3,4)**2/2>2
    print('PASS: A61 rational constants; ',count,' exact marked-hub graphs; cubic analytic example',sep='')
if __name__=='__main__': main()
