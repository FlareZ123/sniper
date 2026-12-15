#!/usr/bin/env python3
"""Exact weighted short-increment and mixed-dimensional downset regression.

Checks canonical representatives for actual circle metrics, then checks the
weighted line identity and both budgets on arbitrary higher-dimensional
finite downsets. Finite tests, not the proof for arbitrary real parameters.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
import random


def representatives(P, q, u, theta, beta):
    sections = defaultdict(list)
    integral = D = Q(0)
    for n in range(q):
        anchors = {}
        s = n
        while s <= n+P:
            for b in range(s+1):
                a = s-b
                cost = a+beta*b
                if cost > n+P:
                    continue
                z = (s*u+b*theta) % P
                key = (cost-z,a,b,z)
                if z not in anchors or key < anchors[z]:
                    anchors[z] = key
            s += q
        xs = sorted(anchors)
        pre, suf = [], [None]*len(xs)
        for z in xs:
            key=anchors[z]
            pre.append(min(pre[-1],key) if pre else key)
        for j in reversed(range(len(xs))):
            v,a,b,z = anchors[xs[j]]
            key=(v+P,a,b,z-P)
            suf[j]=min(suf[j+1],key) if j+1<len(xs) else key
        for j,y in enumerate(xs):
            gap=(xs[j+1] if j+1<len(xs) else xs[0]+P)-y
            v,a,b,z=min(pre[j],suf[j+1]) if j+1<len(xs) else pre[j]
            x=y-z
            assert x>=0 and x+gap<=P
            w=x+a+beta*b
            assert w==y+v
            sections[a,b].append((x,x+gap))
            integral+=w*gap+gap*gap/2
            D=max(D,w+gap)
    lengths={}
    for ab,intervals in sections.items():
        end=Q(0)
        for l,h in sorted(intervals):
            assert l==end
            end=h
        lengths[ab]=end
    assert sum(lengths.values())==P*q
    return lengths,integral,D


def weight(p,weights):
    return sum(i*w for i,w in zip(p,weights))


def to_cells(lengths,weights,D):
    cells={}
    for p,l in lengths.items():
        assert l>0 and l+weight(p,weights[1:])<=D
        if p[0]:
            assert l<=1
        for i,k in enumerate(p):
            if k:
                z=list(p);z[i]-=1
                assert lengths.get(tuple(z),0)>=l
        for k in range(int(l)+1):
            h=min(Q(1),l-k)
            if h>0:
                cells[(k,*p)]=h
    return cells


def line_identity(S,weights,T,shift_axis):
    # Split into a full arm and the shifted positive part of the other.
    # Each part has d integer coordinates; verify the exact weighted identity.
    d=len(weights)-1
    line_slacks=[Q(0)]*len(weights)
    for shifted in (False,True):
        part=[p for p in S if bool(p[shift_axis])==shifted]
        if not part:
            continue
        axes=[i for i in range(len(weights)) if i!=(1-shift_axis if shifted else shift_axis)]
        assert len(axes)==d
        slacks=Q(0)
        for i in axes:
            lines=defaultdict(list)
            for p in part:
                lines[p[:i]+p[i+1:]].append(p)
            for points in lines.values():
                coord=sorted(p[i] for p in points)
                low=int(shifted and i==shift_axis)
                assert coord==list(range(low,coord[-1]+1))
                s=T-max(weight(p,weights) for p in points)
                assert s>=0
                slacks+=len(points)*s
                line_slacks[i]+=len(points)*s
        assert (d+1)*sum(weight(p,weights) for p in part)==d*T*len(part)+int(shifted)*len(part)-slacks
    return line_slacks


def check(lengths,weights,D,integral=None):
    d=len(weights)-1
    cells=to_cells(lengths,weights,D)
    V=sum(cells.values())
    W=sum(l*weight(p,weights)+l*l/2 for p,l in cells.items())
    if integral is not None:
        assert W==integral
    J=W-Q(d,d+1)*D*V
    endpoints=sorted({Q(0),Q(1),*cells.values()})
    overlap=Q(0)
    parallel=Q(0)
    other=[Q(0)]*(d-1)
    for l,h in zip(endpoints,endpoints[1:]):
        rho=(l+h)/2
        S=[p for p,t in cells.items() if t>rho]
        counts=[sum(p[i]>0 for p in S) for i in (0,1)]
        shift_axis=0 if counts[0]<=counts[1] else 1
        ss=line_identity(S,weights,D-rho,shift_axis)
        parallel+=(h-l)*(ss[0]+ss[1]-rho*len(S))
        for i in range(d-1):
            other[i]+=(h-l)*ss[i+2]
        overlap+=(h-l)*min(counts)
    assert (d+1)*J==overlap-parallel-sum(other)
    assert parallel>=0
    halfsquares=sum(l*l/2 for l in cells.values())
    assert all(v>=halfsquares for v in other)
    A=sorted((l,p) for p,l in cells.items() if p[1]>0)[::-1]
    B=sorted((l,p) for p,l in cells.items() if p[0]>0)[::-1]
    used=set()
    paired_partial=False
    assert overlap==sum(min(l,h) for (l,p),(h,z) in zip(A,B))
    for (l,p),(h,z) in zip(A,B):
        support=z if h==1 else (0,0,*z[2:])
        assert cells[support]==1 and support not in used and p not in used
        assert (1+l*l)/2>=min(l,h)
        paired_partial |= h<1
        used.update((p,support))
    assert any(p not in used for p in cells)
    assert J<0
    if paired_partial:
        assert -(d+1)*J>=Q(1,4)
    else:
        assert -(d+1)*J>=cells[(0,)*len(weights)]**2/2
    return J


def main():
    seen=set()
    best=Q(0)
    for q,P,phase,beta,theta in product(range(1,5),
            (Q(1,2),Q(3,2),Q(3),Q(7,2),Q(7),Q(11)),
            (Q(0),Q(1,7),Q(1,3),Q(3,4)),
            (Q(1),Q(7,6),Q(4,3),Q(3,2),Q(7,4),Q(2)),
            (Q(1,6),Q(1,3),Q(1,2),Q(3,4),Q(1))):
        theta%=P
        if beta>1+theta:
            continue
        u=P*phase
        key=(P,q,u,beta,theta)
        if key in seen:
            continue
        seen.add(key)
        lengths,W,D=representatives(P,q,u,theta,beta)
        assert all(l<=theta for p,l in lengths.items() if p[0]>0)
        check(lengths,(Q(1),Q(1),beta),D,W)
        best=max(best,W/(P*q*D))
    rng=random.Random(96002)
    ncases=0
    for d in (2,3,4,5):
        for _ in range(120):
            weights=(Q(1),Q(1),*(Q(rng.randrange(5,16),5) for i in range(d-1)))
            lengths={}
            for _ in range(rng.randrange(1,8)):
                p=tuple(rng.randrange(4) for i in range(d))
                l=Q(rng.randrange(1,6 if p[0] else 21),5)
                for z in product(*(range(k+1) for k in p)):
                    lengths[z]=max(lengths.get(z,0),l)
            D=max(weight(p,weights[1:])+l for p,l in lengths.items())
            D+=Q(rng.randrange(5),7)  # allow non-tight declared diameter too
            check(lengths,weights,D)
            ncases+=1
    print('PASS weighted circle cases:',len(seen),'largest sampled ratio:',best)
    print('PASS arbitrary weighted downsets, dimensions 3 through 6:',ncases)


if __name__=='__main__':
    main()
