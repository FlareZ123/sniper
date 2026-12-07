"""Exact AEGU classification of six-vertex graphs. Run from sims:
python check_tiers32.py tier32cert.json atlas32cert.json [--atlas]
Only optional atlas crosswalk needs NetworkX.
"""
from check_atlas32 import (FULL, N, Q, bits, adjacent, terms, add, mul, prod,
                           VAR, sum_poly, SOURCE_NEG, check_atlas)
from collections import defaultdict
from functools import lru_cache
from pathlib import Path
from math import prod as number_prod
import sys, json

@lru_cache(None)
def partitions(mask):
    if not mask:return ((),)
    out=[];u=mask
    while u:
        out.extend((u,)+tail for tail in partitions(mask^u))
        u=(u-1)&mask
    return tuple(out)

def tier_paths(edge_mask,tier):
    adj=adjacent(edge_mask);out=defaultdict(list)
    def walk(s,t,path):
        if not s:out[t].append(path);return
        c=next(s&u for u in tier if s&u)
        for i in bits(c):walk(s&~adj[i],t|1<<i,path+[(i,c)])
    walk(FULL,0,[])
    return dict(sorted(out.items()))

def integer_law(T,x):
    return [sum(number_prod(Q(x[i],sum(x[j] for j in bits(c)))
                           for i,c in path) for path in paths)
            for paths in T.values()]

def strict_minor(T,minor):
    den=sorted({c for paths in T.values() for path in paths
                  for i,c in path if c.bit_count()>1})
    sums={c:sum_poly([VAR[i] for i in bits(c)]) for c in den}
    P=[]
    for paths in T.values():
        p={}
        for path in paths:
            used=[c for i,c in path if c.bit_count()>1]
            assert len(used)==len(set(used))
            p=add(p,prod([VAR[i] for i,c in path if c.bit_count()>1]+
                         [sums[c] for c in den if c not in used]))
        P.append(p)
    assert sum_poly(P)==prod(sums.values())
    a,b,c,d,sign=minor;assert sign in (-1,1) and len({a,b,c,d})==4
    p=add(mul(P[a],P[b]),mul(P[c],P[d]),-1)
    assert p and all(sign*v>0 for v in p.values())
    return len(p)

def main():
    rows=json.loads(Path(sys.argv[1]).read_text())
    atlas=json.loads(Path(sys.argv[2]).read_text())['rows']
    newneg={r['index']:r['edge_mask'] for r in atlas if 'minor' in r}
    assert len(rows)==18 and {r['index'] for r in rows}==SOURCE_NEG|set(newneg)
    ordered=partitions(FULL)
    assert len(ordered)==len(set(ordered))==4683
    proper=[p for p in ordered if len(p)>1]
    nonapprox={};witnesses=[]
    for row in rows:
        j=row['index'];e=row['edge_mask']
        assert j not in newneg or newneg[j]==e
        T=terms(e)
        if 'tier' in row:
            tier=tuple(row['tier']);x=row['rates']
            assert tier in proper and len(x)==N and 0<min(x)<=max(x)<=4
            P=tier_paths(e,tier);assert set(P)==set(T)
            vals=integer_law(P,x);assert vals==[Q(1,len(T))]*len(T)
            witnesses.append(j);print(j,'AEGU-only',tier,x,vals[0])
        else:
            viable={}
            for tier in proper:
                P=tier_paths(e,tier)
                if set(P)!=set(T):continue
                viable[tier]=strict_minor(P,row['minors'])
            nonapprox[j]=viable;print(j,'non-AEGU; proper full-support tiers',viable)
    assert len(witnesses)==15 and set(nonapprox)=={5,18,34}
    assert nonapprox[5]=={(15,48):20,(12,51):64,(12,3,48):2,(3,60):57,(3,12,48):2}
    assert nonapprox[18]=={} and nonapprox[34]=={(14,49):11}
    print('PASS 15 rational tier witnesses; 3 x 4682 proper boundary partitions; six strict minors')
    if '--atlas' in sys.argv:print('PASS connected labeled graphs',check_atlas(rows))

if __name__=='__main__':main()
