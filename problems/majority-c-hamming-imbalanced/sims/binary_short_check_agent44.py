#!/usr/bin/env python3
"""Independent exact support-charge checks, and constructive regression."""
from fractions import Fraction
from itertools import product
from math import prod

def histograms(t):
    n=1<<t
    adj=[sum(1<<(i^(1<<j)) for j in range(t)) for i in range(n)]
    hist=set()
    for mask in range(1,1<<n):
        ds=[0]*(t+1)
        for i in range(n):
            if mask>>i&1: ds[(mask&adj[i]).bit_count()]+=1
        hist.add(tuple(ds))
    return hist

def slice_weight(saturated,h,d):
    degree=max(0,sum(n-1 for n in saturated)+h-1-d)
    factors=[]
    for n in (*saturated,h+1):
        take=min(degree,n-1)
        factors.append(take+1)
        degree-=take
    assert degree==0
    return Fraction(prod(factors),prod(saturated))

def verify_charges():
    tested=0
    for t in range(1,5):
        H=histograms(t)
        print('Q',t,'distinct histograms',len(H),flush=True)
        for ds in H:
            m=sum(ds)
            if m<2: continue
            for a in range(1,t+1):
                assert not (sum(ds[a:]) and m<2**a and sum(ds[:a])<a),(t,ds,a)
        for h in range(3,10):
            for sat in [(),(h+1,),(h+3,h+1),(2*h+3,h+2,h+1)]:
                w=[slice_weight(sat,h,d) for d in range(t+1)]
                for ds in H:
                    m=sum(ds)
                    if m<2: continue
                    W=sum(c*x for c,x in zip(ds,w))
                    for a in range(1,h):
                        r=h-a
                        if m>=2**a: assert W>=2**a*r,(t,h,sat,ds,a,W)
                        if a==1: continue
                        ch=sum(c*x/(h+r if d<a else r*2**a) for d,(c,x) in enumerate(zip(ds,w)))
                        assert ch>=1,(t,h,sat,ds,a,ch)
                        tested+=1
    print('Exact charge inequalities:',tested,flush=True)

def capacitated(shape,h,a):
    if not shape or not a: return []
    m,*tail=shape
    b,r=divmod(m*a,h)
    if not tail:
        return [(frozenset(((j*h+k)%m,) for k in range(h)),j) for j in range(b)]
    lift=[(frozenset((label,)+p for p in C),b) for C,label in capacitated(tail,h,r)]
    taken={p for C,_ in lift for p in C}
    blocks=list(lift)
    for y in product(*(range(n) for n in tail)):
        occ={i for i in range(m) if (i,)+y in taken}
        T=set(occ)
        if len(T)<r: T.add(m-1)
        assert len(T)==r
        seq=sorted(set(range(m))-T)+sorted(T)
        for j in range(b):
            C=frozenset((seq[(j*h+k)%m],)+y for k in range(h))
            assert len(C)==h
            blocks.append((C,j))
    return blocks

def construct(sat,long,h,t):
    p,r=divmod(prod(long),h)
    a=h-r
    blocks=[C for C,_ in capacitated(long,h,1)]
    assert len(blocks)==p
    points=set(product(*(range(n) for n in long)))
    used=set().union(*blocks)
    holes=points-used
    assert len(holes)==r
    assert sum(len({x[j] for x in holes})>1 for j in range(len(long)))<=1
    layers=list(product(range(2),repeat=t))
    C=[]
    if r and a<=t:
        for y in layers:
            C.extend({x+y for x in B} for B in blocks)
        for y in product(range(2),repeat=t-a):
            C.append({x+y+z for x in holes for z in product(range(2),repeat=a)})
    else:
        local=[set(B) for B in blocks]
        for x in holes:
            i=next(i for i,B in enumerate(local) if all(z[1:]==x[1:] for z in B))
            local[i].add(x)
        for y in layers: C.extend({x+y for x in B} for B in local)
    pred=(1<<t)*p+((1<<(t-a)) if r and a<=t else 0)
    assert len(C)==pred
    shape=(*sat,*long,*([2]*t))
    D=sum(n-1 for n in sat)+h-1
    allpts=set(product(*(range(n) for n in shape)))
    seen=set()
    for B in C:
        X={v+x for v in product(*(range(n) for n in sat)) for x in B}
        assert not (seen&X)
        seen|=X
        for x in X:
            count=sum(x[:j]+(v,)+x[j+1:] in X for j,n in enumerate(shape) for v in range(n) if v!=x[j])
            assert count>=D,(shape,D,x,count)
    assert seen==allpts

def verify_constructions():
    count=0
    for h in range(3,8):
        for t in range(1,7):
            for long in [(h+1,),(2*h-1,),(h+2,h),(h+3,h+1)]:
                for sat in [(),(h+3,)]:
                    if prod(sat+long)*2**t>20000: continue
                    construct(sat,long,h,t)
                    count+=1
    print('Constructed and directly verified',count,'full graph partitions',flush=True)

if __name__=='__main__':
    verify_charges()
    verify_constructions()
