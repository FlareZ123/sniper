"""Exact check of cyclic layer gap; requires sympy."""
from collections import Counter
from itertools import product
import sympy as sp

E = [(0,1),(0,3),(0,4),(0,5),(1,2),(1,5),(2,3),(2,5),(3,4),(3,5),(5,6)]
PLUS = {(1,5),(2,3),(2,5)}
ZERO = PLUS | {(3,4),(3,5)}
# Port triples (7,8,9), (10,11,12), (13,14,15); only port 7 meets core.
GADGET = [(0,7),(7,8),(8,9),(10,11),(11,12),(13,14),(14,15),
          (7,10),(10,13),(13,7)]

def graph(n, negative):
    edges = set()
    for u,v in E + GADGET:
        shift = n//2 if (u,v) in negative else 1 if (u,v)==(13,7) else 0
        for i in range(n):
            a,b = u*n+i, v*n+(i+shift)%n
            e = tuple(sorted((a,b)))
            assert a != b and e not in edges
            edges.add(e)
    adj = [set() for _ in range(16*n)]
    for a,b in edges:
        adj[a].add(b); adj[b].add(a)
    return adj

def verify_structure(adj,n):
    seen={0}; todo=[0]
    while todo:
        for b in adj[todo.pop()]-seen:
            seen.add(b); todo.append(b)
    assert len(seen)==16*n
    assert max(map(len,adj))==5
    quotient=[]
    for u in range(16):
        expected = Counter(v//n for v in adj[u*n])
        assert u not in expected and all(x==1 for x in expected.values())
        for i in range(n):
            a=u*n+i
            assert Counter(v//n for v in adj[a])==expected
            assert {v//n*n+(v%n+1)%n for v in adj[a]}==adj[u*n+(i+1)%n]
        quotient.append(tuple(sorted(expected.items())))
    return quotient

def exact_histogram(adj):
    # Full graph equations, not seed decomposition: enumerate the free
    # coordinates of the rational RREF; every ternary vector occurs once.
    a=sp.eye(len(adj))
    for i,ns in enumerate(adj):
        for j in ns: a[i,j]=1
    r,pivots=a.rref(); free=[j for j in range(len(adj)) if j not in pivots]
    coeff=[[(k,-r[i,j]) for k,j in enumerate(free) if r[i,j]]
           for i in range(len(pivots))]
    hist=Counter()
    for t in product((-1,0,1), repeat=len(free)):
        vals=[sum(c*t[k] for k,c in row) for row in coeff]
        if all(x in (-1,0,1) for x in vals):
            hist[sum(vals)+sum(t)]+=1
    return hist,len(free)

def expected(m):
    h=Counter({0:1})
    for _ in range(m):
        new=Counter()
        for a,b in h.items():
            for w,c in ((-2,2),(0,3),(2,2)): new[a+w]+=b*c
        h=new
    return h

if __name__=='__main__':
    reference=None
    for n in (2,4,6,8):
        for name,negative in [('plus',PLUS),('zero',ZERO)]:
            adj=graph(n,negative)
            q=verify_structure(adj,n)
            if reference is None: reference=q
            assert q==reference
            h,d=exact_histogram(adj)
            assert h==(expected(n//2) if name=='plus' else Counter({0:1}))
            assert d==(n if name=='plus' else n//2)
            print(n,name,'nullity',d,'count',sum(h.values()),'max',max(h))
