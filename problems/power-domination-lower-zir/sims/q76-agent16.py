#!/usr/bin/env python3
"""Independent Q7.6 replay and subcubic ternary-connector family."""
from itertools import combinations
from collections import defaultdict

class Graph:
    def __init__(self):
        self.adj = defaultdict(set)
    def edge(self, u, v):
        assert u != v
        self.adj[u].add(v)
        self.adj[v].add(u)
    def closure(self, initial):
        blue = set(initial)
        while True:
            targets = [next(iter(self.adj[v] - blue)) for v in blue
                       if len(self.adj[v] - blue) == 1]
            new = set(targets) - blue
            if not new:
                return blue
            blue.update(new)
    def observe(self, seeds):
        return set(seeds).union(*(self.adj[v] for v in seeds))
    def pd(self, seeds):
        return self.closure(self.observe(seeds)) == set(self.adj)
    def irr(self, seeds):
        return all(v not in self.closure(seeds - {v}) for v in seeds)
    def maximal(self, seeds):
        return self.irr(seeds) and all(not self.irr(seeds | {v})
                                      for v in set(self.adj) - seeds)
    def fort(self, f):
        return bool(f) and all(len(self.adj[v] & f) != 1 for v in set(self.adj) - f)

def construct(r):
    q = 2*r+1
    g = Graph(); S=set(); D=set(); P=set(); forts=[]; extra=set(); groups=[]
    def attach(s):
        p=('p',s); d=('d',s)
        S.add(s); P.add(p); D.add(d)
        g.edge(s,p); g.edge(p,d)
        for k in range(2): g.edge(d,('leaf',s,k))
    def group(seeds, w):
        groups.append((tuple(seeds),w))
        for s in seeds: g.edge(('p',s),w)
    for b in range(q):
        s=[('s',b,i) for i in range(4)]
        for v in s: attach(v)
        g.edge(s[0],s[2]); g.edge(s[1],s[3])
        for k in range(2): group(s[2*k:2*k+2],('w',b,k))
        forts.append(set(s)|{('w',b,0),('w',b,1)})
    incidence=defaultdict(list)
    for j in range(r):
        zz=[]
        for b in (2*j,2*j+1,2*j+2):
            z=('z',j,b); attach(z); zz.append(z)
            k=len(incidence[b]); assert k<2
            incidence[b].append(z)
            g.edge(z,('s',b,k)); g.edge(z,('s',b,k+2))
        group(zz,('connector',j))
    for b in range(q):
        extra.add(incidence[b][0] if incidence[b] else ('p',('s',b,0)))
    return g,S,D,P,forts,extra,groups

def check_family(r):
    g,S,D,P,F,E,groups=construct(r); V=set(g.adj); q=2*r+1; k=11*r+4
    assert len(S)==len(D)==k and len(V)==60*r+22 and len(E)==q
    assert max(map(len,g.adj.values()))==3
    seen={next(iter(V))}; todo=list(seen)
    while todo:
        v=todo.pop()
        for x in g.adj[v]-seen: seen.add(x); todo.append(x)
    assert seen==V
    assert g.closure(S)==S|P
    for s in S:
        assert g.closure(S-{s})==(S-{s})|{('p',t) for t in S-{s} if s not in g.adj[t]}
    for v in V-S:
        assert not g.irr(S|{v}), (r,v)
    triples=[]
    for d in D:
        s=d[1]; leaves={('leaf',s,i) for i in range(2)}
        assert g.fort(leaves)
        triples.append(g.observe(leaves))
    assert sum(map(len,triples))==len(set().union(*triples))==3*k
    assert all(g.fort(f) for f in F)
    regions=[g.observe(f) for f in F]
    assert sum(map(len,regions))==len(set().union(*regions))
    assert not (set().union(*regions)&set().union(*triples))
    assert g.pd(D|E)
    if r<=2:
        for e in E: assert not g.pd(D|(E-{e}))
    print(f'r={r:2d} n={len(V):4d} |S|={k:3d} gamma_P={k+q:3d}; all certificates pass')

def check_original():
    g,S,D,P,F,E,groups=construct(0); V=list(g.adj)
    assert len(V)==22 and len(S)==4 and g.maximal(S)
    counts=[]
    for size in range(5):
        num=mx=0
        for x in combinations(V,size):
            s=set(x)
            if g.irr(s):
                num+=1
                mx+=g.maximal(s)
        counts.append((num,mx))
    assert counts==[(1,0),(22,0),(223,0),(1370,0),(5463,5)], counts
    assert not any(g.pd(set(x)) for x in combinations(V,4))
    print('Independent 22-vertex census:',counts,'; zero size-four PDS')

if __name__=='__main__':
    check_original()
    for r in range(7): check_family(r)
