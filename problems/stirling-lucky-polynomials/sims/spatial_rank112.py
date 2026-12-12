#!/usr/bin/env python3
"""Literal histories versus exact spatial insertion-rank assignments."""
from itertools import product
from collections import defaultdict, Counter
from math import factorial as f, comb, prod
from random import Random
import argparse
from unit_witness112 import carries, histories, random_history


def tables(c,ranks):
    p={};q=carries(list(c));k=0
    for j,x in enumerate(c):
        h=q[j-1] if j else 0
        if x==1:
            p[j]=(j+h,)
        elif x==2:
            a=ranks[k];k+=1;assert 0<=a<=h
            b=j+a
            p={i:tuple(y+2*(y>=b) for y in v) for i,v in p.items()}
            p[j]=(b,b+1)
    assert k==len(ranks)
    return tuple(sorted(p.items()))


def code(c,table):
    p=dict(table);q=carries(list(c));out=[]
    for j in range(len(c)-1,-1,-1):
        h=q[j-1] if j else 0
        if c[j]==1:
            assert p.pop(j)==(j+h,)
        elif c[j]==2:
            b,b1=p.pop(j)
            assert b1==b+1 and j<=b<=j+h
            out.append(b-j)
            assert all(y not in (b,b+1) for v in p.values() for y in v)
            p={i:tuple(y-2*(y>b1) for y in v) for i,v in p.items()}
    assert not p
    return tuple(out[::-1])


def from_history(history):
    p=defaultdict(list)
    for j,b in history:p[j].append(b)
    return tuple((j,tuple(reversed(v))) for j,v in sorted(p.items()))


def odd_even(c,table):
    ev=[];od=[]
    for j,vs in table:
        for b in vs:
            d=b-j
            (ev if d%2==0 else od).append((j,d))
    return tuple(ev),tuple(od)


def verify_one(c,p):
    ranks=code(c,p)
    assert tables(c,ranks)==p
    assert sum(a>0 for a in ranks)==sum(len(v)==2 and v[0]>j for j,v in p)
    for j,vs in p:
        if len(vs)!=2:continue
        l,u=vs;assert l>=j and (u-l)%2==1
        for k,ws in p:
            if k==j:continue
            if len(ws)==1:assert not l<ws[0]<u
            else:
                x,y=ws
                assert not (l<x<u<y or x<l<y<u)
                if l<x<y<u:assert j<k
    return ranks


def run(nmax,rnd):
    states=nh=nt=quota=0
    for n in range(1,nmax+1):
        for c in product(range(3),repeat=n):
            states+=1
            q=carries(list(c));ranges=[range((q[j-1] if j else 0)+1) for j,x in enumerate(c) if x==2]
            want={tables(c,a) for a in product(*ranges)}
            assert len(want)==prod(map(len,ranges))
            have=set()
            for h in histories(list(c)):
                nh+=1;p=from_history(h);have.add(p)
            assert have==want,(c,want-have,have-want)
            nt+=len(have)
            groups=defaultdict(list)
            for p in have:
                ranks=verify_one(c,p);ev,od=odd_even(c,p)
                evd=tuple((j,d) for j,d in ev if c[j]==2)
                ex={j for j,d in evd if d>0}
                groups[evd].append(tuple(d for j,d in od if j in ex))
            for evd,rows in groups.items():
                B=sum(d>0 for j,d in evd)
                assert len(rows)<=2**B
                for d in set(x for row in rows for x in row):
                    for k in range(B+1):
                        assert sum(row.count(d)>=k for row in rows)<=sum(comb(B,i) for i in range(k,B+1))
                        quota+=1
        print('n',n,'states',states,'histories',nh,'tables',nt,'quota',quota,flush=True)
    rng=Random(112416803)
    for _ in range(rnd):
        c=tuple(rng.randrange(3) for _ in range(rng.randrange(1,151)))
        verify_one(c,from_history(random_history(list(c),rng)))
    sc=0
    for t in range(14,25):
        for K in range(3,t+1):
            M=min(t-1,K+2);A=2*M*min(t-1,M+2);o=t-K;q=min(t//2+2,o+2)
            layout=(10 if K==3 else min(f(K+2)//6,2*(K-1)*f(K+1)//6))*f(o)
            cat=A*f(o)*max(sum(comb(2,i) for i in range(max(0,l-o),3))*f(l)**(K//l)*f(K%l) for l in range(1,min(K,q)+1))
            assert min(layout,cat)<=f(t-2),(t,K)
            sc+=1
    for t in (25,26):
        Q=t//2+2
        assert 8*(t-1)*t*f(Q)*f(t-Q)<=f(t-2)
    for K in range(4,7):assert comb(23,K-2)>=(K-1)*K*(K+1)*(K+2)//6
    print('PASS states',states,'histories',nh,'tables',nt,'quota',quota,'random',rnd,'seed',112416803,'scalar',sc)

if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--n',type=int,default=7);a.add_argument('--random',type=int,default=2000);p=a.parse_args();run(p.n,p.random)
