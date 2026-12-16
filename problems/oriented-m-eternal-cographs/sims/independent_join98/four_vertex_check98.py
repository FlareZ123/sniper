#!/usr/bin/env python3
"""Exhaustive negative cases for all independent joins with disconnected B of order 4."""
from collections import Counter
from itertools import combinations_with_replacement
from independent_join import solve
from independent_join_fast import Model, min_patterns

NEGATIVE = {
    'K2+2I': [(0,1)],
    'P3+I path': [(0,1),(1,2)],
    'P3+I out': [(1,0),(1,2)],
    'P3+I in': [(0,1),(2,1)],
}

def check_large():
    for name, arcs in NEGATIVE.items():
        M=Model(4,arcs);depth=Counter();total=0;maximum=0
        for support,fat in min_patterns(4):
            w,n,r=M.solve(support,fat,certificate=True)
            assert not w, (name,support,fat,M.decode(w))
            depth[r]+=1;total+=n;maximum=max(maximum,n)
        assert sum(depth.values())==17202
        print(name,len(M.states),sum(depth.values()),total,maximum,sorted(depth.items()))

def check_small():
    for name,arcs in [('I4',[]),('K2+2I',NEGATIVE['K2+2I'])]:
        for m in [2,3]:
            cases=total=0
            for ts in combinations_with_replacement(range(1,15),m):
                capacity=[ts.count(t) for t in range(16)]
                w,n,r=solve(4,arcs,capacity,small=True,certificate=True)
                assert not w,(name,ts,w)
                cases+=1;total+=n
            print(name,m,cases,total)

if __name__=='__main__':
    check_large();check_small()
