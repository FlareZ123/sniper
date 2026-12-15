#!/usr/bin/env python3
"""Independent direct census of chronology-conditioned least prefix boards.
No backward recurrence: characterize a full demanded extension that preserves
all K+1 selected source sites, then count canonical age assignments.
"""
from math import comb,perm
from functools import lru_cache
import argparse
@lru_cache(None)
def pattern_count(b,k,O):
    o=min(b,O)
    def ff(a,j):return perm(a,j) if 0<=j<=a else 0
    return sum(comb(k,j)*ff(o,j)*ff(b-o,k-j)*ff(b-k,o-j) for j in range(min(k,o)+1))
def direct_detail(n,t,L,K,B,QLOW,CHRONO,p,S,m):
    b=m.bit_count();G=n-L
    assert S.bit_count()==b and b<=L and p-b<=G
    if not B or b<=K:return min(b,K)
    tmp=m
    for _ in range(K):tmp&=tmp-1
    z=(tmp&-tmp).bit_length()-1
    if z>=B:return K
    missing=((1<<QLOW)-1)&~m
    if missing&((1<<(z+1))-1):return K
    # New visible positions must all exceed z, and include missing demanded low sites.
    vlo=max(0,t-b-G,missing.bit_count());vhi=min(t-p,L-b,L-1-z-(b-K-1))
    R=(1<<CHRONO)-1
    for shift in range(1+int(p<t)):
        fixed=((1<<p)-1)<<shift;ones=S<<shift
        if R&fixed&~ones:continue
        required=(R&~fixed).bit_count()
        if max(vlo,required)<=vhi:return K+1
    return K

def census(n,t,L,K,O,B,QLOW,CHRONO):
    G=n-L;masks=[[] for _ in range(t+1)]
    for m in range(1<<L):
        b=m.bit_count()
        if b<=t:masks[b].append(m)
    # Group chronological masks by number of visible sites and minimum
    # required new visible slots to meet the demand, allowing final oldest insertion.
    full=total=0;R=(1<<CHRONO)-1
    for p in range(t+1):
        groups={}
        for S in range(1<<p):
            b=S.bit_count()
            if b>L or p-b>G:continue
            vreq=t+1
            for shift in range(1+int(p<t)):
                fixed=((1<<p)-1)<<shift
                if not R&fixed&~(S<<shift):vreq=min(vreq,(R&~fixed).bit_count())
            groups[b,vreq]=groups.get((b,vreq),0)+1
        for (b,vreq),count in groups.items():
            base=pattern_count(b,min(b,K),O);extra=0
            if B and b>K and vreq<=t-p:
                for m in masks[b]:
                    tmp=m
                    for _ in range(K):tmp&=tmp-1
                    z=(tmp&-tmp).bit_length()-1
                    if z>=B:continue
                    missing=((1<<QLOW)-1)&~m
                    if missing&((1<<(z+1))-1):continue
                    if max(0,t-b-G,missing.bit_count(),vreq)<=min(t-p,L-b,L-1-z-(b-K-1)):extra+=1
            z=count*(len(masks[b])*base+extra*(pattern_count(b,min(b,K+1),O)-base))
            total+=z
            if p==t:full+=z
    return full,total

def test():
    # Explicit backward closure, independent of direct extension criterion.
    import random
    random.seed(124)
    for _ in range(100):
        n=random.randrange(3,9);t=random.randrange(1,n);L=random.randrange(1,n+1);K=random.randrange(0,t+1);B=random.randrange(L+1);QLOW=random.randrange(B+1);CHRONO=random.randrange(t+1);O=random.randrange(t+1);G=n-L
        detail={};mask=(1<<t)-1
        def rot(S):return ((S<<1)&mask)|(S>>(t-1))
        for p in range(t,-1,-1):
            for S in range(1<<p):
                b=S.bit_count()
                if b>L or p-b>G:continue
                for m in range(1<<L):
                    if m.bit_count()!=b:continue
                    extra=p==t and B and (m&((1<<B)-1)).bit_count()>=K+1 and (m&((1<<QLOW)-1))==((1<<QLOW)-1) and (S&((1<<CHRONO)-1))==((1<<CHRONO)-1)
                    k=min(b,K+bool(extra))
                    if p<t:
                        if p-b<G:
                            k=max(k,detail[p+1,S,m])
                            if p==t-1:k=max(k,detail[t,rot(S),m])
                        for y in range(L):
                            if m>>y&1:continue
                            T=S|(1<<p);M=m|(1<<y);r=(m&((1<<y)-1)).bit_count();l=detail[p+1,T,M];k=max(k,l-(r<l))
                            if p==t-1:l=detail[t,rot(T),M];k=max(k,l-(r<l))
                    assert k==direct_detail(n,t,L,K,B,QLOW,CHRONO,p,S,m),(n,t,L,K,B,QLOW,CHRONO,p,S,m,k)
                    detail[p,S,m]=k
        full=sum(pattern_count(m.bit_count(),k,O) for (p,S,m),k in detail.items() if p==t);total=sum(pattern_count(m.bit_count(),k,O) for (p,S,m),k in detail.items());assert (full,total)==census(n,t,L,K,O,B,QLOW,CHRONO)
    print('PASS 100 random explicit-backward vs direct-extension board censuses')
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('params',nargs='*',type=int);a=ap.parse_args();print(census(*a.params)) if a.params else test()
