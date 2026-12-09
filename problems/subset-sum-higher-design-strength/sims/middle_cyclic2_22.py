#!/usr/bin/env python3
"""Literal and interval checks for cyclic 2-group middle classification.
Optional argument: finite_singleton22.cpp 510 14 1 positive-output log.
"""
from itertools import combinations
from math import gcd
import sys

def prediction(n,a,x):
    g=gcd(n,a); d=n//g; b=g//2
    return ((2*x+a-n//2)%n==0 or
            (b>=d and (2*x)%n%g==0 and ((2*x)%n//g)%2==1))

def literal_small():
    profiles=blocks=positives=0
    for n in (8,16):
        k=n//2-1
        for a in range(2,n,2):
            U=[y for y in range(n) if y not in (0,a)]
            cnt=[0]*n; inc=[[0]*n for _ in range(n)]
            for block in combinations(U,k):
                x=sum(block)%n; cnt[x]+=1; blocks+=1
                for y in block: inc[x][y]+=1
            for x in range(n):
                actual=cnt[x]>0 and all(2*inc[x][y]==cnt[x] for y in U)
                pred=prediction(n,a,x)
                assert actual==pred,(n,a,x,actual,pred)
                profiles+=1; positives+=actual
    print('literal PASS:',profiles,'profiles,',blocks,'blocks,',positives,'positives')

def H(d,z): return int(z%d<d//2)
def A(d,t,v): return sum(H(d,(t+v*l)//2) for l in range(1,d,2))
def prefix(d,r,j):
    return (j-r)//d-(-r)//d-(j-r-d//2)//d+(-r-d//2)//d

def intervals():
    cells=0
    for d in (4,8,16,32,64,128):
        b=1
        while b<=d:
            for t in range(1,d,2):
                vals=[]
                for u in range(1,2*d,2):
                    direct=sum(prefix(d,(l*u-t)//2,b*l) for l in range(1,d,2))
                    assert direct==A(d,t,2*b-u)-A(d,t,-u)
                    vals.append(direct); cells+=1
                assert all(v==0 for v in vals)==(b>=d or t==d//2-1)
            b*=2
    print('interval PASS:',cells,'exact signed prefix comparisons')

def audit(path):
    observed=set()
    for line in open(path):
        f=dict(w.split('=',1) for w in line.split()[1:]); n=int(f['n'])
        if n&(n-1) or f['middle']!='1' or int(f['q'])!=2: continue
        observed.add((n,int(f['a']),int(f['x'])))
    expected=set(); profiles=0
    for n in (16,32,64,128,256):
        for h in range(1,n.bit_length()-1):
            a=2**h
            for x in range(n):
                profiles+=1
                if prediction(n,a,x): expected.add((n,a,x))
    assert observed==expected,(observed-expected,expected-observed)
    print('prior scan audit PASS:',profiles,'profiles,',len(expected),'positives')

if __name__=='__main__':
    literal_small(); intervals()
    if len(sys.argv)>1:audit(sys.argv[1])
