#!/usr/bin/env python3
"""Exact orbit and stabilizer masses from the proved marked counting formula."""
import argparse
from collections import Counter
import json
from math import prod
from pathlib import Path

HERE=Path(__file__).resolve().parent


def spanning_tuples(p,n,k):
    return prod(p**n-p**i for i in range(k))


def labels(primitives,r,s):
    def rec(i,rr,ss,v):
        if i==len(primitives):
            yield tuple(v)
            return
        a,b=primitives[i]['capacity']
        bound=min(rr//a if a else rr+ss,ss//b if b else rr+ss)
        for n in range(bound+1):
            yield from rec(i+1,rr-a*n,ss-b*n,v+[n])
    return rec(0,r,s,[])


def orbit_mass(p,r,s,primitives,hom,label,dual=False):
    active=[(i,n) for i,n in enumerate(label) if n]
    e=sum(sum(primitives[i]['exps'])*n for i,n in active)
    marked=sum(sum(primitives[i]['orders'])*n for i,n in active)
    m=e-marked if dual else marked
    rho=sum(primitives[i]['capacity'][0]*n for i,n in active)
    sigma=sum(primitives[i]['capacity'][1]*n for i,n in active)
    h=sum(ni*nj*hom[i][j] for i,ni in active for j,nj in active)
    radical=h-sum(n*n for i,n in active)
    assert radical>=0 and e>=rho and m>=sigma
    automorphisms=p**radical*prod(spanning_tuples(p,n,n) for i,n in active)
    maps=p**((e-rho)*r+(m-sigma)*s)*spanning_tuples(p,r,rho)*spanning_tuples(p,s,sigma)
    mass,remainder=divmod(maps,automorphisms)
    assert remainder==0 and mass>0
    return mass,e,automorphisms


def census(p,r,s,mode):
    dual=mode=='7,4'
    if mode=='6,3':
        from low_cube_pairs15 import pairs
        primitives=pairs(p)
        data=json.loads((HERE/'low_cube_universal15.json').read_text())
        a,b=6,3
    else:
        primitives=json.loads((HERE/'low_cube_gap4_pairs15.json').read_text())
        data=json.loads((HERE/'low_cube_gap4_hom15.json').read_text())
        a,b=7,4 if dual else 3
        if dual:
            top=json.loads((HERE/'gap3_b4_top_poset.json').read_text())
            assert top['primitive_names']==[x['name'] for x in primitives]
            for obj,cap in zip(primitives,top['dual_capacities']):obj['capacity']=cap
    assert data['primitive_names']==[x['name'] for x in primitives]
    hom=data['hom_logs'];mass_by_rank=Counter();orbits_by_rank=Counter();exceptional={}
    autg=p**((a-1)*r*r+(b-1)*s*s+2*b*r*s)*spanning_tuples(p,r,r)*spanning_tuples(p,s,s)
    for label in labels(primitives,r,s):
        mass,e,aut=orbit_mass(p,r,s,primitives,hom,label,dual)
        assert autg%mass==0
        rank=a*r+b*s-e
        mass_by_rank[rank]+=mass;orbits_by_rank[rank]+=1
        if sum(label)==1:
            name=primitives[label.index(1)]['name']
            if name in ('S3_6_42','S3_6_51','S3_6_66','Z_32_531_31'):
                exceptional[name]=dict(rank=rank,mass=mass,marked_automorphisms=aut,
                                       subgroup_stabilizer=autg//mass)
    length=a*r+b*s
    assert mass_by_rank[0]==mass_by_rank[length]==1
    assert all(mass_by_rank[k]==mass_by_rank[length-k] for k in range(length+1))
    assert all(orbits_by_rank[k]==orbits_by_rank[length-k] for k in range(length+1))
    if mode=='6,3' and (r,s)==(2,2) and p in (2,3):
        # Independently enumerated subgroup masses from the earlier literal check.
        assert sum(mass_by_rank.values())=={2:778717,3:116253988}[p]
    return dict(exponents=[a,b],p=p,r=r,s=s,orbits=sum(orbits_by_rank.values()),
                individual_subgroups=sum(mass_by_rank.values()),
                orbit_rank_counts=[orbits_by_rank[k] for k in range(length+1)],
                subgroup_rank_counts=[mass_by_rank[k] for k in range(length+1)],
                exceptional=exceptional)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--mode',choices=['6,3','7,3','7,4','all'],default='all')
    parser.add_argument('--primes',nargs='+',type=int,default=[2,3])
    parser.add_argument('--r',type=int,default=2)
    parser.add_argument('--s',type=int,default=2)
    args=parser.parse_args()
    modes=['6,3','7,3','7,4'] if args.mode=='all' else [args.mode]
    result=[census(p,args.r,args.s,mode) for mode in modes for p in args.primes]
    HERE.joinpath('marked_orbit_mass15.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps([{k:v for k,v in x.items() if k not in
                     ('orbit_rank_counts','subgroup_rank_counts','exceptional')}
                     for x in result],indent=2))
