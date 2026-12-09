#!/usr/bin/env python3
"""Independent exact combinatorial checks of the uniform trace-class formula.

No symbolic GF package needed. DP on dependence ideals compares the actual
word's trace-class size to the closed form, and small primitive Dyck paths
check the insertion-count formula. These finite checks are not the proof of
all-parameter validity (see the manuscript).
"""
from functools import lru_cache
from math import comb, factorial
import sys


def word(p):
    assert p >= 5
    return (0,*range(p-1,0,-1),0,*range(p-1,4,-1),2,3,4,1,
            0,*range(p-1,1,-1),3)


def count(w,p):
    n=len(w)
    assert n==3*p
    pred=[]
    prev=[-1]*p
    for i,r in enumerate(w):
        pred.append(sum(1<<prev[s] for s in {(r-1)%p,r,(r+1)%p} if prev[s]>=0))
        prev[r]=i
    @lru_cache(None)
    def f(mask):
        if mask==(1<<n)-1:
            return 1
        return sum(f(mask|(1<<i)) for i in range(n)
                   if not mask>>i&1 and mask&pred[i]==pred[i])
    out=f(0)
    return out,f.cache_info().currsize


def catalan_power(h,r):
    num=r*comb(2*h+r,h)
    assert num%(2*h+r)==0
    return num//(2*h+r)


def closed(h):
    assert h>=1
    v=(32*comb(2*h,h)+1-16*catalan_power(h,1)
       -9*catalan_power(h,2)-5*catalan_power(h,3)-2*catalan_power(h,4))
    a=h*catalan_power(h+3,1)
    assert a%2==0 and v==1+a//2
    return v


def primitive(h):
    def rec(u,d,s):
        if u==d==h:
            yield s
            return
        if u<h:
            yield from rec(u+1,d,s+'U')
        if d<h and (u>d+1 or (u==h and d==h-1)):
            yield from rec(u,d+1,s+'D')
    yield from rec(0,0,'')


def dyck_count(h):
    total=comb(h+2,2)
    paths=0
    for w in primitive(h):
        paths+=1
        k=len(w)-len(w.lstrip('U'))
        l=len(w)-len(w.rstrip('D'))
        gaps=sum((j+1)*(v+2)-j*(j+1)//2 for j in range(1,k+1)
                 for v in range(2*h-l,2*h))
        numerator=3*k*(k+3)*l*(4*h-l+3)-2*l*k*(k+1)*(k+2)
        assert numerator==12*gaps
        total+=gaps
    assert paths==comb(2*h-2,h-1)//h
    return total,paths


def runner_data(p):
    w=word(p)
    counts=[w.count(r) for r in range(p)]
    t=[counts[r]-counts[(r+1)%p] for r in range(p)]
    assert t==[1,-1,-1,1]+[0]*(p-4)
    q=p*sum(x*x for x in t)//2+sum(i*x for i,x in enumerate(t))
    F=1
    for i in range(p):
        for j in range(i+1,p):
            a=t[i]-t[j]
            for k in range(1,max(a-1,-a)+1):
                F*=factorial(k)
    assert q==2*p and F==4


if __name__=='__main__':
    sys.setrecursionlimit(10000)
    max_p=int(sys.argv[1]) if len(sys.argv)>1 else 100
    states=paths=0
    for p in range(5,max_p+1):
        runner_data(p)
        d,n=count(word(p),p)
        assert d==closed(p-4),(p,d,closed(p-4))
        states+=n
        if p<=15:
            d2,m=dyck_count(p-4)
            assert d2==d,(p,d,d2)
            paths+=m
        if p<=13:
            print(f'p={p:2d} T={d:8d} ideals={n}')
    print(f'PASS {max_p-4} parameters, {states} dependence ideals, {paths} primitive Dyck paths.')
