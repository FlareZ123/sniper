#!/usr/bin/env python3
"""Independent finite diagnostics: two-local-query exponent. No search is a proof premise."""
from itertools import combinations
from math import comb

def subsets(d,k):
    return [sum(1<<i for i in c) for c in combinations(range(d),k)]

def cuts(d):
    return [x for x in range(1,(1<<d)-1) if x&1]

def mono(e,x,mask):
    return e&x==e or e&(mask^x)==e

def extremal_edges(d):
    m=d//2
    if d%2:
        return subsets(d,m+1)
    return [e for e in subsets(d,m) if e&1]+[e for e in subsets(d,m+1) if not e&1]

def check_extremal(d):
    es=extremal_edges(d)
    mask=(1<<d)-1
    assert len(es)==comb(d,d//2+1)
    for x in cuts(d):
        assert any(mono(e,x,mask) for e in es)
    for e in es:
        assert [f for f in es if mono(f,e,mask)]==[e]
    return len(cuts(d)),len(es)**2

def critical_hypergraphs(d):
    """All inclusion-minimal covers of the cut universe, via incremental transversal generation."""
    mask=(1<<d)-1
    es=[e for e in range(1,mask) if e.bit_count()>=2]
    covers=[sum(1<<i for i,e in enumerate(es) if mono(e,x,mask)) for x in cuts(d)]
    fs={0}
    for c in covers:
        new=set()
        for f in fs:
            if f&c:
                new.add(f)
            else:
                left=c
                while left:
                    b=left&-left
                    new.add(f|b)
                    left-=b
        minimal=[]
        for f in sorted(new,key=lambda x:(x.bit_count(),x)):
            if not any(f&g==g for g in minimal):
                minimal.append(f)
        fs=set(minimal)
    return es,fs

def check_critical(d):
    es,fs=critical_hypergraphs(d)
    mask=(1<<d)-1
    bmax=pairs=0
    for f in fs:
        family=[e for i,e in enumerate(es) if f>>i&1]
        bmax=max(bmax,len(family))
        witnesses=[]
        for e in family:
            x=next(x for x in cuts(d) if [g for g in family if mono(g,x,mask)]==[e])
            witnesses.append(x if e&x==e else mask^x)
        for x,y in combinations(witnesses,2):
            assert x&y and x&y!=x and x&y!=y
            pairs+=1
    assert bmax==comb(d,d//2+1)
    return len(fs),bmax,pairs

if __name__=='__main__':
    c=s=0
    for d in range(3,11):
        ci,si=check_extremal(d)
        c+=ci
        s+=si
        print(f'd={d}: extremal edges={comb(d,d//2+1)}, cuts={ci}, unique monochromatic checks={si}')
    print(f'Extremal construction totals: {c} cuts, {s} edge/digit checks')
    for d in range(3,6):
        print(f'd={d}: critical families, maximum size, witness pairs = {check_critical(d)}')
