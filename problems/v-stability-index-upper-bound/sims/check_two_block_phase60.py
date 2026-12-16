#!/usr/bin/env python3
"""Independent exact cap-envelope diagnostic for the two-block phase theorem.
Each residue is treated by a finite union of lower orthants (augmentation
hits) minus a finite union of upper orthants (higher gain). Maximal allowed
boxes give exact intervals of quotient sums, including unbounded rays.
This code is a diagnostic, not part of the analytic proof.
"""
from itertools import product
from math import gcd,lcm
from functools import reduce
import argparse, random

def order(d,v):
    return d//reduce(gcd,(d,*v))

def parameters(d,u,v):
    Lu,Lv=order(d,u),order(d,v)
    U={tuple(s*x%d for x in u):s for s in range(Lu)}
    V={tuple(t*x%d for x in v):t for t in range(Lv)}
    g=len(U.keys()&V.keys()); P=Lu//g; Q=Lv//g
    mu=next((x for x in range(1,g) if all((x*P*a-Q*b)%d==0 for a,b in zip(u,v))),None)
    lam=next((x for x in range(1,g) if all((P*a-x*Q*b)%d==0 for a,b in zip(u,v))),None)
    return Lu,Lv,g,P,Q,mu,lam

def irreducible(d,u,v):
    Lu,Lv,g,P,Q,mu,lam=parameters(d,u,v)
    zeros=[(s,t) for s in range(Lu+1) for t in range(Lv+1)
           if (s or t) and all((s*x+t*y)%d==0 for x,y in zip(u,v))]
    H=[(s,t,tuple(s*x+t*y for x,y in zip(u,v)))
       for s in range(Lu) for t in range(Lv)
       if not any(a<=s and b<=t for a,b in zeros)]
    return H

def le(a,b): return all(x<=y for x,y in zip(a,b))
def vmax(a,b): return tuple(max(x,y) for x,y in zip(a,b))
def vmin(a,b): return tuple(min(x,y) for x,y in zip(a,b))

def minimal(xs):
    out=[]
    for x in sorted(set(xs),key=lambda a:(sum(a),a)):
        if not any(le(y,x) for y in out): out.append(x)
    return out

def maximal(xs):
    out=[]
    for x in sorted(set(xs),key=lambda a:(-sum(a),a)):
        if not any(le(x,y) for y in out): out.append(x)
    return out

