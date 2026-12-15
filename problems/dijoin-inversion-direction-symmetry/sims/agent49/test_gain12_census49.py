#!/usr/bin/env python3
"""Literal independent checks of universal-gain component and moment counts."""
from itertools import product
from collections import defaultdict,Counter
from fractions import Fraction
from math import comb
from test_marked_gain49 import matchings
from gain12_census49 import (component_weight,gain_moment,exact_distribution,
                              capacities,sieved_bins,raw_records)
from marked_gain49 import refined_records

def words():
    count=0
    for s in range(1,13):
        hist=Counter()
        for b in product(range(2),repeat=s):
            C=sum(b[i]==b[(i+1)%s] for i in range(s))
            G=abs(s-2*sum(b))
            if G:hist[C,G]+=1
        for C in range(s+1):
            for G in range(1,s+1):
                assert component_weight(s,C,G)==Fraction(hist[C,G],2*s),(s,C,G)
                count+=1
        if s%2:assert component_weight(s,1,1)==1
        else:assert component_weight(s,2,2)==Fraction(s,4)
    return count

def literal(N):
    hist=defaultdict(Counter)
    for B in matchings(tuple(range(2*N))):
        partner=dict(B+tuple((y,x) for x,y in B));comp={};sz=[];cs=[];gs=[]
        for i in range(2*N):
            if i in comp:continue
            u=i;bits=[];vertices=[]
            while True:
                assert u not in comp and (u^1) not in comp
                comp[u]=comp[u^1]=len(sz)
                bits.append(u%2);vertices.extend((u,u^1))
                u=partner[u^1]
                if u==i:break
            sz.append(len(bits))
            cs.append(sum((v%2)!=(partner[v]%2) for v in vertices)//2)
            gs.append(abs(len(bits)-2*sum(bits)))
        l=len(sz);o=sum(k%2 for k in sz);C=sum(cs);J=cs.count(0);a=comp[0]
        for x,y in B:
            b=comp[x]
            cat=('so' if sz[a]%2 else 'se') if a==b else ('oo' if sz[a]%2 and sz[b]%2 else 'eo' if (sz[a]+sz[b])%2 else 'ee')
            q=sum(cs[i]==0 for i in {a,b})
            H=sum(cs[i]==1 or (cs[i]==2 and gs[i]==2) for i in range(l) if i not in (a,b))
            kinds=['total','cross' if x%2!=y%2 else 'same']
            if x%2!=y%2 and a!=b and sz[b]%2 and cs[b]==1:kinds.append('special')
            for kind in kinds:hist[l,o,cat,C,q,kind][H,J]+=1
    total=0
    for key,hist0 in hist.items():
        l,o,cat,C,q,kind=key
        rows=exact_distribution(N,*key,N)
        Jmax=max(J for H,J in hist0)
        for H,row in enumerate(rows):
            for J,v in enumerate(row):
                assert v==sum(cnt for (h,j),cnt in hist0.items() if min(2,h)==H and j==J),(N,key,H,J,v)
        assert sum(sum(row) for row in rows)==sum(hist0.values())
        for h in range(4):
            moment=gain_moment(N,*key,h,N)
            for J,v in enumerate(moment):
                assert v==sum(comb(H,h)*cnt for (H,j),cnt in hist0.items() if j==J),(N,key,h,J)
        for J in range(Jmax+1):
            M=[sum(comb(H,h)*cnt for (H,j),cnt in hist0.items() if j==J) for h in range(4)]
            caps=capacities(*M)
            exact=[sum(cnt for (H,j),cnt in hist0.items() if H<=i and j==J) for i in (0,1)]
            for f in (Fraction(1),Fraction(3,7),Fraction(1,3)):
                for mult in (1,2):
                    bins=sieved_bins(caps,f,mult)
                    assert sum(bins)==mult*M[0]*f.numerator//f.denominator
                    assert bins[0]>=mult*exact[0]*f.numerator//f.denominator
                    assert sum(bins[:2])>=mult*exact[1]*f.numerator//f.denominator
        total+=1
    # The new exact raw records preserve every earlier rank/nullity class.
    if N%2==0:
        keys={(l,o,cat,C,kind=='cross') for l,o,cat,C,q,kind in hist if kind in ('cross','same')}
        for l,o,cat,C,cross in keys:
            for d in range(2,N+1):
                old=Counter();new=Counter()
                for r,ex,lo,hi,slo,shi,K,num in refined_records(N,l,o,cat,C,cross,d,N,False):
                    old[r,ex,lo,hi,slo,shi]+=num
                for r,ex,lo,hi,slo,shi,K,num in raw_records(N,l,o,cat,C,cross,d,N):
                    new[r,ex,lo,hi,slo,shi]+=num
                assert old==new,(N,l,o,cat,C,cross,d,old,new)
    return total

def main():
    print('PASS cyclic-word component weights:',words(),flush=True)
    total=sum(literal(N) for N in range(1,7))
    print('PASS exact universal-gain moments and cumulative sieve:',total,'literal metadata classes',flush=True)
if __name__=='__main__':main()
