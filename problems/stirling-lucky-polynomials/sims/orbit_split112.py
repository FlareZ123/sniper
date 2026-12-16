#!/usr/bin/env python3
"""Literal adjacent-pair orbit split, sparse-long extension and spatial high chain."""
from collections import Counter
from itertools import product
from math import comb, factorial as f, prod
import argparse
from unit_witness112 import carries, histories, random_history
from random import Random

def pairs(c):
    p=[];j=0
    while j+1<len(c):
        if c[j]==c[j+1]==2:p.append((j,j+1));j+=2
        else:j+=1
    return p

def hooks(c,q):
    t=c.count(2);H=[]
    for pi in range(2):
        S=[j for j,x in enumerate(c) if x==1 and q[j]%2==pi]
        den=prod(c[:j].count(2)+i+1 for i,j in enumerate(S))
        H.append(f(t+len(S))//den)
    return H

def check_history(c,h,p,v,ee,Hmax=3):
    ev={};od={};tab={}
    for i,(j,b) in enumerate(h):
        d=b-j
        (od if d%2 else ev)[j]=(d,i)
        tab.setdefault(j,[]).append(b)
    S=bad=0
    for j,k in p:
        d,i=ev[j];e,l=ev[k]
        if d or e:S+=1
        if not (d or e):assert od[j][1]<od[k][1]
        if d>2 or e>2:bad+=1
        elif d:
            assert e==2 and l<i
    J=sum(d>2 for d,i in ev.values());assert bad<=J
    for H in range(Hmax+1):
        JH=sum(d>2*H for d,i in ev.values())
        selected=sorted(((b,j) for j,bs in tab.items() if c[j]==2 and ev[j][0]<=2*H for b in bs if b>=len(c)+2*H),reverse=True)
        assert len(selected)>=max(0,ee-2*H-2*JH-v)
        assert all((b-j)%2 and b-j>2*H and b==max(tab[j]) for b,j in selected)
        assert all(j<k and b-j>d-k for (b,j),(d,k) in zip(selected,selected[1:]))
    return tuple(b-j for j,b in h),S

def main(N,rnd):
    nh=nw=checks=improved=0
    for n in range(1,N+1):
        for c in product(range(3),repeat=n):
            c=list(c);q=carries(c);p=pairs(c);R=len(p);H0,H1=hooks(c,q)
            v=sum(x==1 and q[j]%2 for j,x in enumerate(c));e=q[n-1]
            fib={}
            for h in histories(c[:]):
                w,S=check_history(c,h,p,v,e);nh+=1
                fib.setdefault(w,Counter())[S]+=1
            for w,ct in fib.items():
                Nw=sum(ct.values());nw+=1;J=sum(d>=4 and d%2==0 for d in w)
                best=min(H0,H1)*2**R
                for k in range(R+1):
                    low=sum(x for S,x in ct.items() if S<=k);high=Nw-low
                    a=H1*sum(comb(R,i) for i in range(k+1))
                    b=H0*2**(R-max(0,k+1-J)) if k<R else 0
                    assert low*2**R<=a and high*2**R<=b,(c,w,R,k,ct,H0,H1)
                    best=min(best,a+b);checks+=1
                improved+=best<min(H0,H1)*2**R
        print('n',n,'histories',nh,'fibers',nw,'splits',checks,'strict',improved,flush=True)
    rng=Random(1120419)
    for _ in range(rnd):
        c=[rng.randrange(3) for _ in range(rng.randint(1,140))];q=carries(c)
        v=sum(x==1 and q[j]%2 for j,x in enumerate(c));e=q[len(c)-1]
        check_history(c,random_history(c[:],rng),pairs(c),v,e,Hmax=8)
    assert 256*11<729*4 and 1350**18<=2**190 and 270**32<=2**259
    assert 8*29<=2**19 and 9*27<=2**19 and 12*577**2<=2**38
    print('PASS',nh,nw,checks,improved,rnd,'seed',1120419)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=7);p.add_argument('--random',type=int,default=2000);a=p.parse_args();main(a.n,a.random)
