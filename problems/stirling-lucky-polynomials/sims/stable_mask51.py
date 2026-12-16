#!/usr/bin/env python3
"""Literal and weighted stable-quotient verification, no nonstandard packages."""
from collections import Counter, defaultdict
from math import factorial
import argparse


def words(n):
    if n == 0:
        yield ()
    else:
        for w in words(n-1):
            for p in range(len(w)+1):
                yield w[:p]+(n,n)+w[p:]


def literal(w):
    n=len(w)//2
    occupied=set()
    d=[]
    h=0
    for i,a in enumerate(w):
        b=a
        while b in occupied:
            b+=1
        occupied.add(b)
        d.append(b-a)
        if b>n:
            h|=1<<i
    return tuple(d),h


def step(d,h,p):
    H=(h&((1<<p)-1)).bit_count()
    d2=d[:p]+(H,H+1)+tuple(x+2*((h>>i)&1) for i,x in enumerate(d[p:],p))
    h2=(h&((1<<p)-1))|(3<<p)|((h>>p)<<(p+2))
    return d2,h2&(h2-1)


def inverse(d,h):
    m=len(d)//2
    rank=0
    marks=[]
    for i,x in enumerate(d):
        if (h>>i)&1:
            rank+=1
            assert x>=rank
            if x==rank:
                marks.append((i,rank))
    assert len(marks) in (1,2)
    if len(marks)==1:
        i,r=marks[0]
        assert r==1 and i>0 and d[i-1]==0 and not (h>>(i-1))&1
        p=i-1
        H=0
    else:
        (p,H),(j,r)=marks
        assert j==p+1 and r==H+1
    old_d=d[:p]+tuple(x-2*((h>>i)&1) for i,x in enumerate(d[p+2:],p+2))
    rest=(h&((1<<p)-1))|((h>>(p+2))<<p)
    if H==0:
        return old_d,p,H,(rest,)
    else:
        first=(rest&-rest).bit_length()-1 if rest else len(old_d)
        return old_d,p,H,tuple(rest|(1<<i) for i in range(min(first,p)))


def first(h):
    return (h&-h).bit_length()


def group_weights(weights):
    G=defaultdict(Counter)
    for (d,h),w in weights.items():
        G[d,h&(h-1)][first(h)]+=w
    return G


def grouped_step(G,n):
    result=Counter()
    for (d,r),F in G.items():
        f0=min(F)
        for f,w in F.items():
            h=r|(1<<(f-1))
            for p in range(f):
                child=step(d,h,p)
                assert child not in result
                result[child]=w
        for p in range(f0,2*n+1):
            child=step(d,r|(1<<(f0-1)),p)
            assert child not in result
            result[child]=sum(w for f,w in F.items() if f<=p)
    return result


def literal_checks(max_n):
    weights=Counter({((),0):1})
    mask_witness={}
    for n in range(1,max_n+1):
        nxt=Counter()
        for (d,h),w in weights.items():
            for p in range(2*n-1):
                child=step(d,h,p)
                d0,p0,H,hs=inverse(*child)
                assert (d0,p0)==(d,p) and h in hs
                assert H==(h&((1<<p)-1)).bit_count()
                nxt[child]+=w
        if n>1:
            G=group_weights(weights)
            assert nxt==grouped_step(G,n-1)
            assert len(nxt)==sum(sum(F)+(2*n-1-min(F)) for F in G.values())
            assert max(nxt.values())==max(sum(F.values()) for F in G.values())
        if n<=7:
            direct=Counter()
            for w in words(n):
                s=literal(w)
                direct[s]+=1
                if n==6 and s[0]==(0,1,0,3,0,0,1,3,6,7,7,8):
                    mask_witness.setdefault(s[1],w)
            assert direct==nxt
        full=Counter()
        for (d,h),w in nxt.items():
            full[d]+=w
        G=group_weights(nxt)
        S=max(nxt.values()); T=max(sum(F.values()) for F in G.values())
        assert S==factorial(n//2) and T==factorial((n+1)//2)
        print(n,len(full),len(nxt),len(G),max(full.values()),S,T,sum(nxt.values()),flush=True)
        weights=nxt
    if max_n>=6:
        print('disconnected mask example:',sorted(mask_witness.items()))
        assert set(mask_witness)=={3850,4032}
        assert (3850^4032).bit_count()>2


def canonical_failure():
    by_d=defaultdict(set)
    for w in words(3):
        d,h=literal(w)
        by_d[d].add(h)
    assert sorted(map(len,by_d.values()))==[1]*13+[2]
    d,hs=next((d,hs) for d,hs in by_d.items() if len(hs)>1)
    out_all={step(dd,h,p)[0] for dd,H in by_d.items() for h in H for p in range(7)}
    assert len(out_all)==92
    print('ambiguous order-3 output:',d,sorted(hs))
    for retained in sorted(hs):
        out={step(dd,h,p)[0] for dd,H in by_d.items() for h in (H if dd!=d else {retained}) for p in range(7)}
        missing=sorted(out_all-out)
        print('retained mask',retained,'missing',len(missing),missing)
        assert missing


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--max-n',type=int,default=7)
    args=parser.parse_args()
    print('n M_n A_n B_n F_n S_n T_n total')
    literal_checks(args.max_n)
    canonical_failure()
