#!/usr/bin/env python3
"""Literal middle-size checks (orders 8,16) and optional full-scan audit.
Usage: python middle_2group22.py [singleton22_positive.log]
The optional file is produced by finite_singleton22.cpp 510 14 1.
"""
from itertools import product, combinations
from math import prod
import sys

def groups(n, lo=2):
    if n==1:
        yield ()
    for d in range(lo,n+1):
        if n%d==0 and d&(d-1)==0 and d%lo==0:
            for rest in groups(n//d,d):
                yield (d,)+rest

def table(ds):
    n=prod(ds); rad=[prod(ds[:i]) for i in range(len(ds))]
    coords=[tuple(x//r%d for r,d in zip(rad,ds)) for x in range(n)]
    def mul(x,m):
        return sum(r*(c*m%d) for r,c,d in zip(rad,coords[x],ds))
    def add(x,y):
        return sum(r*((c+b)%d) for r,c,b,d in zip(rad,coords[x],coords[y],ds))
    return n,mul,add,{mul(x,2) for x in range(n)}

def prediction(ds,a,x,mul):
    E=ds[-1]
    odd={mul(a,t) for t in range(1,E,2)}
    top={mul(y,E//2) for y in range(prod(ds))}
    return mul(x,2) in odd or (a in top and x in (0,a))

def dirs(ds):
    out=[0]; i=0
    while i<len(ds):
        d=ds[i]; j=i+1
        while j<len(ds) and ds[j]==d: j+=1
        rad=prod(ds[:i]); out=[a+(g*rad if g<d else 0) for a in out for g in (1<<s for s in range(d.bit_length()))]
        i=j
    return out

def literal_small():
    profiles=blocks=positives=0
    for n in (8,16):
        for ds in groups(n):
            if len(ds)<2: continue
            n,mul,add,H=table(ds); k=n//2-1
            for a in H-{0}:
                U=[y for y in range(n) if y not in (0,a)]
                cnt=[0]*n; inc=[[0]*n for _ in range(n)]
                for block in combinations(U,k):
                    s=0
                    for y in block: s=add(s,y)
                    cnt[s]+=1; blocks+=1
                    for y in block: inc[s][y]+=1
                for x in range(n):
                    actual=cnt[x]>0 and all(2*inc[x][y]==cnt[x] for y in U)
                    pred=prediction(ds,a,x,mul)
                    assert actual==pred,(ds,a,x,actual,pred,cnt[x])
                    profiles+=1; positives+=actual
    print('literal PASS:',profiles,'profiles,',blocks,'blocks,',positives,'positives')

def audit(path):
    observed=set()
    for line in open(path):
        f=dict(w.split('=',1) for w in line.split()[1:]); n=int(f['n'])
        if n&(n-1) or f['middle']!='1' or int(f['q'])<4: continue
        ds=tuple(map(int,f['group'].strip(',').split(',')))
        observed.add((ds,int(f['a']),int(f['x'])))
    expected=set(); profiles=0
    for n in (16,32,64,128,256):
        for ds in groups(n):
            if len(ds)<2: continue
            n,mul,add,H=table(ds)
            if len(H)<=2: continue
            for a in dirs(ds):
                if a==0 or a not in H: continue
                for x in range(n):
                    profiles+=1
                    if prediction(ds,a,x,mul): expected.add((ds,a,x))
    assert observed==expected,(len(observed),len(expected),list(observed-expected)[:10],list(expected-observed)[:10])
    print('prior scan audit PASS:',profiles,'profiles,',len(expected),'positives')

if __name__=='__main__':
    literal_small()
    if len(sys.argv)>1: audit(sys.argv[1])
