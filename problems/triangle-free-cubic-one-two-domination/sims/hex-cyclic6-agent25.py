"""Exact local certificates for cyclically six-edge-connected PMC hardness."""
from itertools import product, combinations

P_EDGES = [(0,3),(0,2),(0,4),(1,7),(1,3),(1,8),(2,6),
           (2,5),(3,4),(5,7),(6,8),(6,7)]
PORTS = (8,5,4)

def graph(n, es):
    g=[set() for _ in range(n)]
    for u,v in es:
        assert u!=v and v not in g[u]
        g[u].add(v);g[v].add(u)
    return g

def states():
    p=graph(9,P_EDGES)
    assert [len(p[v]) for v in range(9)]==[2 if v in PORTS else 3 for v in range(9)]
    result={}
    for bits in product(range(2),repeat=9):
        d=[sum(bits[u]!=bits[v] for u in p[v]) for v in range(9)]
        if any(d[v]!=2 for v in range(9) if v not in PORTS):continue
        if any(d[v] not in (1,2) for v in PORTS):continue
        b=tuple(bits[v] for v in PORTS)
        q=tuple(bits[v]^(2-d[v]) for v in PORTS)
        result.setdefault((b,q),[]).append(sum(x<<v for v,x in enumerate(bits)))
    expected={((t,t,t),q) for t in (0,1) for q in product(range(2),repeat=3) if q.count(t)==1}
    assert set(result)==expected
    for k in sorted(result):print(k,result[k])
    return sum(map(len,result.values()))

def connectivity():
    g=graph(10,P_EDGES+[(9,v) for v in PORTS]);assert all(len(N)==3 for N in g)
    ncases=0
    for k in (0,1,2):
        for deleted in combinations(range(10),k):
            keep=set(range(10))-set(deleted)
            seen={min(keep)};todo=list(seen)
            while todo:
                for v in (g[todo.pop()]&keep)-seen:
                    seen.add(v);todo.append(v)
            assert seen==keep,deleted
            ncases+=1
    return ncases

if __name__=='__main__':
    print('Feasible gadget assignments:',states())
    print('Connected vertex-deletion cases:',connectivity())
