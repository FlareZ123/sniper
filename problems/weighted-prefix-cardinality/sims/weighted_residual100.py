#!/usr/bin/env python3
"""Exact histogram replay for capped normalized demands and protected residuals."""
from fractions import Fraction as Q
from math import comb
from random import Random

def mass(stock):
    return sum(c << i for i,c in enumerate(stock))

def expand(stock):
    a=[0]*(len(stock)+1)
    for i,c in enumerate(stock): a[i]+=c; a[i+1]+=c
    return a

def trim(stock):
    while len(stock)>1 and not stock[-1]: stock.pop()
    return stock

def greedy(stock,target):
    out=[0]*len(stock)
    for i in range(len(stock)-1,-1,-1):
        out[i]=min(stock[i],target>>i); target-=out[i]<<i
    assert target==0
    return out

def keep_residual(stock,R):
    pre=expand(stock); H=min(len(pre)-1,(R+1).bit_length()-2)
    skeleton=[int(i<=H) for i in range(len(pre))]
    extra=greedy([a-b for a,b in zip(pre,skeleton)],R-((1<<(H+1))-1))
    keep=trim([a+b for a,b in zip(skeleton,extra)])
    assert len(keep)==H+1 and all(keep) and keep[0]==1 and mass(keep)==R
    return keep,sum(pre)-sum(keep)

def protect_remove(stock,W,R):
    pre=expand(stock); H=min(len(pre)-1,(R+1).bit_length()-2)
    skeleton=[int(i<=H) for i in range(len(pre))]
    rem=greedy([a-b for a,b in zip(pre,skeleton)],W)
    keep=trim([a-b for a,b in zip(pre,rem)])
    assert all(keep) and keep[0]==1 and mass(keep)==R
    return keep,sum(rem)

def check(W,c,C,full=True):
    K=len(W); d=0
    while Q(1,1<<d)>c: d+=1
    d+=1
    M=2*C+2; X=(Q(3,2)*M*(1<<d)).__ceil__()
    rho=Q(4*(X+1),4*(X+1)+1)
    def alpha(b): return rho**max(0,b-4)
    R=1; stock=[1]; cost=0; cut=None; tailchecks=0
    Rseq=[1]
    for k,w in enumerate(W,1):
        Rseq.append(3*Rseq[-1]-w)
        assert Q(Rseq[-1],1<<k)>=c and Q(w,1<<k)<=C and w%2==0
    for k,w in enumerate(W,1):
        R=Rseq[k]; old=stock
        stock,costk=keep_residual(stock,R); cost+=costk
        H=len(stock)-1; assert k-H<=d
        x=Q(R-(1<<(H+1))+1,1<<H)
        assert 0<=x<=X
        T=x
        for b in range(H+1):
            T-=Q(stock[H-b]-1,1<<b)
            assert T<=alpha(b)*(x+1)
            tailchecks+=1
        assert T==0
        if len(stock)<len(old)+1: assert max(stock)<=2
        if Q(R,1<<k)>M:
            cut=k; break
    if cut is None: return cost,tailchecks,False,0
    j=cut; H=len(stock)-1; b=j-H
    assert H>=1 and b<=d
    stock[-1]-=1; stock=trim(stock); assert all(stock)
    h=d+3; s=h-b; L=max(h+1,3)
    while min(comb(L-1,t-1) for t in range(3,h+1))<C*(1<<h): L+=1
    for k in range(j+1,K+1):
        w=W[k-1]
        if k-j<L:
            Routside=Rseq[k]-(1<<H)*3**(k-j)
            stock,ct=protect_remove(stock,w,Routside); cost+=ct
            assert len(stock)-1>=k-d-1
        else:
            unit=1<<(k-h); high,low=divmod(w,unit)
            assert high<=comb(k-j-1,s-1)
            pre=expand(stock); rem=greedy(pre,low)
            assert sum(rem)==low.bit_count()
            stock=trim([a-b for a,b in zip(pre,rem)])
            assert all(stock) and len(stock)-1>=k-d-1
            cost+=sum(rem)+high
    return cost,tailchecks,True,L

def main():
    rng=Random(1004212); totals=[0,0,0,0]
    for trial in range(250):
        K=rng.randint(1,90); c=Q(1,2**rng.randint(0,5)); C=Q(rng.randint(1,12),2)
        R=1; W=[]
        for k in range(1,K+1):
            cap=min((C*(1<<k)).__floor__(),3*R-(c*(1<<k)).__ceil__())//2
            if cap<0: raise AssertionError('bad generation')
            if trial%3==0: u=cap
            elif trial%3==1: u=rng.randrange(cap+1)
            else: u=0 if rng.randrange(5)==0 else max(0,cap-rng.randrange(min(cap+1,8)))
            w=2*u; W.append(w); R=3*R-w
        n=sum((w>>k)+(w%(1<<k)).bit_count() for k,w in enumerate(W,1))
        cost,ct,cut,L=check(W,c,C)
        totals[0]+=1; totals[1]+=ct; totals[2]+=cut; totals[3]+=L>0 and K>=L
        assert cost>=0 and (cost==0)==(n==0)
    for K in (20,80,160,300):
        W=[0]+[(1<<(k-1))+2 for k in range(2,K+1)]
        cost,ct,cut,L=check(W,Q(1),Q(1)); totals[0]+=1; totals[1]+=ct
        print('two-ray',K,'leaves',cost,'source',2*(K-1),'cut',cut)
    print('PASS profiles, exact tail inequalities, cuts, long cut lengths:',totals)
if __name__=='__main__': main()
