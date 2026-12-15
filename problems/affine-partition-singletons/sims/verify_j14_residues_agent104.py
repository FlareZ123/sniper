#!/usr/bin/env python3
"""Exact added heavy-cost tests for mass204 residues 1 and 2, J<=14.
Analytic reduction: A104 note, extending A47/A68. No floating point.
All affine support orbits and all compatible heavy/omitted levels.
The signed row lifts and independent per-direction cost DP are relaxations.
"""
from itertools import combinations
from math import comb,prod
Q=17

def representatives(n):
    seen=set()
    for a in combinations(range(Q),n):
        if a in seen: continue
        yield a
        for s in range(1,Q):
            for b in range(Q):
                seen.add(tuple(sorted((s*x+b)%Q for x in a)))

def omega(z):
    return [pow(prod((x-y)%Q for y in z if y!=x)%Q,-1,Q) for x in z]

def profile_costs(mass,top,free,negative_limit):
    out=set()
    for lower in range(Q) if free else (0,):
        p=[(top*pow(x,8,Q)+lower*x)%Q for x in range(Q)]
        for d in range(Q):
            r=[(v+d)%Q for v in p]
            sm=sum(r)
            base=sum(comb(v,2) for v in r)
            rs=[v for v in r if v<=6]
            neg_opts=[(0,0)]
            if 16 in r: neg_opts.append((1,-119))
            if negative_limit==2:
                if r.count(16)>=2: neg_opts.append((2,-238))
                if 15 in r: neg_opts.append((1,-102))
            for n,dc in neg_opts:
                s=sm-17*n
                c=base+dc
                if s>mass or (mass-s)%17: continue
                rich=(mass-s)//17
                if not 0<=rich<=7: continue
                for a in combinations(rs,rich):
                    if rich+sum(a)<=7:
                        out.add(c+136*rich+17*sum(a))
    return out

def minC(mass,opts,cnt,cmax):
    lim=comb(mass,2)+17*cmax
    mask=(1<<(lim+1))-1
    reach=1
    for costs,n in zip(opts,cnt):
        for _ in range(n):
            nxt=0
            for c in costs:
                assert c>=0
                if c<=lim: nxt|=reach<<c
            reach=nxt&mask
            if not reach: return 99
    for c in range(cmax+1):
        if reach>>(comb(mass,2)+17*c)&1: return c
    return 99

def run(residue,reps):
    count=[0,0]
    surv=[]
    for z in reps:
        w=omega(z)
        for h in (1,2):
            for heavy in combinations(range(9),h):
                light=[i for i in range(9) if i not in heavy]
                if any(w[i] not in (w[light[0]],-w[light[0]]%Q) for i in light):
                    continue
                if residue==1:
                    mass_options=[(51,)] if h==1 else [(34,34)]
                    cap=7+h
                    cmax=8
                else:
                    mass_options=[(34,)] if h==1 else [(34,17),(17,34)]
                    cap=7+2*h+1
                    cmax=10
                for masses in mass_options:
                    count[h-1]+=1
                    opts=[]
                    for i,mass in zip(heavy,masses):
                        inv=pow(w[light[0]],-1,Q)
                        def costs(v):
                            return profile_costs(mass,w[i]*inv*v%Q,h-1,residue)
                        opts.append([costs(0),costs(1)|costs(16),costs(9)|costs(8)])
                    mins=[sum(minC(mass,op,cnt,cmax) for mass,op in zip(masses,opts))
                          for cnt in ((1,17,0),(8,8,2))]
                    print(residue,z,heavy,masses,mins)
                    if min(mins)<=cap: surv.append((z,heavy,masses,mins))
    expected=[1,9] if residue==1 else [1,18]
    assert count==expected,(residue,count)
    assert not surv,surv
    print("PASS residue",residue,"heavy assignments",count,"survivors",len(surv))

if __name__=="__main__":
    reps=list(representatives(9))
    assert len(reps)==95
    for residue in (1,2):
        run(residue,reps)
