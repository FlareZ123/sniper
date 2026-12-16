#!/usr/bin/env python3
"""Exact all-q profiles for arbitrary common phase and relative orders.
Sampling, when used, affects residues only; every sampled residue is solved
for all nonnegative quotient vectors via exact lower/upper orthant boxes.
"""
from itertools import product
from functools import reduce
from math import gcd,lcm
from random import Random
import argparse
from check_virtual_staircase3 import minimal,maximal,le,vmax

def states(d,u,v,P,Q,g):
    Lu=d//reduce(gcd,(d,*u)); Lv=d//reduce(gcd,(d,*v))
    assert (Lu,Lv)==(g*P,g*Q)
    U={tuple(s*x%d for x in u) for s in range(Lu)}
    V={tuple(t*x%d for x in v) for t in range(Lv)}
    assert len(U&V)==g
    zero=[(s,t) for s in range(Lu) for t in range(Lv)
          if s+t and all((s*x+t*y)%d==0 for x,y in zip(u,v))]
    H=[(s,t,tuple(s*x+t*y for x,y in zip(u,v))) for s in range(Lu) for t in range(Lv)
       if not any(a<=s and b<=t for a,b in zero)]
    R=g*P+Q-2
    assert max(s+t for s,t,z in H)==R
    return H,R

def profile(d,H,r,desc,asc,stats):
    n=len(r); by_gain={}; all_states=[]
    for s,t,z in H:
        c=tuple((zz-rr+d-1)//d for zz,rr in zip(z,r)); gain=s+t-sum(c)
        if gain<0: continue
        hit=[i for i in range(n) if (z[i]-r[i]-1)%d==0]
        all_states.append((gain,c))
        if hit:
            lists=by_gain.setdefault(gain,[[] for _ in r])
            for i in hit: lists[i].append(tuple(max(0,x-(j==i)) for j,x in enumerate(c)))
    for gamma,lists in by_gain.items():
        if not all(lists):continue
        bad=minimal(c for gg,c in all_states if gg>gamma)
        L=[(0,)*n]
        for corners in sorted((minimal(x) for x in lists),key=len):
            L=minimal(c for c in (vmax(a,b) for a in L for b in corners)
                      if not any(le(x,c) for x in bad))
            if not L:break
        if not L:continue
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
        for lo in L:
            start=sum(lo)+gamma+1
            assert start<=desc,(r,gamma,lo,start,desc)
            stats['max_start']=max(stats['max_start'],start)
            for hi in U:
                if not le(lo,hi): continue
                if INF not in hi:
                    end=sum(hi)+gamma+1
                    assert end<asc,(r,gamma,hi,end,asc)
                    stats['finite_box']+=1
                    stats['max_end']=max(stats['max_end'],end)
                stats['boxes']+=1
        stats['gain_profiles']+=1

def family(g,P,Q,l,seed,rng):
    # Shared normalized weights congruent modulo g.  A coprime first
    # shared residue ensures exact common order. Allocate some additional
    # whole blocks among shared and private coordinates.
    a=l*seed%g
    aa=[a,g-a];bb=[seed,g-seed]
    # Allow more shared rows when Q>2 and P>2 (zero-residue blocks).
    ea=P-2;eb=Q-2
    if ea and eb and rng.randrange(3)==0:
        aa.append(g);bb.append(g);ea-=1;eb-=1
    for _ in range(ea):aa[rng.randrange(len(aa))]+=g
    for _ in range(eb):bb[rng.randrange(len(bb))]+=g
    d=lcm(g*P,g*Q)
    u=(d//P,0)+tuple(d*x//(g*P) for x in aa)
    v=(0,d//Q)+tuple(d*x//(g*Q) for x in bb)
    assert sum(u)==sum(v)==d and all((P*x-l*Q*y)%d==0 for x,y in zip(u,v))
    return d,u,v

def run_geometry(max_g,samples,rng):
    count=0;trim=0;double=0
    for g in range(2,max_g+1):
        for l in range(1,g):
            if gcd(l,g)!=1:continue
            heights=[g-1];m=g-1
            for a in range(1,g):
                m=min(m,(-l*a)%g-1);heights.append(m)
            H=[(a,b) for a in range(g) for b in range(heights[a]+1)]
            for _ in range(samples):
                a,b0=rng.choice(H);a0,b=rng.choice(H)
                if a<=a0 or b<=b0 or a+b<g:continue
                P=rng.randrange(2,15);Q=rng.randrange(2,P+1)
                e,e0=rng.randrange(P),rng.randrange(P);f,f0=rng.randrange(Q),rng.randrange(Q)
                S,s=P*a+e,P*a0+e0;T,t=Q*b+f,Q*b0+f0
                A,B=S-s,T-t;R=g*P+Q-2
                D=S+T-R
                if D>Q-2:
                    # No shortness requirement; direction is selected by slope.
                    rel=[(P*i,Q*j) for i in range(1,a-a0+1)
                         for j in [l*i%g] if 1<=j<=b-b0]
                    assert any((x<=S and y<=B and x*B>=y*A) or
                               (y<=T and x<=A and y*A>=x*B) for x,y in rel)
                    count+=1
                if e<e0 and f<f0:double+=1
                if D>=4*Q-1:
                    assert any(1<=l*i%g and Q*(l*i%g)<=B-Q and P*i<=A-P
                               for i in range(1,a-a0+1))
                    trim+=1
    return dict(descent_geometry=count,double_overruns=double,trim_geometry=trim)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--samples',type=int,default=200);ap.add_argument('--families',type=int,default=100);ap.add_argument('--geometry-g',type=int,default=70);ap.add_argument('--geometry-samples',type=int,default=1000);args=ap.parse_args()
    rng=Random(3202612095)
    print('geometry PASS',run_geometry(args.geometry_g,args.geometry_samples,rng),flush=True)
    configs=[(2,2,2,1,1,0),(3,3,2,2,1,0),(4,3,2,3,1,0),(4,4,3,3,1,0),(5,2,2,4,1,0),(5,3,2,3,1,0),(5,4,4,2,1,0)]
    for _ in range(args.families):
        g=rng.randrange(3,24);P=rng.randrange(2,9);Q=2 if rng.randrange(2)==0 else rng.randrange(2,P+1)
        units=[x for x in range(1,g) if gcd(x,g)==1];l=rng.choice(units);seed=rng.choice(units)
        configs.append((g,P,Q,l,seed,args.samples))
    total={k:0 for k in ('residues','gain_profiles','boxes','finite_box','max_start','max_end')}
    for index,(g,P,Q,l,seed,samples) in enumerate(configs):
        d,u,v=family(g,P,Q,l,seed,rng);H,R=states(d,u,v,P,Q,g);n=len(u)
        desc=R+Q-2;asc=max(1,R+4*Q-2*n)
        ranges=[range(e-1,d,e) for e in (gcd(d,gcd(x,y)) for x,y in zip(u,v))]
        rs=product(*ranges) if samples==0 else (tuple(rng.choice(rr) for rr in ranges) for _ in range(samples))
        stats={k:0 for k in total}
        for r in rs:profile(d,H,r,desc,asc,stats);stats['residues']+=1
        for k in total:total[k]=max(total[k],stats[k]) if k.startswith('max_') else total[k]+stats[k]
        print(dict(index=index,g=g,P=P,Q=Q,phase=l,d=d,R=R,n=n,desc=desc,asc=asc,sampled=bool(samples),**stats),flush=True)
    print('PASS',dict(families=len(configs),**total),flush=True)
if __name__=='__main__':main()
