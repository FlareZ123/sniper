#!/usr/bin/env python3
"""Tail-sensitive terminal cover: exhaustive finite capacity checks."""
from itertools import product
from linear_additive_agent19 import components, ignite, spread, first, second, select_menu
import random

def schedule(a,s):
    if 'B' not in a:
        cores=[(0,len(a))]
    else:
        cores=[(l+(s-1 if l else 0),r-(s-1 if r<len(a) else 0))
               for l,r in components(a)]
    sources=[]
    for l,r in cores:
        while l<r:
            assert len(sources)<s,(a,s,cores)
            rad=s-1-len(sources)
            end=min(r,l+2*rad+1)
            sources.append(min(l+rad,end-1))
            l=end
    return sources

def play_terminal(a,s):
    src=schedule(a,s)
    for t in range(s):
        if t:
            a,_=spread(a)
        if 'R' not in a:
            return
        j=src[t] if t<len(src) else None
        if j is None or a[j]!='R':
            j=a.index('R')
        a=ignite(a,j)
    assert 'R' not in a

def tail(a,s):
    return sum(r-l for l,r in components(a) if r-l>=2*s-1)

def exhaustive():
    count=0
    for n in range(1,17):
        for t in product('BR',repeat=n):
            a=''.join(t)
            for s in range(1,7):
                if tail(a,s)+6*(s-1)<=s*s:
                    schedule(a,s)
                    count+=1
    assert count==261076
    print('terminal capacity exhaustive cases',count)

def games():
    rng=random.Random(191218)
    count=0
    for policy in range(6):
        for k in (5,6,9,20,49,50,51,100):
            for n in (1,5,20,100,250,500,2000):
                a,c=select_menu('F'*n,k,rng,policy)
                m=1;E=0;plan=None
                while 'F' in a:
                    if m%2:
                        x,plan,_,_,_=first(a)
                    else:
                        x=second(a,plan)
                    a,u=spread(ignite(a,x))
                    assert u>=1
                    E+=u-1;m+=1
                    a,c=select_menu(a,k,rng,policy)
                assert n==(k+1)*(m-1)+c+E
                C=(11*k+1)//2 if k>=50 else 7*k
                s=C+(E+k)//(k+1)
                assert tail(a,s)+6*(s-1)<=s*s
                play_terminal(a,s)
                assert m+s-1<=(n+k)//(k+1)+C
                count+=1
    print('tail bound complete games',count)

if __name__=='__main__':
    exhaustive()
    games()
