#!/usr/bin/env python3
"""Exact rational return-germ overlap checks plus numerical periodic-map examples.
The graph checks are exact finite algebra, the grid examples are diagnostics only.
"""
from fractions import Fraction as F
import random
import argparse
import bisect
import math
import numpy as np


def future_deficit(out, widths, depth):
    n=len(widths)
    total=F(0)
    for i,ell in enumerate(widths):
        prod=F(1); j=i; M=F(0)
        for _ in range(depth):
            if out[j] is None: break
            j,w=out[j]; prod*=w
            M=max(M,prod*widths[j])
        total+=max(F(0),ell-M)
    return total


def reverse_coefficients(out,widths,depth):
    """Independent exact piecewise-constant Bellman iteration on [0,1]."""
    N=len(widths); incoming=[[] for _ in widths]
    for k,e in enumerate(out):
        if e is not None:
            j,w=e; incoming[j].append((k,w))
    def initial(ell):
        if ell==0: return ([F(0)],[F(0)])
        if ell==1: return ([F(0)],[F(1)])
        return ([F(0),ell],[F(1),F(0)])
    profiles=[initial(ell) for ell in widths]
    def value(p,y):
        xs,vs=p
        return vs[bisect.bisect_right(xs,y)-1]
    result=[]
    for _ in range(depth):
        nxt=[]; loss=F(0)
        for j,ell in enumerate(widths):
            bp={F(0),F(1),ell}
            for i,w in incoming[j]:
                bp.update(x/w for x in profiles[i][0] if 0<x/w<1)
            b=sorted(bp); xs=[]; vs=[]
            for a,c in zip(b,b[1:]):
                y=(a+c)/2
                cont=sum((w*value(profiles[i],w*y) for i,w in incoming[j]),F(0))
                assert 0<=cont<=1
                if y<ell:
                    u=F(1); loss+=(c-a)*(1-cont)
                else: u=cont
                if not vs or u!=vs[-1]: xs.append(a);vs.append(u)
            nxt.append((xs,vs))
        result.append(loss);profiles=nxt
    return result


def cycle_valid(out):
    N=len(out)
    for i in range(N):
        j=i; seen={}; prod=F(1)
        while out[j] is not None:
            if j in seen:
                if prod==seen[j]: return False
                break
            seen[j]=prod
            j,w=out[j];prod*=w
    return True


def exact_checks(trials=500):
    rng=random.Random(301243)
    count=0; valid=0; unit=0
    for _ in range(trials):
        N=rng.randrange(1,8)
        succ=[rng.randrange(N) if rng.random()<.85 else None for _ in range(N)]
        out=[None]*N
        for j in range(N):
            ins=[i for i in range(N) if succ[i]==j]
            if not ins: continue
            nums=[rng.randint(1,4) for _ in ins]
            den=sum(nums)+rng.randint(0,3)
            for i,num in zip(ins,nums): out[i]=(j,F(num,den))
        if not cycle_valid(out): continue
        widths=[F(rng.randrange(7),6) for _ in range(N)]
        widths[rng.randrange(N)]=F(1)
        vals=reverse_coefficients(out,widths,N+2)
        for depth,val in enumerate(vals,1):
            assert val==future_deficit(out,widths,depth),(out,widths,depth,val)
            count+=1
        assert vals[-1]==vals[N-1]>0
        unit+=any(e is not None and e[1]==1 for e in out)
        valid+=1
    # Unit return, then contraction: immediate-only formula is wrong.
    out=[(1,F(1)),(0,F(1,2))]
    widths=[F(1),F(0)]
    assert future_deficit(out,widths,1)==1
    assert future_deficit(out,widths,2)==F(1,2)
    assert reverse_coefficients(out,widths,4)[-1]==F(1,2)
    print(f'PASS {valid} rational graphs; {count} depthwise exact overlaps; {unit} with unit edge',flush=True)


def periodic_grid(power,nmax,kind,left,right):
    """Continuous F(x)=1-x on [0,.5], 1.5-2x on [.5,.75], 2x-1.5 thereafter.
    Lebesgue stationary; exact dyadic step transfer. Zero at .5, two phase germs.
    """
    N=1<<power; x=(np.arange(N)+.5)/N; d=np.abs(x-.5)
    logcap=np.empty(N)
    for sl,spec in [(slice(0,N//2),left),(slice(N//2,None),right)]:
        typ,a,b=spec
        logcap[sl]= -b/d[sl]**a if typ=='flat' else math.log(b)+a*np.log(d[sl])
    i=np.arange(N//2); L=3*N//4-1-i//2; R=3*N//4+i//2
    rev=np.arange(N//2-1,-1,-1)
    c=float(logcap.max());e=np.exp(logcap-c);avg=float(e.mean());logm=c+math.log(avg);e/=avg
    for n in range(1,nmax+1):
        raw=np.concatenate(((e[L]+e[R])/2,e[rev]))
        cap=np.exp(np.minimum(logcap-logm, math.log(float(raw.max()))))
        new=np.minimum(raw,cap);avg=float(new.mean());logm+=math.log(avg);e=new/avg
        if n in {nmax//16,nmax//4,nmax}:
            if kind=='regular': scale=n*math.exp(logm)
            else: scale=-logm/n**kind
            phase_gap=abs(e[:N//2].mean()-e[N//2:].mean())
            print(f'  n={n:6d} scale={scale:.8f} sup/m={e.max():.6f} phase_gap/m={phase_gap:.6g}',flush=True)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--power',type=int,default=13);ap.add_argument('--height',type=int,default=8192);ap.add_argument('--trials',type=int,default=500);args=ap.parse_args()
    exact_checks(args.trials)
    tests=[('linear both phases', 'regular', ('pow',1,1),('pow',1,1),6.),
           ('flat equal',.5,('flat',1,1),('flat',1,1),1.),
           ('flat A=1 B=2',.5,('flat',1,1),('flat',1,2),math.sqrt(2)),
           ('flat A=3 B=1',.5,('flat',1,3),('flat',1,1),math.sqrt(3)),
           ('flat A=2, linear B',.5,('flat',1,2),('pow',1,1),math.sqrt(2)),
           ('flat powers A=1 B=2',2/3,('flat',1,1),('flat',2,1),.75**(2/3))]
    for label,kind,l,r,pred in tests:
        print(f'{label}: predicted scale {pred:.8f}',flush=True)
        periodic_grid(args.power,args.height,kind,l,r)
if __name__=='__main__': main()
