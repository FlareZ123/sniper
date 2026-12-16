#!/usr/bin/env python3
"""Exact rank-adaptive quadratic system count; no third-party packages."""
from itertools import combinations
from random import Random


def pairs(d):
    return list(combinations(range(d),2))


def evaluate(p,d,x):
    v=(p&1)^(((p>>1)&x&((1<<d)-1)).bit_count()&1)
    q=p>>(d+1)
    for i,(a,b) in enumerate(pairs(d)):
        v^=((q>>i)&(x>>a)&(x>>b))&1
    return v


def interpolate(d, f):
    c=f(0); l=[f(1<<i)^c for i in range(d)]
    q=[f((1<<i)^(1<<j))^c^l[i]^l[j] for i,j in pairs(d)]
    return c|sum(v<<(i+1) for i,v in enumerate(l))|sum(v<<(d+1+i) for i,v in enumerate(q))


def xor_selected(vs,x):
    a=0
    while x:
        b=x&-x; a^=vs[b.bit_length()-1]; x^=b
    return a


def restrict(p,d,a,bs):
    return interpolate(len(bs), lambda x:evaluate(p,d,a^xor_selected(bs,x)))


def affine_space(rows,d):
    """Rows encoded with RHS at bit 0; return affine origin and basis."""
    b={}
    for x in rows:
        while x>>1:
            i=x.bit_length()-1
            if i not in b: b[i]=x; break
            x^=b[i]
        if x==1: return None
    a=0
    for i in sorted(b):
        if ((b[i]&(1|(a<<1))).bit_count()&1): a^=1<<(i-1)
    bs=[]
    for j in range(1,d+1):
        if j in b: continue
        x=1<<j
        for i in sorted(b):
            if (b[i]&x).bit_count()&1: x^=1<<i
        bs.append(x>>1)
    return a,bs


def gauss(p,d):
    """Sum (-1)^p(x) by exact elimination of a nonzero polar pair."""
    factor=1
    while p>>(d+1):
        q=p>>(d+1); e=(q&-q).bit_length()-1; i,j=pairs(d)[e]
        keep=[1<<a for a in range(d) if a not in (i,j)]
        def f(x):
            y=xor_selected(keep,x); g=evaluate(p,d,y)
            li=evaluate(p,d,y^(1<<i))^g; lj=evaluate(p,d,y^(1<<j))^g
            return g^(li&lj)
        p=interpolate(d-2,f); d-=2; factor*=2
    if p>>1: return 0
    return factor*(1<<d)*(-1 if p&1 else 1)


def exact_count(ps,d,stats=None):
    ps=list(ps)
    while True:
        b={}; aff=[]
        for p in ps:
            while p>>(d+1):
                i=p.bit_length()-1
                if i not in b: b[i]=p; break
                p^=b[i]
            if p>>(d+1)==0 and p: aff.append(p)
        if stats is not None: stats.append((d,len(ps),len(b),len(aff)))
        ps=list(b.values())
        if not aff: break
        ans=affine_space(aff,d)
        if ans is None: return 0
        a,bs=ans; ps=[restrict(p,d,a,bs) for p in ps]; d=len(bs)
    total=sum(gauss(xor_selected(ps,s),d) for s in range(1<<len(ps)))
    assert total%(1<<len(ps))==0
    return total>>len(ps)


def main():
    rng=Random(852208); gchecks=cchecks=0; drops=0
    for d in range(0,9):
        bits=1+d+d*(d-1)//2
        for _ in range(100):
            p=rng.randrange(1<<bits)
            assert gauss(p,d)==sum(1-2*evaluate(p,d,x) for x in range(1<<d))
            gchecks+=1
            ps=[rng.randrange(1<<bits) for _ in range(rng.randrange(0,8))]
            # Inject arbitrary dependent equations and pure affine constraints.
            if ps and rng.randrange(2): ps += [xor_selected(ps,rng.randrange(1<<len(ps)))]
            if rng.randrange(2): ps += [rng.randrange(1<<(d+1))]
            stats=[]; got=exact_count(ps,d,stats)
            expect=sum(all(evaluate(p,d,x)==0 for p in ps) for x in range(1<<d))
            assert got==expect,(d,ps,stats,got,expect)
            cchecks+=1; drops+=len(stats)>1 and stats[-1][2]<stats[0][2]
    # 22 initially nonlinear equations collapse to affine after restricting
    # 22 coordinate equations. This is intentionally outside a practical
    # uncompressed Fourier enumeration (2^44 subsets).
    d=44; ps=[]; pp=pairs(d)
    for i in range(22):
        ps.append(1<<(i+1))
        ps.append((1<<(d+1+pp.index((i,i+22))))^(1<<(i+23)))
    stats=[]; assert exact_count(ps,d,stats)==1
    print('PASS Gauss sums',gchecks,'system counts',cchecks,'iterative rank drops',drops,'large trace',stats)

if __name__=='__main__': main()
