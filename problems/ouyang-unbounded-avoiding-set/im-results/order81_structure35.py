#!/usr/bin/env python3
"""Exact central-slice classification for the noncyclic order-81 frontier.

No occupancy search. Uses explicit automorphisms of C3 x C27.
The inherited matching theorem supplies central ternary-slice injectivity.
"""
from itertools import combinations, product
from math import gcd
from collections import Counter
import json, pathlib
ROOT=pathlib.Path(__file__).parent
U27=tuple(u for u in range(27) if gcd(u,27)==1)

def group_add(x,y):
    return (x%3+y%3)%3+3*((x//3+y//3)%27)
ADD=tuple(tuple(group_add(x,y) for y in range(81)) for x in range(81))
NEG=tuple((-x%3)%3+3*((-(x//3))%27) for x in range(81))
SUB=tuple(tuple(ADD[x][NEG[y]] for y in range(81)) for x in range(81))

def central(s):
    vals={0}
    for i in range(len(s)):
        for j in range(len(s)):
            if i==j:continue
            v=SUB[s[i]][s[j]]
            if v in vals:return False
            vals.add(v)
    for I,J in combinations(tuple(combinations(range(len(s)),2)),2):
        if set(I)&set(J):continue
        p=ADD[s[I[0]]][s[I[1]]];q=ADD[s[J[0]]][s[J[1]]]
        v=SUB[p][q];w=SUB[q][p]
        if v==w or v in vals or w in vals:return False
        vals.update((v,w))
    return len(vals)==51

def autos():
    maps=[]
    for aa,bb,cc,dd in product((1,2),range(3),range(3),U27):
        phi=tuple((aa*(x%3)+bb*(x//3))%3+3*((9*cc*(x%3)+dd*(x//3))%27) for x in range(81))
        assert len(set(phi))==81
        assert all(phi[ADD[x][y]]==ADD[phi[x]][phi[y]] for x in (1,3) for y in range(81))
        maps.append(phi)
    assert len(set(maps))==324
    return maps

def c27_orbit(T):
    return min(tuple(sorted((u*(x-z))%27 for x in T)) for z in T for u in U27)

def census():
    maps=autos();seen=set();rows=[];passing=0;tested=0
    # An order-three-free five-set has five distinct second coordinates mod9.
    # Some pair differs by a unit mod3, hence can be normalized to 0,(0,1).
    candidates=[x for x in range(1,81) if x!=3 and (x//3)%9 not in (0,1)]
    for tail in combinations(candidates,3):
        if len({(x//3)%9 for x in tail})!=3:continue
        tested+=1;s=tuple(sorted((0,3)+tail))
        if not central(s):continue
        passing+=1
        if s in seen:continue
        for phi in maps:
            for z in s:
                t=tuple(sorted(phi[SUB[x][z]] for x in s))
                if 3 in t:seen.add(t)
        obstruction=None
        # All index-three cyclic subgroups are ker(a + c*b mod3).
        for T in combinations(s,4):
            for c in range(3):
                images={(x%3+c*(x//3))%3 for x in T}
                if len(images)==1:
                    cyc=tuple((x//3-T[0]//3)%27 for x in T)
                    q=c27_orbit(cyc)
                    if q in ((0,1,3,8),(0,1,3,10),(0,1,3,11)):
                        obstruction={'labels':T,'subgroup':'a+%d*b'%c,'cyclic_labels':cyc,'cyclic_orbit':q}
                        break
            if obstruction:break
        rows.append({'labels':s,'subgroup_obstruction':obstruction})
    assert len(seen)==passing
    assert tested==35*9**3==25515
    assert len(rows)==11
    assert sum(r['subgroup_obstruction'] is not None for r in rows)==10
    residual=[r['labels'] for r in rows if r['subgroup_obstruction'] is None]
    assert residual==[(0,3,7,15,67)]
    report={'group':'C3 x C27','automorphisms':len(maps),'normalized_candidates':tested,'central_passing_normalized':passing,'orbits':len(rows),'rows':rows,'residual':residual}
    (ROOT/'order81_structure35.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
    return report

if __name__=='__main__':census()
