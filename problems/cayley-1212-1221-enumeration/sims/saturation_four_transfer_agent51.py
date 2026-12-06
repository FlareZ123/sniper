#!/usr/bin/env python3
"""Finite-state max-insertion transfer for saturated regular quadruple words.

State = (e, delta, R), where e = number constrained endpoints,
delta = number labels minus number constrained interiors,
R = ordered eligible gap list; -1 denotes empty-active gap, otherwise
R[i] is rightmost eligible gap intersecting gap i's nonempty active set.
Indices zero-based. E bound e_max is the requested final endpoint budget.
"""
from collections import Counter, deque
from itertools import combinations_with_replacement
from functools import lru_cache
import sys,time

START=(0,0,(-1,))

@lru_cache(maxsize=None)
def locs(n):
    return tuple(combinations_with_replacement(range(n),4))

def transfer(state, budget=3):
    e,delta,R=state
    n=len(R); Q=n-R.count(-1); empty=[r<0 for r in R]
    out=Counter()
    for loc in locs(n):
        I,J=loc[0],loc[-1]
        a=(not empty[I])+(not empty[J])
        ep=e+a
        if ep>budget: continue
        qs=[]; es=[]; good=True
        for g in loc:
            if empty[g]:
                if not es or es[-1]!=g: es.append(g)
            else:
                if qs and g<=R[qs[-1]]:
                    good=False; break
                qs.append(g)
        if not good: continue
        c=len(qs); f=len(es)
        dp=delta+1-c+a
        if not 1<=dp<=budget+1: continue
        Qp=Q+4-f-2*c
        Dp=Qp+ep-dp
        if Dp>3*dp-1: continue
        # r' = number of components. Empty gaps in [I,J] are removed,
        # and a selected empty gap yields one boundary gap on each
        # appropriate extremal side.
        rp=R.count(-1)-1-sum(empty[g] for g in range(I,J+1))+empty[I]+empty[J]
        if not 1<=rp<=dp or Dp<dp+rp: continue
        counts=Counter(loc)
        orig=[]; activeb=[]
        for i in range(n):
            mult=counts.get(i,0)
            if empty[i]:
                if mult:
                    if i==I: orig.append(-1);activeb.append(False)
                    for _ in range(mult-1):
                        orig.append(-2);activeb.append(True)
                    if i==J: orig.append(-1);activeb.append(False)
                elif not I<i<J:
                    orig.append(-1);activeb.append(False)
            elif not mult:
                orig.append(i);activeb.append(I<i<J)
        assert orig.count(-1)==rp+1 and len(orig)-rp-1==Qp
        # old Q indices to new right thresholds: skip deleted gaps.
        bmax=max((j for j,v in enumerate(activeb) if v),default=-1)
        S=[]
        for j,i in enumerate(orig):
            if i==-1: S.append(-1);continue
            if i==-2: rr=bmax
            else:
                rr=j
                for jj in range(j+1,len(orig)):
                    ii=orig[jj]
                    if ii>R[i]: break
                    if ii>=0: rr=jj
                if activeb[j]: rr=max(rr,bmax)
            assert rr>=j
            S.append(rr)
        out[(ep,dp,tuple(S))]+=1
    return out

def accept(state):
    e,d,R=state
    # F=3k-2 iff D=2. Here Q+e-d = D.
    return state!=START and len(R)-R.count(-1)+e-d==2

def bfs(budget=3,cap=None):
    seen={START:0}; states=[START]; arcs=[]
    for i,s in enumerate(states):
        if i%5000==0: print("bfs",i,len(states),flush=True)
        a={}
        for t,w in transfer(s,budget).items():
            if t not in seen:
                seen[t]=len(states);states.append(t)
            a[seen[t]]=w
        arcs.append(a)
        if cap is not None and i>=cap: break
    return states,arcs

def counts(states,arcs,N):
    v={0:1}; result=[]
    accepted=[(i,s[0]) for i,s in enumerate(states) if accept(s)]
    for k in range(1,N+1):
        vv=Counter()
        for i,wi in v.items():
            for j,wj in arcs[i].items(): vv[j]+=wi*wj
        v=vv
        t=[0]*4
        for i,e in accepted:t[e]+=v.get(i,0)
        result.append(t)
    return result

def core(states,arcs):
    rev=[[] for _ in states]
    for i,aa in enumerate(arcs):
        for j in aa:rev[j].append(i)
    back={i for i,s in enumerate(states) if accept(s)}
    queue=deque(back)
    while queue:
        for i in rev[queue.popleft()]:
            if i not in back:back.add(i);queue.append(i)
    order=sorted(back)
    mp={i:j for j,i in enumerate(order)}
    return [states[i] for i in order],[{mp[j]:w for j,w in arcs[i].items() if j in mp} for i in order]


def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):r[i+j]+=a*b
    return r

def shifted(a, n, scale=1):
    return [0]*n+[scale*x for x in a]

P=[
    [0,1],
    shifted([1],3,12),
    shifted([3,-112,1560,-9504,19440],4,6),
    shifted([19,-1923,83780,-2063872,31735848,-317105408,
             2075941248,-8745910272,22561873920,-32036290560,
             19110297600],5,2)
]
FACTORS=[
    [6],
    [4,12],
    [2,6,6,10,12,18],
    [4,4,6,6,8,10,12,12,16,18,24]
]
def verify_rational(states,arcs):
    # For q(z)=sum q_i z^i and a_n=uM^n v, the convolution
    # b_n=sum q_i a_{n-i}, n>=deg q, is a scalar matrix-power
    # sequence, hence satisfies the monic degree-N characteristic
    # recurrence by Cayley-Hamilton.  N consecutive zeros after
    # the proposed numerator degree prove all future coefficients.
    qlist=[]
    for fac in FACTORS:
        q=[1]
        for x in fac:q=mul(q,[1,-x])
        qlist.append(q)
    N=len(states)
    last=max(max(len(p),len(q)) for p,q in zip(P,qlist))+N-1
    seq=[[0,0,0,0]]+counts(states,arcs,last)
    for e,(p,q) in enumerate(zip(P,qlist)):
        for n in range(last+1):
            v=sum(q[j]*seq[n-j][e] for j in range(min(n,len(q)-1)+1))
            assert v==(p[n] if n<len(p) else 0),(e,n,v)
    return seq

def main():
    states,arcs=bfs(3)
    print("full graph",len(states),sum(map(len,arcs)),flush=True)
    assert (len(states),sum(map(len,arcs)))==(19416,366979)
    states,arcs=core(states,arcs)
    print("coaccessible graph",len(states),sum(map(len,arcs)),flush=True)
    assert (len(states),sum(map(len,arcs)))==(50,196)
    seq=verify_rational(states,arcs)
    assert seq[1:8]==[
        [1,0,0,0],[6,0,0,0],[36,12,0,0],[216,192,18,0],
        [1296,2496,300,38],[7776,30720,5112,714],
        [46656,371712,91632,12168]]
    for k,t in enumerate(seq[:21]):print(k,*t)
    print("PASS exact rational functions, all four endpoint strata",flush=True)

if __name__=='__main__':main()
