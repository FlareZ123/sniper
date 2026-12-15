"""Literal obstruction to deleting one twin and the unique leaf of a degree-three leafed fan."""
from itertools import combinations
E=[(0,8),(0,1),(0,3),(0,9),(1,5),(1,6),(1,10),(1,11),(2,3),(2,5),(2,6),(3,4),(7,11),(8,10),(9,10),(10,11)]
Y,Z,x,p,L,q,r=range(7)
V=set(range(12))
def adj(V,E):
    g={v:set() for v in V}
    for a,b in E:
        if a in V and b in V:g[a].add(b);g[b].add(a)
    return g
def path(g,a,b,k):
    def go(v,seen,left):
        if left==0:return v==b
        if v==b:return False
        return any(go(w,seen|{w},left-1) for w in g[v]-seen)
    return go(a,{a},k)
def bad(g):
    return [(u,v) for u,v in combinations(sorted(g),2) if v not in g[u] and not path(g,u,v,5)]
def free(g):
    return all(not path(g,u,v,5) for u,v in combinations(sorted(g),2) if v in g[u])
g=adj(V,E);assert free(g) and not bad(g)
assert g[x]=={p,q,r} and g[p]=={Y,x,L} and g[L]=={p} and g[q]==g[r]=={x,Z}
h=adj(V-{x,p,L,q,r},E)
assert Z in h[Y] and not (h[Y]&h[Z]) and path(h,Y,Z,3) and path(h,Y,Z,4)
T={v for v in h if v not in (Y,Z) and path(h,Z,v,2) and not path(h,Y,v,2) and not path(h,Z,v,4)}
g2=adj(V-{q,L},E)
assert free(g2) and T=={7} and set(bad(g2))=={tuple(sorted((r,v))) for v in T}
assert 3*len(E)-4*len(V)+3==3
assert 3*sum(map(len,g2.values()))//2-4*len(g2)+3==2
print('PASS: saturated D=3 example, T={7}, deletion loses exactly nonedge (6,7); no low-defect counterexample')
