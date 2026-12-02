#!/usr/bin/env python3
"""Direct graph/fort checks for the three-cut four-role sharpness gadget."""
from itertools import product

ROLES = [("A",0),("A",1),("B",0),("B",1)]

def graph(m, leaves=True):
    g=[set() for _ in range(3)] # a,c,b
    def vertex():
        g.append(set()); return len(g)-1
    def edge(u,v):
        g[u].add(v);g[v].add(u)
    def pair(): return [vertex(),vertex()]
    def check(neigh):
        for _ in range(2):
            v=vertex()
            for u in neigh: edge(u,v)
    comps=[]
    for _ in range(m):
        x=[pair() for s in range(2)];z=[pair() for e in ROLES];p=[pair() for e in ROLES]
        xs=sum(x,[]);zs=sum(z,[])
        for s in range(2):
            for y in x[s]: check([s,y])
            check([s]+zs)
        for e,(kind,s) in enumerate(ROLES):
            other=[y for f,zz in enumerate(z) if f!=e for y in zz]
            check(z[e]);check(p[e]);check([z[e][0]]+xs+other)
            check([s]+p[e]+other)
            if kind=='B':
                check([p[e][0]]+x[s]);edge(p[e][0],2)
            else:
                for u,v in product(p[e],x[s]):edge(u,v)
                edge(s,p[e][0])
        comps.append((x,z,p))
    if leaves:
        for _ in range(2):edge(2,vertex())
    return g,comps

def fort(g,F):
    return bool(F) and all(len(g[v]&F)!=1 for v in range(len(g)) if v not in F)

def minimal(g,F):
    if not fort(g,F):return False
    for v in F:
        white=F-{v}
        while white:
            y=next((next(iter(g[u]&white)) for u in range(len(g)) if u not in white and len(g[u]&white)==1),None)
            if y is None:return False
            white.remove(y)
    return True

def selection(comps,labels,U):
    F=set(U)
    for (x,z,p),e in zip(comps,labels):
        for s in U:F.update(x[s])
        F.update(z[e])
        if ROLES[e][1] in U:F.update(p[e])
    return F

def main():
    for leaves in [False,True]:
        g,H=graph(4,leaves)
        F=selection(H,range(4),{0,1})
        assert minimal(g,F)
        print('minimal sharp witness',len(g),'vertices',len(F),'selected','leaves',leaves)
        g,H=graph(5,leaves)
        n=0
        for labels in product(range(4),repeat=5):
            F=selection(H,labels,{0,1}); e=next(e for e in range(4) if labels.count(e)>=2)
            assert fort(g,F) or all(ROLES[i][0]=='A' for i in labels) or sum(ROLES[i][0]=='B' for i in labels)==1
            if ROLES[e][0]=='A':
                D=set(y for (x,z,p),f in zip(H,labels) if f==e for y in p[e]); assert D<F
            else:
                D=selection(H,labels,{ROLES[e][1]});assert D<F
            assert fort(g,D);n+=1
        print('PASS all',n,'five-copy role assignments; direct proper subforts')
if __name__=='__main__':main()
