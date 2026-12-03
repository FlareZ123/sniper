#!/usr/bin/env python3
"""Independent exact diagnostics for the sharp order classification.
Enumerate all H and J at u=3,4, sample larger examples, including forbidden J.
"""
from itertools import combinations
from random import Random
import json
from even_count_agent24 import neighbors, invariants


def make(u, H, J, typ):
    Q = [1]
    E = [(1, 2)]
    if typ == 2:
        E.append((0, 2))
    for i in range(u):
        a, v, z, p, q = range(3+5*i, 8+5*i)
        E.extend([(0,a),(1,a),(a,v),(v,z),(v,p),(z,q)])
        Q.extend([p,q])
        if typ == 1 and i in J:
            E.append((2,q))
    E.extend(combinations(Q, 2))
    E.extend((3+5*i,3+5*j) for i,j in H)
    return neighbors(5*u+3,E)


def check(u,H,J,typ):
    gamma,f,evens = invariants(make(u,H,J,typ))
    isolated=set(range(u))-{v for edge in H for v in edge}
    good = typ==2 or J<=isolated
    assert f==1,(u,H,J,typ,gamma,f,evens)
    if good:
        assert (gamma,min(evens))==(2*u+1,u+2),(u,H,J,typ,gamma,evens)
    else:
        assert gamma<=2*u,(u,H,J,typ,gamma)
    return good


def run():
    stats={'exhaustive':0,'valid':0,'forbidden':0,'sampled':0}
    for u in (3,4):
        pairs=list(combinations(range(u),2))
        for hmask in range(1<<len(pairs)):
            H=[p for j,p in enumerate(pairs) if (hmask>>j)&1]
            for jmask in range(1<<u):
                J={i for i in range(u) if (jmask>>i)&1}
                valid=check(u,H,J,1)
                stats['exhaustive']+=1
                stats['valid' if valid else 'forbidden']+=1
            check(u,H,set(),2)
            stats['exhaustive']+=1
            stats['valid']+=1
    rng=Random(3022403)
    for u in (5,6,7,8):
        for _ in range(80):
            H=[p for p in combinations(range(u),2) if rng.random()<0.25]
            J={i for i in range(u) if rng.random()<0.4}
            typ=1 if rng.random()<0.75 else 2
            valid=check(u,H,J,typ)
            stats['sampled']+=1
            stats['valid' if valid else 'forbidden']+=1
    print(json.dumps({**stats,'status':'PASS'},sort_keys=True))

if __name__=='__main__':
    run()