def profile(d,H,r):
    n=len(r); by_gain={}; all_states=[]
    for s,t,z in H:
        c=tuple((zz-rr+d-1)//d for zz,rr in zip(z,r))
        gain=s+t-sum(c)
        if gain<0: continue
        hit=[i for i in range(n) if (z[i]-r[i]-1)%d==0]
        all_states.append((gain,c))
        if hit:
            lists=by_gain.setdefault(gain,[[] for _ in r])
            for i in hit:
                lists[i].append(tuple(max(0,x-(j==i)) for j,x in enumerate(c)))
    intervals=[]
    for gain,lists in by_gain.items():
        if not all(lists):continue
        bad=minimal(c for g,c in all_states if g>gain)
        L=[(0,)*n]
        for corners in sorted((minimal(x) for x in lists),key=len):
            L=minimal(vmax(a,b) for a in L for b in corners
                      if not any(le(c,vmax(a,b)) for c in bad))
            if not L:break
        if not L:continue
        # Any q with q>=one lower corner and q not>=any bad corner.
        # A finite value INF larger than every bad cap represents infinity.
        INF=1+max([0]+[max(c) for c in bad]+[max(c) for c in L])
        U=[(INF,)*n]
        for b in bad:
            new=[]
            for a in U:
                if not le(b,a):new.append(a);continue
                for i,x in enumerate(b):
                    if x==0:continue
                    h=list(a);h[i]=x-1;h=tuple(h)
                    if any(le(c,h) for c in L):new.append(h)
            U=maximal(new)
            if not U:break
        E=sum(r)-d*(gain+1)+1
        for lo in L:
            for hi in U:
                if le(lo,hi):
                    start=sum(lo)+gain+1
                    end=None if INF in hi else sum(hi)+gain+1
                    intervals.append((E,start,end))
    return intervals

def merge(intervals):
    out=[]
    for a,b in sorted(intervals,key=lambda x:x[0]):
        if not out or (out[-1][1] is not None and a>out[-1][1]+1):out.append([a,b])
        else:
            z=out[-1][1]
            out[-1][1]=None if z is None or b is None else max(z,b)
    return [tuple(x) for x in out]

def exact_profiles(d,u,v,rs=None):
    H=irreducible(d,u,v); R=max(s+t for s,t,z in H)
    ps={}
    for r in (product(range(d),repeat=len(u)) if rs is None else rs):
        for E,a,b in profile(d,H,r):ps.setdefault(E,[]).append((a,b))
    return R,{E:merge(I) for E,I in ps.items()}

def stable_from(ps):
    ans=1
    for ints in ps.values():
        if ints[-1][1] is None:ans=max(ans,ints[-1][0])
        else:ans=max(ans,ints[-1][1]+1)
    return ans

def literal_small(d,u,v,k):
    """Independent literal generator-product socles, for tiny cases only."""
    n=len(u); gens=[tuple(d*(i==j) for j in range(n)) for i in range(n)]+[u,v]
    def add(a,b):return tuple(x+y for x,y in zip(a,b))
    layer={(0,)*n}
    for _ in range(k):layer={add(a,b) for a in layer for b in gens}
    def in_ideal(a):return any(le(b,a) for b in layer)
    soc=set()
    # Any socle lies immediately below some generator in each direction.
    candidates=[]
    for b in layer:
        if b[0]>0:
            c=list(b);c[0]-=1
            candidates.append(tuple(c))
    # General socle candidates are coordinatewise maxima of generator-minus-unit
    # corners, one chosen corner per direction, then the literal tests.
    L={(0,)*n}
    for i in range(n):
        opts=[]
        for b in layer:
            if b[i]>0:
                c=list(b);c[i]-=1;opts.append(tuple(c))
        L={vmax(a,b) for a in L for b in opts if not in_ideal(vmax(a,b))}
    for a in L:
        if not in_ideal(a) and all(in_ideal(tuple(x+(j==i) for j,x in enumerate(a))) for i in range(n)):
            soc.add(sum(a)-d*k+1)
    return soc

def family(g,P,lam,b=1):
    # d=lcm(gP,2g); shared alpha congruent to lambda beta mod g.
    d=lcm(g*P,2*g); a=(lam*b)%g
    assert 0<a<g and 0<b<g and gcd(b,g)==1
    u=((P-1)*d//P,0,d*a//(g*P),d*(g-a)//(g*P))
    v=(0,d//2,d*b//(2*g),d*(g-b)//(2*g))
    return d,u,v

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--g',type=int,default=4);ap.add_argument('--P',type=int,default=2);ap.add_argument('--lam',type=int,default=3);ap.add_argument('--sample',type=int,default=0);ap.add_argument('--b',type=int,default=1);args=ap.parse_args()
    d,u,v=family(args.g,args.P,args.lam,args.b)
    Lu,Lv,g,P,Q,mu,lam=parameters(d,u,v)
    H=irreducible(d,u,v); R=max(s+t for s,t,z in H);K=max(R,mu*P+2*g-2)
    if P==2 and lam>1 and mu>1:K=min(K,max(R,2*(mu+lam)-2))
    assert Q==2 and R==g*P
    rs=None
    if args.sample:
        rng=random.Random(6020261209);rs=[tuple(rng.randrange(d) for _ in u) for _ in range(args.sample)]
    R,ps=exact_profiles(d,u,v,rs)
    S=stable_from(ps)
    print(dict(d=d,u=u,v=v,g=g,P=P,Q=Q,mu=mu,lam=lam,H=len(H),R=R,K=K,sample=args.sample,profile=ps,observed_stable=S))
    if not args.sample:assert S<=K
if __name__=='__main__':main()
