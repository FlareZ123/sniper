#!/usr/bin/env python3
"""Finite local tables for the H-nonsaturated, two-common five-ear theorem."""
from itertools import combinations
V='xyabrzw'
ANCHORS=[
    ('C',5,'xa xb ya yb ab ar br'),
    ('T',5,'xa xb xr ya yb ab ar'),
    ('Q',5,'xa xb xr ya yb ar br'),
    ('P',7,'xa xb ya yb ar br xz zw yw'),
]
ALLOWED=[
    {'ab': {2},'xr':{5},'yr':{5}},
    {'xa':{2},'yr':{5},'br':{5}},
    {'yr':{5},'ab':{5}},
    {'ab':{2,5},'xw':{2,5},'yz':{2,5},'xr':{5},'yr':{5},
     'xz':{4},'yw':{4},'ar':{4},'br':{4},'az':{5},'aw':{5},
     'bz':{5},'bw':{5},'rz':{4,5},'rw':{4,5},'zw':{4}},
]

def edges(p):return {tuple(sorted(e)) for e in zip(p,p[1:])}
def anchor(spec):return {tuple(sorted(map(V.index,e))) for e in spec.split()}
def adj(n,E):
    g=[set() for _ in range(n)]
    for i,j in E:g[i].add(j);g[j].add(i)
    return g

def paths(g,s,t,k):
    def dfs(v,seen,left):
        if left==0:return int(v==t)
        if v==t:return 0
        return sum(dfs(u,seen|{u},left-1) for u in g[v]-seen)
    return dfs(s,{s},k)

def admissible(n,E):
    g=adj(n,E)
    return (1 not in g[0] and g[0]&g[1]=={2,3} and not paths(g,0,1,5)
            and all(not paths(g,i,j,5) for i,j in E))

def main():
    total=0
    for k,(name,n,spec) in enumerate(ANCHORS):
        E=anchor(spec);assert admissible(n,E)
        local=0
        for i,j in combinations(range(n),2):
            for L in range(2,6):
                F=E|edges([i]+list(range(n,n+L-1))+[j])
                assert admissible(n+L-1,F)==(L in ALLOWED[k].get(V[i]+V[j],set())),(name,i,j,L)
                local+=1
            if name=='P':assert admissible(n,E|{(i,j)})==((i,j) in E)
        total+=local
        g=adj(n,E)
        assert not paths(g,2,3,4)
        # For a path of length four, at most one exterior 2-segment is
        # possible: allowed length-two pairs form a matching.
        for p,Ls in ALLOWED[k].items():
            if 2 not in Ls:continue
            F=E|edges([V.index(p[0]),n,V.index(p[1])]);g=adj(n+1,F)
            assert not paths(g,2,3,4)
            if name=='P':assert not paths(g,4,0,3) and not paths(g,4,1,3)
        print(f'{name}: {local} exterior pair/length tests pass')
    print(f'{total} total exterior tests; 21 private induced-edge tests; anchor four-path obstructions pass')

if __name__=='__main__':main()
