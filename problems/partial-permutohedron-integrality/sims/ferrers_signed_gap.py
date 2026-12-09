#!/usr/bin/env python3
"""Exact signed-weight diagnostic of the Ferrers PSD cone and gap theorem."""
from itertools import combinations_with_replacement
from random import Random
from ferrers_joint_spectrum import paths, spectra

def check(h, rng, samples):
    steps = paths(h)
    r = [0]
    for k,i in steps:
        r.append(r[-1]+(1 if k=='B' else -1))
    intervals = [(s,t) for s,e in enumerate(steps) if e[0]=='B'
                 for t in range(s+1,len(steps))
                 if steps[t][0]=='A' and min(r[s+1:t+1])>=2]
    if not intervals:
        return (0,0,0,0)
    checks=psd=negative_edges_psd=indefinite=0
    for _ in range(samples):
        w={e:rng.randrange(-8,9) for e in steps}
        # Shift half of samples to the integer PSD boundary.
        def cost(s,t):
            return r[s+1]*w[steps[s]]+sum(w[e] for e in steps[s+1:t])+r[t]*w[steps[t]]
        if _%2==0:
            shift=max(-cost(s,t)//(r[s+1]+(t-s-1)+r[t]) + (cost(s,t)%(r[s+1]+(t-s-1)+r[t]) != 0) for s,t in intervals)
            w={e:v+shift for e,v in w.items()}
        minimum=min(cost(s,t) for s,t in intervals)
        degree=sum(w[e]*(max(r[t],r[t+1])-1) for t,e in enumerate(steps))
        ev=spectra(h,w)
        lap=sorted(degree-a for a in ev.elements())
        assert (lap[0]>=0)==(minimum>=0), (h,w,lap,minimum)
        if minimum>=0:
            assert lap[0]==0 and lap[1]==minimum, (h,w,lap,minimum)
            psd+=1
            if any(w[steps[s]]+w[steps[t]]<0 for s,t in intervals):
                negative_edges_psd+=1
        else:
            indefinite+=1
        checks+=1
    return checks,psd,negative_edges_psd,indefinite

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--d',type=int,default=7);p.add_argument('--samples',type=int,default=12);a=p.parse_args()
    rng=Random(20261208)
    for d in range(1,a.d+1):
        tot=[0]*4;boards=0
        for h in combinations_with_replacement(range(1,d+1),d):
            if any(v<i+1 for i,v in enumerate(h)):continue
            v=check(h,rng,a.samples)
            tot=[x+y for x,y in zip(tot,v)];boards+=1
        print(d,boards,*tot,flush=True)
