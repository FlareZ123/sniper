#!/usr/bin/env python3
"""Exact local anchor tests for private-private single-five theorem.
No bound on G: finite checks concern only the forced P2/P3/P4 union
and a single candidate exterior path between fixed anchor vertices.
"""
from itertools import combinations

V = 'xyabrzw'
x, y, a, b, r, z, w = range(7)
S = range(7)
E = {tuple(sorted((V.index(u), V.index(v)))) for u,v in
     ['xa','xb','ya','yb','ra','rb','xz','zw','wy']}
ALLOWED = {'xy': {5}, 'xa': {4}, 'xb': {4}, 'xr': {3,5},
           'xz': {4}, 'xw': {5}, 'ya': {4}, 'yb': {4},
           'yr': {3,5}, 'yz': {5}, 'yw': {4}, 'ab': {2,3,5},
           'ar': {2,4}, 'az': {5}, 'aw': {5}, 'br': {2,4},
           'bz': {5}, 'bw': {5}, 'rz': {4,5}, 'rw': {4,5},
           'zw': {4}}

def edges(p):
    return {tuple(sorted(e)) for e in zip(p,p[1:])}

def adj(n,F):
    g=[set() for _ in range(n)]
    for i,j in F:
        g[i].add(j); g[j].add(i)
    return g

def paths(g,s,t,k):
    def dfs(v,seen,left):
        if left == 0: return int(v == t)
        if v == t: return 0
        return sum(dfs(u,seen|{u},left-1) for u in g[v]-seen)
    return dfs(s,{s},k)

def admissible(n,F):
    g=adj(n,F)
    return (y not in g[x] and g[x]&g[y] == {a,b}
            and z in g[x]-g[y] and w in g[y]-g[x]
            and paths(g,x,y,3) == 1
            and not paths(g,y,z,4) and not paths(g,x,w,4)
            and all(not paths(g,i,j,5) for i,j in F))

def extend4(n):
    # all overlap patterns: existing label or next fresh label
    def rec(p,nn):
        if len(p)==4:
            yield p+[y],nn; return
        for i in range(2,nn+1):
            if i not in p: yield from rec(p+[i],max(nn,i+1))
    yield from rec([x],n)

def main():
    # In the pre-anchor, use labels x,y,a,b,z,w = 0,1,2,3,5,6;
    # temporarily relabel z,w to 4,5 and r (fresh) to 6.
    remap={0:0,1:1,2:2,3:3,4:6,5:4,6:5}
    base=edges([x,z,w,y])|{(x,a),(x,b),(y,a),(y,b)}
    inv={v:k for k,v in remap.items()}
    base6={tuple(sorted((remap[i],remap[j]))) for i,j in base}
    checked=survived=0
    for p,n in extend4(6):
        checked+=1
        F=base6|edges(p)
        # Conditions in temporary labelling (z=4,w=5).
        g=adj(n,F)
        good=(y not in g[x] and g[x]&g[y]=={a,b}
              and 4 in g[x]-g[y] and 5 in g[y]-g[x]
              and paths(g,x,y,3)==1 and not paths(g,y,4,4)
              and not paths(g,x,5,4)
              and all(not paths(g,i,j,5) for i,j in F))
        if good:
            survived+=1
            assert n==7 and {tuple(sorted((inv[i],inv[j]))) for i,j in F}==E
    assert survived==2
    print(f'forced private-private anchor: {checked} overlaps, {survived} survivors')
    for i,j in combinations(S,2):
        assert admissible(7,E|{(i,j)}) == ((i,j) in E)
        for k in range(2,6):
            F=E|edges([i]+list(range(7,7+k-1))+[j])
            assert admissible(7+k-1,F) == (k in ALLOWED[V[i]+V[j]])
    print('21 induced-edge and 84 exterior pair/length tests pass')
    P=edges([x,7,8,9,10,y])
    g=adj(11,E|P)
    assert all(bool(paths(g,i,j,5))==(j not in g[i])
               for i,j in combinations(range(11),2))
    assert len(E|P)==14 and 3*14-4*11+3==1
    assert all(not paths(g,i,j,4) for i,j in ((a,b),(x,w),(y,z)))
    print('rank-four order-eleven seed is saturated, D=1')

if __name__=='__main__': main()
