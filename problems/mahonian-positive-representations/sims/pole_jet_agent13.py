#!/usr/bin/env python3
"""Exact near-critical pole bound and first-jet test for narrow MAK.
Run with no arguments for the finite diagnostic; --vector takes 50 integer
weights followed by --tier p (default 1). The mathematical proof is separate.
"""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import permutations
from math import comb, isqrt
import argparse
import random

from rank_run_transfer_agent124 import (
    Automaton, ORDERS, TYPES, TYPE, T, P, S, chamber_bounds,
    homogeneous_slopes, literal, shape_order, shapes, reversed_negative,
)

def mex(loop):
    k = 0
    while k in loop:
        k += 1
    return k

def f(r, p):
    if r <= p:
        return p-r
    return (r-p)*(r-p-1)//2

def chamber_data(W):
    slopes = {(o, g): t for o, g, t in homogeneous_slopes(W)}
    if min(slopes.values()) < 0:
        raise ValueError("negative homogeneous slope")
    data = {}
    for o, B, C in chamber_bounds(W):
        markers = (0, 1, 3) if o.index(2)>o.index(3) else (0, 1)
        E = sum(slopes[o, o.index(marker)] == 0 for marker in markers)
        data[o] = B, C, E
    return data

def shape_lb(sh, p, B, C, E):
    r = len(sh)
    return (f(r,p) + sum(min(p,r-i) for i,l in enumerate(sh) if l<4)
            -(6*r-4)*B+C-E*p)

def run_cutoff(data, p, K):
    # For r<p the bound p-1 suffices. For r>=p use the exact
    # nonnegative upper root in d=r-p, with integer square root.
    R = p-1
    for B,C,E in data.values():
        u = 12*B+1
        v = 2*K+(12*B+2*E)*p-8*B-2*C
        disc = u*u+4*v
        if disc < 0:
            continue
        d = (u+isqrt(disc))//2
        if d >= 0 and d*d-u*d <= v:
            R = max(R,p+d)
    return R

def denom(loop,p,c):
    # D/q^min(p,mex) = D0*(1+gamma*q+...) .
    ell=mex(loop)
    if ell<p:
        return Fraction(1), Fraction(-int(ell+1 in loop))+c*int(ell==p-1 and ell>0)
    if ell==p:
        return 1+c,(c*int(p>=2)-int(p+1 in loop))/(1+c)
    return c,1+Fraction(int(ell==p+1),1)/c

def shape_jet(A,p,cs):
    """Return pairs of exact jet coefficients, one per positive rational c.
    This checks the minimum exponent, even if some individual edge weights
    are negative, before truncating with nonnegative reduced costs.
    """
    @lru_cache(None)
    def succ(s):
        return tuple(A.successors(s))
    @lru_cache(None)
    def loops(s):
        ws=[e for u,e,_,_ in succ(s) if u==s]
        assert len(ws)==len(set(ws))
        return frozenset(ws)
    @lru_cache(None)
    def dist(s):
        if A.terminal(s):
            return 0
        reward=min(p,mex(loops(s)))
        vals=[]
        for u,e,_,_ in succ(s):
            if u==s:
                continue
            d=dist(u)
            if d is not None:
                vals.append(e-reward+d)
        if not vals:
            return None
        if any(e<0 for e in loops(s)):
            raise ValueError("negative viable loop")
        return min(vals)
    d0=dist(A.start)
    if d0 is None:
        return [(Fraction(0),Fraction(0)) for c in cs],dist.cache_info().currsize
    start=A.const+p+d0
    if start<0:
        raise ValueError(("negative pole exponent", A.sh, A.order, p, start))
    if start>1:
        return [(Fraction(0),Fraction(0)) for c in cs],dist.cache_info().currsize
    out=[]
    for c in cs:
        z1=-1-c*int(p==1)
        @lru_cache(None)
        def walk(s):
            if A.terminal(s):
                return Fraction(1),Fraction(0)
            reward=min(p,mex(loops(s)))
            a,b=Fraction(0),Fraction(0)
            for u,e,_,_ in succ(s):
                if u==s:
                    continue
                d=dist(u)
                if d is None:
                    continue
                red=e-reward+d-dist(s)
                assert red>=0
                if red>1:
                    continue
                x,y=walk(u)
                if red==0:
                    a+=x
                    b+=y+z1*x
                else:
                    b+=x
            D0,gamma=denom(loops(s),p,c)
            return a/D0,(b-gamma*a)/D0
        a,b=walk(A.start)
        out.append((c*a,c*b) if start==0 else (Fraction(0),c*a))
        walk.cache_clear()
    return out,dist.cache_info().currsize

def first_jet(W,p,cs):
    cs=tuple(Fraction(c) for c in cs)
    assert p>=1 and cs and min(cs)>0
    data=chamber_data(W)
    R=run_cutoff(data,p,1)
    out=[[Fraction(0),Fraction(0)] for c in cs]
    visited=states=0
    for r in range(1,R+1):
        for sh in shapes(r):
            for o in ORDERS:
                if shape_lb(sh,p,*data[o])>1:
                    continue
                ss,ns=shape_jet(Automaton(sh,o,W),p,cs)
                visited+=1
                states+=ns
                for q,(a,b) in zip(out,ss):
                    q[0]+=a
                    q[1]+=b
    return tuple(map(tuple,out)),(R,visited,states)

