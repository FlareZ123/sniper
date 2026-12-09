#!/usr/bin/env python3
"""Exact residue/cap-envelope diagnostics for the virtual staircase theorem.
Each fixed residue and gain yields a union of integer quotient-sum intervals.
No sampling of q is used. Random sampling is only over residues of larger ideals.
"""
from itertools import product
from functools import reduce
from math import gcd,lcm
from random import Random
import argparse


def le(a,b): return all(x<=y for x,y in zip(a,b))
def vmax(a,b): return tuple(max(x,y) for x,y in zip(a,b))
def minimal(xs):
    out=[]
    for x in sorted(set(xs), key=lambda x:(sum(x),x)):
        if not any(le(y,x) for y in out): out.append(x)
    return out
def maximal(xs):
    out=[]
    for x in sorted(set(xs), key=lambda x:(-sum(x),x)):
        if not any(le(x,y) for y in out): out.append(x)
    return out
def intervals_union(xs):
    out=[]
    for a,b in sorted(xs,key=lambda x:x[0]):
        if not out or (out[-1][1] is not None and a>out[-1][1]+1): out.append([a,b])
        else: out[-1][1]=None if b is None or out[-1][1] is None else max(b,out[-1][1])
    return out


def states(d,u,v,g,P,Q):
    # Independently determine the common cyclic subgroup and irreducibles.
    Lu=d//reduce(gcd,(d,*u)); Lv=d//reduce(gcd,(d,*v))
    assert (Lu,Lv)==(g*P,g*Q)
    U={tuple(s*x%d for x in u) for s in range(Lu)}
    V={tuple(t*x%d for x in v) for t in range(Lv)}
    assert len(U&V)==g
    zero=[(s,t) for s in range(Lu) for t in range(Lv)
          if s+t and all((s*x+t*y)%d==0 for x,y in zip(u,v))]
    H=[(s,t,tuple(s*x+t*y for x,y in zip(u,v))) for s in range(Lu) for t in range(Lv)
       if not any(a<=s and b<=t for a,b in zero)]
    assert all((s//P+t//Q<=g-1)==(not any(a<=s and b<=t for a,b in zero))
               for s in range(Lu) for t in range(Lv))
    assert max(s+t for s,t,_ in H)==g*P+Q-2
    return H


def profile(d,H,r,R,P,Q,stats):
    n=len(r); by_gain={}; all_states=[]
    for s,t,z in H:
        c=tuple((zz-rr+d-1)//d for zz,rr in zip(z,r)); gain=s+t-sum(c)
        if gain<0: continue
        hit=[i for i in range(n) if (z[i]-r[i]-1)%d==0]
        all_states.append((gain,c,s,t,hit))
        if hit:
            lists=by_gain.setdefault(gain,[[] for _ in r])
            for i in hit: lists[i].append(tuple(max(0,x-(j==i)) for j,x in enumerate(c)))
    for gamma,lists in by_gain.items():
        if not all(lists):continue
        bad=minimal(c for gg,c,_,_,_ in all_states if gg>gamma)
        L=[(0,)*n]
        for corners in sorted((minimal(x) for x in lists),key=len):
            cand=(vmax(a,b) for a in L for b in corners)
            L=minimal(c for c in cand if not any(le(x,c) for x in bad))
            if not L:break
        if not L:continue
        # All nonnegative q above a lower corner and outside bad upper orthants.
        INF=1+max([0]+[max(c) for c in bad]+[max(c) for c in L])
        U=[(INF,)*n]
        for b in bad:
            new=[]
            for a in U:
                if not le(b,a):new.append(a);continue
                for i,x in enumerate(b):
                    if not x:continue
                    h=list(a);h[i]=x-1;h=tuple(h)
                    if any(le(c,h) for c in L):new.append(h)
            U=maximal(new)
            if not U:break
        ints=[]
        for lo in L:
            start=sum(lo)+gamma+1
            assert start<=R, (r,gamma,lo,start,R)
            # Reconstruct least-mixed witnesses at every exact lower corner.
            W=[]
            for i in range(n):
                opts=[(s+t,s,t) for gg,c,s,t,hit in all_states if gg==gamma and i in hit
                      and all(x-(j==i)<=y for j,(x,y) in enumerate(zip(c,lo)))]
                _,s,t=min(opts);W.append((s,t,i))
            S,t,i=max(W,key=lambda z:(z[0],z[1])); j=1
            if S>=P and i!=j and t//Q==lo[j]-1:
                stats['descent_wrap']+=1
                if any(tt>=Q*lo[j] and ss+P>S for ss,tt,ii in W): stats['descent_kept_shift']+=1
            for hi in U:
                if not le(lo,hi): continue
                end=None if INF in hi else sum(hi)+gamma+1
                if end is not None:
                    assert end<R,(r,gamma,lo,hi,end,R)
                    stats['finite_box']+=1
                    # Reconstruct a least-mixed blocker on each pure axis.
                    B=[]
                    for i in range(n):
                        opts=[(s+t,s,t) for gg,c,s,t,_ in all_states if gg>gamma and c[i]==hi[i]+1
                              and all(x<=y+(j==i) for j,(x,y) in enumerate(zip(c,hi)))]
                        assert opts,(r,gamma,hi,i)
                        _,s,t=min(opts); B.append((s,t,i))
                    S,t,i=max(B,key=lambda z:(z[0],z[1])); j=1
                    if S>=P and i!=j and t//Q==hi[j]-1:
                        stats['ascent_wrap']+=1
                        if any(ii!=j and tt>=Q*hi[j] and ss+P>S for ss,tt,ii in B): stats['ascent_kept_shift']+=1
                ints.append((start,end));stats['boxes']+=1
        merged=intervals_union(ints)
        assert all((b is None or b<R) for a,b in merged)
        assert all(a<=R for a,b in merged)
        stats['gain_profiles']+=1


def family(g,P,Q,beta,extra):
    # Unique u- and v-exclusive rows, with u-exclusive exponent d/P.
    assert sum(beta)==g*(Q-1) and sum(extra)==P-Q and min(beta)>0
    alpha=tuple(b+g*e for b,e in zip(beta,extra))
    d=lcm(g*P,g*Q)
    u=(d//P,0)+tuple(d*a//(g*P) for a in alpha)
    v=(0,d//Q)+tuple(d*b//(g*Q) for b in beta)
    assert sum(u)==sum(v)==d and all(P*x>=Q*y for x,y in zip(u,v) if x)
    assert all((P*x-Q*y)%d==0 for x,y in zip(u,v))
    return d,u,v


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--large-samples',type=int,default=300);args=ap.parse_args()
    rng=Random(320261209)
    configs=[(2,4,3,(1,3),(1,0),0),(2,5,3,(1,3),(1,1),0),
             (2,5,4,(1,5),(1,0),0),(3,4,3,(1,5),(1,0),args.large_samples),
             (3,6,4,(1,2,6),(0,1,1),args.large_samples),
             (5,8,7,(1,29),(1,0),args.large_samples),
             (4,7,3,(1,7),(1,3),args.large_samples),
             (2,5,4,(1,1,1,3),(1,0,0,0),args.large_samples)]
    total={k:0 for k in ('residues','gain_profiles','boxes','finite_box','descent_wrap','descent_kept_shift','ascent_wrap','ascent_kept_shift')}
    for g,P,Q,beta,extra,sample in configs:
        d,u,v=family(g,P,Q,beta,extra);H=states(d,u,v,g,P,Q);R=g*P+Q-2
        # Every socle residue is -1 modulo the gcd of generator coordinates.
        ranges=[range(e-1,d,e) for e in (gcd(d,gcd(a,b)) for a,b in zip(u,v))]
        rs=product(*ranges) if sample==0 else (tuple(rng.choice(rr) for rr in ranges) for _ in range(sample))
        stats={k:0 for k in total}
        for r in rs: profile(d,H,r,R,P,Q,stats);stats['residues']+=1
        for k in total:total[k]+=stats[k]
        print(dict(g=g,P=P,Q=Q,d=d,u=u,v=v,R=R,H=len(H),sample=sample,**stats),flush=True)
    print('PASS',total)
if __name__=='__main__': main()
