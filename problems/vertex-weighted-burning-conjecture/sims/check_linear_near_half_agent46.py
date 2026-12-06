#!/usr/bin/env python3
"""Construct the linear-strip weighted-path terminal cover and check literal distances.

Uses the literal independent verifier from check_near_half_terminal_agent46.py.
No reliance on a solver, rounding, or floating point.
"""
from random import Random
from collections import Counter
from check_near_half_terminal_agent46 import pack, verify, excesses


def construct(w, L, c):
    n = len(w)
    B = 2*L+c
    assert n > 0 and c >= 1 and L >= 256*c
    assert all(v >= L for v in w[:-1]) and w[-1] >= 1
    assert sum(w[:-1]) <= B*B-1
    if n <= B:
        return [(i,i,i,i+1) for i in range(n)], 'singleton'
    if n == B+1:
        i = next(i for i in range(n-1) if w[i] < B)
        plan = [(B-1,i,i,i+2)]
        plan.extend((r,v,v,v+1) for r,v in enumerate(j for j in range(n) if j not in (i,i+1)))
        return plan, 'pair'
    occupied = [False]*n
    plan = []
    def add(radius,center,lo,hi):
        assert 0<=lo<=center<hi<=n and not any(occupied[lo:hi])
        occupied[lo:hi] = [True]*(hi-lo)
        plan.append((radius,center,lo,hi))
    m = 0
    branch = 'medium-window'
    if n > 2*B+1:
        x = n-2*B
        assert 2 <= x <= 2*c+c*c//L+1
        p = [w[i+1]+w[i+2]-2*L for i in range(n-3)]
        def quads(m):
            if m>c:
                return None
            return pack((i for i,v in enumerate(p) if v<=c-m),4,m)
        def quints(m):
            return pack((i for i in range(len(p)-1) if max(p[i],p[i+1])<=c-m),5,m)
        if x < 64:
            q,odd=divmod(x,2)
            if not odd:
                m=q
                a=quads(m)
                assert a is not None
                for j,i in enumerate(a): add(B-1-j,i+1,i,i+4)
                branch='small-even-quads'
            else:
                m=q+1
                a=quads(m)
                if a is not None:
                    for j,i in enumerate(a): add(B-1-j,i+1,i,i+4)
                    branch='small-odd-quads'
                else:
                    m=q
                    a=quints(m)
                    assert a is not None
                    for j,i in enumerate(a): add(B-1-j,i+2,i,i+(5 if j==0 else 4))
                    branch='small-odd-quints'
        else:
            m4=(9*x+15)//16
            m5=(3*x+7)//8
            a=quads(m4)
            if a is not None:
                m=m4
                for j,i in enumerate(a): add(B-1-j,i+1,i,i+4)
                branch='large-quads'
            else:
                m=m5
                a=quints(m)
                assert a is not None, (L,c,n,x,m4,m5)
                for j,i in enumerate(a): add(B-1-j,i+2,i,i+5)
                branch='large-quints-too-many' if m4>c else 'large-quints-failed-quads'
        s=2*(B-m)-(n-sum(occupied))
        assert 0<=s<=m and (x<64 or 8*s>=x)
    Bp=B-m
    left=n-sum(occupied)
    d=left-Bp
    assert d>0
    T=(d+1)//2
    e=2*T-d
    cand=[(i,i-1,i+2) for i in range(1,n-1) if not any(occupied[i-1:i+2])]
    if e:
        i=next(i for i in range(n-1) if not occupied[i] and not occupied[i+1] and (i==0 or occupied[i-1]))
        cand.append((i,i,i+2))
    cand.sort()
    for ph in range(3):
        chosen=sorted(cand[ph::3],key=lambda v:w[v[0]])[:T]
        if len(chosen)==T and all(w[i]<=Bp-T+j for j,(i,_,_) in enumerate(chosen)):
            for j,(i,lo,hi) in enumerate(chosen): add(Bp-T+j,i,lo,hi)
            break
    else: raise AssertionError(('Hall',L,c,n,branch))
    rest=[i for i in range(n) if not occupied[i]]
    assert len(rest)<=Bp-T
    for r,i in enumerate(rest): add(r,i,i,i+1)
    return plan,branch


def main():
    rng=Random(4612060525)
    counts=Counter()
    max_n=0
    for c in [1,2,3,7,15,16,30,31,32,33,40,47,63,64,65,96,128,255,256,257,512]:
        L=256*c
        B=2*L+c
        xmax=2*c+(c*c-1)//L+1
        if c<=16: xs=list(range(2,xmax+1))
        else: xs=sorted(set([2,3,4,5,61,62,63,64,65,66,c,2*c-1,2*c,2*c+1,xmax]+[rng.randint(2,xmax) for _ in range(7)]))
        ns=[1,B,B+1,B+2,2*B-1,2*B,2*B+1]+[2*B+x for x in xs if x<=xmax]
        for n in ns:
            E=B*B-1-L*(n-1)
            assert E>=0
            for style in range(7 if c<=65 else 4):
                w=[L+v for v in excesses(rng,E,n-1,style)]+[[1,L,B*B+1][(n+style)%3]]
                plan,branch=construct(w,L,c)
                verify(w,B,plan)
                counts[branch]+=1
                max_n=max(max_n,n)
        print('c',c,'cumulative',sum(counts.values()),dict(counts),flush=True)
    print('PASS',sum(counts.values()),'literal covers/timed checks; max order',max_n,dict(counts))

if __name__=='__main__': main()
