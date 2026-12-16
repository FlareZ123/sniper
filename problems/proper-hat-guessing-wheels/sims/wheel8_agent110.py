#!/usr/bin/env python3
"""Independent exact checker for the eight-rim, eight-colour witness."""
from functools import lru_cache
import itertools as I
import argparse

ROWS = [
    "4367455366544164667553165125716774333272556665425",
    "6627234664773126472546677635616323255472546663632",
    "6666742666364375257526665622634374453437436665652",
    "6656325644544166561557612121637333374777456666343",
    "6766632716771161166117117711611161177777356166642",
    "7455354645631174527116161111616111177277726366636",
    "4322333511531141124115115311411241153222224322333",
    "5455454511111141111113373336272221431132113353222",
]
T = [list(map(int, row)) for row in ROWS]
Q = range(8)

def g(i, h, a, b):
    return T[i][7*((a^h)-1)+(b^h)-1]^h

def check(literal=False):
    assert len(T) == 8 and all(len(row) == 49 for row in T)
    for i, h, a, b in I.product(Q, repeat=4):
        if a != h and b != h:
            assert g(i,h,a,b) not in (h,a,b)
    count=0
    for d in range(1,8):
        pal=[x for x in Q if x not in (0,d)]
        edges={}
        for i in Q:
            for a,b in I.permutations(pal,2):
                edges[i,a,b]=[((i+1)%8,b,c) for c in pal
                              if c!=b and g(i,0,a,c)!=b and g(i,d,a,c)!=b]
        # A cycle would cause a recursion error, not an accepted certificate.
        @lru_cache(None)
        def rank(s):
            return max((1+rank(t) for t in edges[s]),default=0)
        ranks={s:rank(s) for s in edges}
        assert len(edges)==240
        assert all(ranks[s]>ranks[t] for s in edges for t in edges[s])
        print("d",d,"arcs",sum(map(len,edges.values())),"maxrank",max(ranks.values()),flush=True)
        if literal:
            n=0
            for w in I.product(pal,repeat=8):
                if any(w[i]==w[(i+1)%8] for i in Q):
                    continue
                n+=1
                assert any(g(i,h,w[(i-1)%8],w[(i+1)%8])==w[i]
                           for i in Q for h in (0,d)), (d,w)
            assert n==5**8+5
            print("literal checked",d,n,flush=True)
            count+=n
    if literal:
        assert count==2734410
        print("total normalized ordered cases",count)
    print("PASS")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--literal",action="store_true")
    check(p.parse_args().literal)
