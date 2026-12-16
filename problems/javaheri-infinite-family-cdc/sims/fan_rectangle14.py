#!/usr/bin/env python3
"""Exact bounded-total-spoke check of the hub-fan profile.
For cap N, every cut multiset with total spoke demand <= N is enumerated:
each nonzero hub-normalized mask uses at least one spoke. No bound on
multiplicity beyond the implied bound is introduced. All arithmetic integer.
"""
from collections import defaultdict
from itertools import product
import sys


def moments(mask):
    a,b,c,d = (mask >> i & 1 for i in range(4))
    return (a,b,c,d,a*c,a*d,b*c,a*b,c*d,(a^b)*(c^d))


def profile(p, q, r, s, alpha, beta):
    pa,pb,pc,pd = p
    na,nc = pa-q,pc-q
    LB=max(0,alpha-na,s-nc,alpha+s-pb)
    UB=min(q,alpha,s)
    LD=max(0,r-na,beta-nc,r+beta-pd)
    UD=min(q,r,beta)
    if LB>UB or LD>UD:
        return None
    a,b=alpha-r,s-beta
    C=UB-UD
    k=max(0,UB+UD-q)
    jl=max(LB-UD,C-k)
    ju=min(UB-LD,C+k)
    assert jl<=ju
    gl,gu=min(a,b),max(a,b)
    gap=max(0,gl-ju,jl-gu)
    answer=max(0,b-a)+max(0,q-UB-UD)+gap
    delta=max(jl,min(ju,gl))
    z=min(UB,UD+delta)
    w=z-delta
    assert LB<=z<=UB and LD<=w<=UD
    # Construct exact optimizer using four cells within each nonzero triangle type.
    masks=defaultdict(int)
    for aa,cc,N,bb,dd in ((1,0,na,alpha-z,r-w),
                            (0,1,nc,s-z,beta-w),
                            (1,1,q,z,w)):
        l=bb if aa==0 else N-bb
        rr=dd if cc==0 else N-dd
        t=max(0,l+rr-N)
        for left,right,count in ((1,1,t),(1,0,l-t),(0,1,rr-t),(0,0,N-l-rr+t)):
            assert count>=0
            m=aa+2*(aa^left)+4*cc+8*(cc^right)
            if count: masks[m]+=count
    masks[2]+=pb-alpha-s+z
    masks[8]+=pd-r-beta+w
    assert all(v>=0 for v in masks.values())
    got=tuple(sum(n*moments(m)[j] for m,n in masks.items()) for j in range(10))
    assert got==(*p,q,r,s,alpha,beta,answer), (got,p,q,r,s,alpha,beta,answer)
    return answer


def enumerate_all(cap):
    ms=[moments(m) for m in range(1,16)]
    weights=[sum(v[:4]) for v in ms]
    seen={}
    count=0
    def rec(i,left,vals):
        nonlocal count
        if i==15:
            count+=1
            key=vals[:-1]
            t=vals[-1]
            if key not in seen or t<seen[key]: seen[key]=t
            return
        v=ms[i]
        for n in range(left//weights[i]+1):
            rec(i+1,left-n*weights[i],tuple(a+n*b for a,b in zip(vals,v)))
    rec(0,cap,(0,)*10)
    return seen,count


def run(cap):
    seen,count=enumerate_all(cap)
    base=defaultdict(set)
    for key,t in seen.items():
        p,q,r,s,alpha,beta=key[:4],*key[4:]
        assert profile(p,q,r,s,alpha,beta)==t, (key,t)
        base[key[:7]].add((alpha,beta))
    checked=0
    for key,pairs in base.items():
        p,q,r,s=key[:4],*key[4:]
        pa,pb,pc,pd=p
        na,nc=pa-q,pc-q
        la=max(0,s-nc)
        ua=min(pa,pb,s+na,pb+q-s)
        lb=max(0,r-na)
        ub=min(pc,pd,r+nc,pd+q-r)
        expect=set(product(range(la,ua+1),range(lb,ub+1)))
        assert pairs==expect,(key,pairs,expect)
        # Independent check of graph-distance triangle bounds.
        ac=pa+pc-2*q; ad=pa+pd-2*r; bc=pb+pc-2*s
        xs={pa+pb-2*a for a in range(la,ua+1)}
        ys={pc+pd-2*b for b in range(lb,ub+1)}
        assert xs=={x for x in range((pa+pb)%2,pa+pb+1,2)
                    if max(abs(pa-pb),abs(ac-bc))<=x<=min(pa+pb,ac+bc)}
        assert ys=={y for y in range((pc+pd)%2,pc+pd+1,2)
                    if max(abs(pc-pd),abs(ac-ad))<=y<=min(pc+pd,ac+ad)}
        checked+=len(expect)
    assert checked==len(seen)
    print(f'PASS total_spokes<={cap}: {count} multisets; {len(base)} fixed profiles; {len(seen)} feasible state pairs with exact minimum and constructive witness')

if __name__=='__main__':
    run(int(sys.argv[1]) if len(sys.argv)>1 else 12)
