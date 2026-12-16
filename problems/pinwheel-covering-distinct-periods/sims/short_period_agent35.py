#!/usr/bin/env python3
"""Integer-only diagnostics for the uniform quadratic covering period bound.
The proof is analytic; these checks exercise the lane construction and
ordered weighted-pair reductions, not an exhaustive theorem certificate.
"""
from fractions import Fraction as Q
from heapq import heapify, heappop, heappush
from math import ceil, lcm
from random import Random

H=200

def lane_plan(teams):
    assert 3<=len(teams)<=7 and min(p for p,x in teams)>=10000
    assert sum((Q(x,p) for p,x in teams),Q(0))>=Q(13,12)
    Qmax=max((p+H-1)//H for p,x in teams)
    M=Qmax*Qmax
    lanes=[]
    for i,(p,x) in enumerate(teams):
        q=(p+H-1)//H
        f=min(x//(q+1),H-len(lanes))
        b=M%q
        a=(M-b*(q+1))//q
        assert a>=0 and a*q+b*(q+1)==M
        for j in range(f):
            lanes.append((i,j*(q+1),q,a,b))
    assert len(lanes)==H
    def slot(t):
        i,start,q,a,b=lanes[t%H]
        v=(t//H)%M
        label=v%q if v<a*q else (v-a*q)%(q+1)
        return (i,start+label)
    return H*M,slot

def check_cycle(teams,L,slot):
    first={}; last={}
    for t in range(L):
        i,j=slot(t)
        p,x=teams[i]
        assert 0<=j<x
        if (i,j) in last:
            assert t-last[i,j]>=p
        else:
            first[i,j]=t
        last[i,j]=t
    for a,t in last.items():
        assert first[a]+L-t>=teams[a[0]][0]
    return len(first)

def weight(p):
    j=0;q=p
    while q>20:
        q=(q+1)//2;j+=1
    return Q(1,(1<<j)*(q-(q>10)))

def merges(periods):
    P=max(periods)
    # Heap key order is largest period first. Nodes retain depth of binary
    # merge tree; ties are broken by unique integer ids.
    heap=[(-p,i,0) for i,p in enumerate(periods) if p>20]
    heapify(heap)
    serial=len(periods); loss=Q(0); deepest=0
    final=[(p,0) for p in periods if p<=20]
    c=Q(1,20)
    while len(heap)>=2:
        nq,_,dq=heappop(heap);np,ip,dp=heappop(heap)
        p,q=-np,-nq;a,b=weight(p),weight(q)
        assert c>=a>=b
        if a>2*b:
            loss+=b
            heappush(heap,(np,ip,dp))
        else:
            r=(q+1)//2
            assert weight(r)==2*b and 2*b>=a
            loss+=a-b
            d=1+max(dp,dq)
            if r>20:
                heappush(heap,(-r,serial,d));serial+=1
            else:
                final.append((r,d));deepest=max(deepest,d)
        if heap:
            assert weight(-heap[0][0])>=a
    if heap:
        loss+=weight(-heap[0][0])
    assert loss<=Q(1,10)
    assert sum((weight(p) for p,d in final),Q(0)) == sum((weight(p) for p in periods),Q(0))-loss
    assert (1<<deepest)<=max(Q(1),2*Q(P,10)**2)
    return deepest,loss

if __name__=='__main__':
    for teams in [((10000,5000),(10101,3000),(10400,3500)),
                  tuple((10000+11*i,1700) for i in range(7)),
                  ((10000,9999),(10001,201),(12000,1000))]:
        L,slot=lane_plan(teams)
        used=check_cycle(teams,L,slot)
        print('lane cycle PASS',len(teams),max(p for p,x in teams),L,used)
    rng=Random(35); md=0; ml=Q(0)
    for _ in range(2000):
        a=[rng.randrange(3,10**rng.randrange(2,7)) for j in range(rng.randrange(1,120))]
        d,l=merges(a);md=max(md,d);ml=max(ml,l)
    print('2000 exact weighted merge diagnostics PASS',md,ml)
    for m in range(2,100):
        a,b=2*m,2*(m+1)
        assert Q(m,a)+Q(m+1,b)==1 and lcm(a,b)==2*m*(m+1)
    print('quadratic lower-bound family arithmetic PASS')
