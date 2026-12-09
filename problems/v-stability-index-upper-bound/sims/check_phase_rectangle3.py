#!/usr/bin/env python3
"""Saturated cyclic arm geometry and one-way phase-transfer diagnostics.
All geometry is exhaustive up to --gmax. Each tested ideal residue is
solved exactly over every quotient vector by lower/upper orthant boxes;
residue sampling is explicitly labelled and is not an all-ideal proof.
"""
from itertools import product
from math import gcd,lcm
from random import Random
import argparse


def heights(g,l):
    out=[g-1]
    for b in range(1,g):
        out.append(min(out[-1],(-l*b)%g-1))
    return out


def geometry(gmax):
    saturated=swap=linear=0
    kinds={'equal':0,'opposite':0,'first-block':0,'second-block':0}
    for g in range(2,gmax+1):
        for l in range(1,g):
            if gcd(g,l)!=1: continue
            h=heights(g,l)
            for b in range(g):
                if h[b]>=l:
                    assert b+1<g and l*(b+1)<g
                    assert h[b]==g-l*b-1
                    assert h[b+1]+l==h[b]
                    linear+=1
            for a in range(1,g):
                b=g-a
                for a0 in range(min(a,h[b]+1)):
                    for b0 in range(b):
                        if a>h[b0]: continue
                        I,J=a-a0,b-b0
                        rel=[(l*j%g,j) for j in range(1,J+1) if 0<l*j%g<=I]
                        assert rel
                        if rel!=[(I,J)]:continue
                        saturated+=1
                        points=[(0,j) for j in range(b0+1)]+[(i,b0) for i in range(1,a+1)]+[(a0,j) for j in range(b0+1,b)]
                        assert len(points)==g and len({(i+l*j)%g for i,j in points})==g
                        if b0>0 and a>=2:
                            assert (1+l*(b0-1))%g==l*b0%g
                            swap+=1
                        if l==1:
                            assert I==J==1
                            kinds['equal']+=1
                        elif l==g-1:
                            assert a0==b0==0
                            kinds['opposite']+=1
                        elif a==1:
                            assert a0==0 and b0==g-1-pow(l,-1,g)
                            kinds['first-block']+=1
                        else:
                            assert b==1 and b0==0 and a0==g-1-l
                            kinds['second-block']+=1
    return dict(saturated=saturated,swap=swap,prewrap=linear,**kinds)


def le(a,b): return all(x<=y for x,y in zip(a,b))
def vmax(a,b): return tuple(max(x,y) for x,y in zip(a,b))
def minimal(xs):
    out=[]
    for a in sorted(set(xs),key=lambda a:(sum(a),a)):
        if not any(le(b,a) for b in out):out.append(a)
    return out
def maximal(xs):
    out=[]
    for a in sorted(set(xs),key=lambda a:(-sum(a),a)):
        if not any(le(a,b) for b in out):out.append(a)
    return out


def family(g,P,Q,l):
    d=lcm(g*P,g*Q)
    u=(d//P,0,d//(g*P),d*(g*(P-1)-1)//(g*P))
    v=(0,d//Q,d*l//(g*Q),d*(g*(Q-1)-l)//(g*Q))
    assert sum(u)==sum(v)==d and all((P*l*x-Q*y)%d==0 for x,y in zip(u,v))
    assert all(P*l*x>=Q*y for i,(x,y) in enumerate(zip(u,v)) if i!=1)
    assert d//gcd(d,*u)==g*P and d//gcd(d,*v)==g*Q
    return d,u,v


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


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--gmax',type=int,default=80);ap.add_argument('--samples',type=int,default=100);ap.add_argument('--families',type=int,default=40);args=ap.parse_args()
    print('geometry PASS',geometry(args.gmax),flush=True)
    rng=Random(3202612097)
    configs=[(2,4,4,1,0),(3,4,4,2,0),(4,5,4,3,args.samples),(5,5,4,2,args.samples),(5,6,4,3,args.samples)]
    for i in range(args.families):
        Q=rng.randrange(4,11);P=Q+rng.randrange(0,7);g=rng.randrange(3,20)
        l=rng.choice([x for x in range(1,g) if gcd(x,g)==1])
        if i%4==0:
            P=Q+1;g=2*Q+1;l=2
        configs.append((g,P,Q,l,args.samples))
    total={k:0 for k in ('residues','gain_profiles','boxes','finite_box','max_start','max_end')}
    exact=0
    for g,P,Q,l,samples in configs:
        d,u,v=family(g,P,Q,l);h=heights(g,l);R=g*P+Q-2;n=len(u)
        H=[(s,t,tuple(s*x+t*y for x,y in zip(u,v))) for t in range(g*Q) for s in range(P*(h[t//Q]+1))]
        assert max(s+t for s,t,z in H)==R
        M=1 if l==g-1 else g-2
        desc=R if l==1 else R+max(0,Q-3-(P-Q)*M)
        asc=R if l==1 else R+max(0,2*Q-2*n-(P-Q)*(g-l))
        exact+=desc==asc==R
        ranges=[range(e-1,d,e) for e in (gcd(d,x,y) for x,y in zip(u,v))]
        rs=product(*ranges) if samples==0 else (tuple(rng.choice(rr) for rr in ranges) for _ in range(samples))
        stats={k:0 for k in total}
        for r in rs:profile(d,H,r,desc,asc,stats);stats['residues']+=1
        for k in total:total[k]=max(total[k],stats[k]) if k.startswith('max_') else total[k]+stats[k]
    print('profiles PASS',dict(families=len(configs),full_R_theorems=exact,**total),flush=True)
if __name__=='__main__':main()
