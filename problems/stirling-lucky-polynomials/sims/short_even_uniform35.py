#!/usr/bin/env python3
"""Literal tests of the common inherited-exterior prefix and joint mask cap."""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from math import factorial
import argparse


def carries(c):
    out=[]; q=0
    for a in c:
        q=max(0,q+a-1); out.append(q)
    return out


def compressed(c):
    q=0
    for a in c:
        if a==0 and q==0: return False
        q=max(0,q+a-1)
    return True


@lru_cache(None)
def moves(c):
    n=len(c); q=carries(c)
    s=max((i for i,a in enumerate(c) if a==1),default=-1)
    out=[]
    for j in range(max(s,0),n):
        if not (c[j]==2 or j==s):continue
        b=j
        while b<n and q[b]>0:b+=1
        if b==n:b+=q[-1]-1
        d=b-j
        if d%2==0 and d not in (0,2):continue
        out.append((d,j,b,c[:j]+(c[j]-1,)+c[j+1:]))
    return out


def histories(c):
    if not any(c):
        yield (),(),()
    else:
        for d,j,b,c2 in moves(c):
            for w,l,e in histories(c2):
                yield (d,)+w,(j,)+l,(b,)+e


def prefix(w,c,delta):
    n=len(c); q=carries(c); e=q[-1] if n else 0
    inherited=[i for i in range(n-1,-1,-1) if c[i]==1 and q[i]%2==1]
    exterior=[b for b in range(n+e-1,n,-1) if not(delta and b==n+1)]
    odd=[x for x in w if x%2]
    m=0
    while m<min(len(inherited),len(exterior),len(odd)) and odd[m]==exterior[m]-inherited[m]:
        m+=1
    return tuple(inherited[:m]),len(exterior)-m,len(inherited)-m


def test(nmax):
    states=nh=nf=multi=nonempty=0; maxp=0; actual_prefixes=set()
    for n in range(nmax+1):
        for c in product(range(3),repeat=n):
            if not compressed(c):continue
            q=carries(c); e=q[-1] if n else 0
            assert sum(c)-e==n
            t=c.count(2);r=sum(a==1 and q[j]%2==0 for j,a in enumerate(c))
            v=sum(a==1 and q[j]%2==1 for j,a in enumerate(c))
            fibers=defaultdict(lambda:[0,set()])
            for w,l,ep in histories(c):
                nh+=1
                delta=int(any(d%2==0 and b==n+1 for d,b in zip(w,ep)))
                actual=tuple(j for d,j,b in zip(w,l,ep) if d%2 and b>n and c[j]==1)
                oddlabels=tuple(j for d,j in zip(w,l) if d%2)
                pred,L,V=prefix(w,c,delta)
                assert actual==pred and oddlabels[:len(pred)]==pred,(c,w,l,ep,delta,actual,pred)
                assert sum(d%2 and b>n and c[j]==2 for d,j,b in zip(w,l,ep))==L
                assert v-len(pred)==V
                actual_prefixes.add(len(pred));maxp=max(maxp,len(pred));nonempty+=bool(pred)
                B=frozenset(j for d,j in zip(w,l) if c[j]==2 and d==2)
                rec=fibers[w,delta];rec[0]+=1;rec[1].add(B)
            if not fibers:continue
            states+=1
            for (w,delta),(N,sets) in fibers.items():
                nf+=1;multi+=len(sets)>1
                pred,L,V=prefix(w,c,delta);O=t+V
                assert N*factorial(L)*factorial(V)<=factorial(O),(c,w,delta,N,L,V,O)
    print('PASS states',states,'histories',nh,'word/delta fibers',nf,'multiple B sets',multi,
          'histories with nonempty prefix',nonempty,'prefix lengths',sorted(actual_prefixes),'max',maxp)


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('n',nargs='?',type=int,default=8)
    test(parser.parse_args().n)