def trace_bound(w,W,data):
    # Reconstruct the loop-free rank history of the literal permutation,
    # retaining the four anchors. Verify the zero-loop boundary lemma at
    # every state of this actual path and the stronger, actual-H bound.
    sh,o=shape_order(w)
    A=Automaton(sh,o,W)
    runs=[[]]
    for x in w:
        if runs[-1] and x<runs[-1][-1]:
            runs.append([])
        runs[-1].append(x)
    labels={x:(i,j) for i,run in enumerate(runs) for j,x in enumerate(run)}
    r=len(sh)
    a,b,c,d=w[0],w[1],w[-2],w[-1]
    s=A.start
    base=A.const
    base_labels=[]
    states=[]
    zero_states=0
    for x in sorted(w):
        i,j=labels[x]
        bulk=len(runs[i])>=4 and 2<=j<len(runs[i])-2
        ss=list(A.successors(s))
        options=[(u,e) for u,e,ri,bb in ss if (ri,bb)==(i,bulk)]
        assert len(options)==1
        u,e=options[0]
        if u==s:
            continue
        loop={e0:ri for t,e0,ri,_ in ss if t==s}
        assert len(loop)==sum(t==s for t,*_ in ss) and min(loop,default=0)>=0
        m=mex(loop)
        if m:
            zero_states+=1
            i0=loop[0]
            seen=sum(s[k][0]>=h for k,h in A.roles)
            y=2*seen
            aa,bb,cc,dd=A.av
            forced=set()
            if aa>bb and aa>y:
                forced.add(labels[a][0])
            if cc>dd and dd>y:
                forced.add(labels[d][0])
            if bb>y:
                forced.add(labels[b][0])
            unfinished={k for k,t in enumerate(s) if t[0]==0 or
                        (k<i0 and 0<t[0]<sh[k])}
            assert forced==unfinished,(w,o,s,forced,unfinished)
            active=[k for k,t in enumerate(s) if 0<t[0]<sh[k]]
            start=active.index(i0)
            assert [loop[j0] for j0 in range(m)]==active[start:start+m]
            if i in unfinished:
                assert x in (a,b,d)
        states.append((m,loop.get(0),loop,i,s))
        base_labels.append(i)
        base+=e
        s=u
    assert A.terminal(s)
    br=[[] for _ in sh]
    for rank,i in enumerate(base_labels,1):
        br[i].append(rank)
    bw=tuple(x for run in br for x in run)
    assert shape_order(bw)==(sh,o) and literal(bw,W)==base
    H=base-literal(bw,[0]*50)
    B,C,E=data[o]
    assert H>=-(6*r-4)*B+C
    for p in (1,2,3,5,8,13):
        e=base+p-sum(min(p,m) for m,*_ in states)
        J=set()
        for m,_,loop,i,s0 in states:
            if i in [loop[j0] for j0 in range(min(p,m))]:
                assert sh[i]==4 and s0[i][0]==2
                assert i not in J
                J.add(i)
        strong=f(r,p)+sum(min(p,r-i) for i in range(r) if i not in J)+H-E*p
        assert e>=strong>=shape_lb(sh,p,B,C,E),(w,W,p,e,strong)
        if e<=1:
            assert r<=run_cutoff(data,p,1)
    return zero_states

def selftest():
    rng=random.Random(134169)
    zero=[0]*50
    sep=zero.copy()
    sep[P+TYPE[(2,3,1)]]=1
    sep[S+TYPE[(1,3,2)]]=-1
    assert reversed_negative(sep)==tuple(sep)
    vectors=[zero,sep]
    for _ in range(5):
        W=[rng.randrange(-3,4) for _ in range(50)]
        W[T]-=min(t for _,_,t in homogeneous_slopes(W))
        assert min(t for _,_,t in homogeneous_slopes(W))==0
        vectors.append(W)
    counts=Counter()
    for i,W in enumerate(vectors):
        data=chamber_data(W)
        for n in range(4,8):
            for w in permutations(range(1,n+1)):
                counts['histories']+=1
                counts['zero_states']+=trace_bound(w,W,data)
                if i==1:
                    F=literal(w,W)
                    assert 0<=F<=comb(n,2)
                    assert F+literal(w[::-1],W)==comb(n,2)
        for _ in range(100):
            n=rng.randrange(8,51)
            w=list(range(1,n+1));rng.shuffle(w)
            counts['histories']+=1
            counts['zero_states']+=trace_bound(tuple(w),W,data)
    print("forced-boundary and missing-shape diagnostic PASS",dict(counts),flush=True)
    cs=(1,2,3)
    for p in (1,2):
        got,info=first_jet(zero,p,cs)
        want=tuple((Fraction(1),Fraction(-2-4*c*int(p==1))) for c in cs)
        assert got==want,(p,got,want)
        print("MAK first jet PASS",p,"R,automata,states",info,"jet",got,flush=True)
    got,info=first_jet(sep,1,cs)
    assert all(a==1 and b<=-2-4*c-Fraction(c,1)/(1+c)
               for c,(a,b) in zip(cs,got))
    print("strict separator PASS",info,got,flush=True)
    w=(2,3,1,4,5,6)
    assert literal(w,zero)==1 and literal(w,sep)==2
    print("all finite checks PASS",flush=True)

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--vector",nargs=50,type=int)
    ap.add_argument("--tier",type=int,default=1)
    ap.add_argument("--complete",action="store_true",help="exact polynomial identity test")
    args=ap.parse_args()
    if args.vector is None:
        selftest()
    else:
        R=run_cutoff(chamber_data(args.vector),args.tier,1)
        cs=range(1,12*max(1,R)+7) if args.complete else (1,2,3)
        out,info=first_jet(args.vector,args.tier,cs)
        target=tuple((Fraction(1),Fraction(-2-4*c*int(args.tier==1))) for c in cs)
        print("R,automata,states",info,"samples",len(out),"PASS" if out==target else "FAIL")
        if out!=target:raise SystemExit(1)
