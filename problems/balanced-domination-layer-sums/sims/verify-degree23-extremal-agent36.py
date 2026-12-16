#!/usr/bin/env python3
"""Agent 36: certificates for the sharp degree-{2,3} extremal formula.

Standard library only. Default: check every constructed order 4,...,285.
--json-order N emits an explicit graph, bipartition, and optimal BDF.
This checks witnesses and identities, not all graphs or all ternary labelings.
The universal upper bound is proved in the companion manuscript.
"""
import argparse
import json
from collections import Counter

class Graph:
    def __init__(self):
        self.adj, self.f, self.side = {}, {}, {}
    def vertex(self, v, value, side):
        assert v not in self.adj and value in (-1, 0, 1) and side in (0, 1)
        self.adj[v], self.f[v], self.side[v] = set(), value, side
    def edge(self, u, v):
        assert u != v and v not in self.adj[u] and u not in self.adj[v]
        self.adj[u].add(v)
        self.adj[v].add(u)
    def remove(self, u, v):
        self.adj[u].remove(v)
        self.adj[v].remove(u)
    def edges(self):
        return sorted((u,v) for u in self.adj for v in self.adj[u] if u < v)
    def connected(self, omit_zero_edges=False):
        root = next(iter(self.adj))
        seen, todo = {root}, [root]
        while todo:
            v = todo.pop()
            for u in self.adj[v]:
                if omit_zero_edges and self.f[u] == self.f[v] == 0:
                    continue
                if u not in seen:
                    seen.add(u)
                    todo.append(u)
        return len(seen) == len(self.adj)

LEFT = {"b0","a0","a1","p2","p3","p6","p7","z0","z1","z4","z5"}
NAMES = (["b0","b1"] + [f"a{i}" for i in range(4)]
         + [f"p{i}" for i in range(8)] + [f"z{i}" for i in range(8)])

def base_edges():
    e = [("b0","b1")]
    e += [(f"b{j//2}",f"p{j}") for j in range(4)]
    e += [(f"a{i}",f"p{i+4}") for i in range(4)]
    e += [(f"p{i}",f"z{i}") for i in range(8)]
    for i, pair in enumerate(((2,6),(3,7),(0,4),(1,5))):
        e += [(f"a{i}",f"z{j}") for j in pair]
    e += [(f"z{i}",f"z{j}") for i,j in ((0,2),(1,3),(4,6),(5,7))]
    assert len(e) == 29
    return e

def add_base(g, i):
    for v in NAMES:
        value = -1 if v[0] in "ab" else 1 if v[0] == "p" else 0
        g.vertex(f"{i}:{v}", value, 0 if v in LEFT else 1)
    for u,v in base_edges():
        g.edge(f"{i}:{u}",f"{i}:{v}")

def subdivide(g, u, v, count, prefix):
    assert count >= 0 and count % 2 == 0 and g.f[u] == g.f[v] == 0
    if count == 0:
        return
    g.remove(u,v)
    previous = u
    for j in range(1,count+1):
        new = f"{prefix}:{j}"
        g.vertex(new,0,g.side[u] ^ (j % 2))
        g.edge(previous,new)
        previous = new
    g.edge(previous,v)

def extremal(n):
    assert n >= 4
    g = Graph()
    if n < 22:
        if n % 2 == 0:
            for i in range(n):
                g.vertex(f"c{i}",0,i % 2)
            for i in range(n):
                g.edge(f"c{i}",f"c{(i+1)%n}")
        else:
            for i in range(2):
                g.vertex(f"u{i}",0,0)
            for j in range(3):
                g.vertex(f"v{j}",0,1)
            for i in range(2):
                for j in range(3):
                    g.edge(f"u{i}",f"v{j}")
            subdivide(g,"u0","v0",n-5,"small")
        return g
    k,r = divmod(n,22)
    for i in range(k):
        add_base(g,i)
    # A cyclic reassignment of one zero-zero edge connects all copies.
    for i in range(k):
        g.remove(f"{i}:z0",f"{i}:z2")
    for i in range(k):
        g.edge(f"{i}:z0",f"{(i+1)%k}:z2")
    if r % 2:
        # +1 vertex: the two old left endpoints drop from degree 3 to 2.
        g.remove("0:z1","0:z3")
        g.remove("0:z4","0:z6")
        g.vertex("odd:w",0,0)
        g.edge("odd:w","0:z3")
        g.edge("odd:w","0:z6")
    subdivide(g,"0:z5","0:z7",r-r%2,"even")
    return g

def census(g,f):
    c = Counter(a=0,b=0,d1=0,d2=0,e1=0,e2=0,z0=0,z1=0)
    for v,nb in g.adj.items():
        value = f[v]
        values = [f[u] for u in nb]
        assert value + sum(values) == 0
        if value == 0:
            if 1 in values:
                assert values.count(1) == values.count(-1) == 1
                c["z1"] += 1
            else:
                assert all(x == 0 for x in values)
                c["z0"] += 1
        elif len(nb) == 2:
            assert sorted(values) == sorted([-value,0])
            c["a" if value == 1 else "b"] += 1
        else:
            assert len(nb) == 3
            if values.count(0) == 2:
                assert sorted(values) == sorted([-value,0,0])
                c["d1" if value == 1 else "e1"] += 1
            else:
                assert sorted(values) == sorted([-value,-value,value])
                c["d2" if value == 1 else "e2"] += 1
    w = sum(f.values())
    a,b = c["a"],c["b"]
    d1,d2,e1,e2 = (c[s] for s in ("d1","d2","e1","e2"))
    assert a-b == 4*w and e1-d1 == 2*w and e2-d2 == w
    assert c["z1"] == a+2*d1 == b+2*e1
    assert d2 % 2 == e2 % 2 == w % 2 == 0
    assert len(g.adj)-11*w == 3*b+4*d1+2*d2+c["z0"]
    return c

def validate(g,n):
    assert len(g.adj) == n and g.connected()
    assert set(map(len,g.adj.values())) <= {2,3}
    assert all(u != v and g.side[u] != g.side[v] for u,v in g.edges())
    assert sum(map(len,g.adj.values())) == 2*len(g.edges())
    assert sum(g.f.values()) == 2*(n//22)
    for multiplier in (1,-1,0):
        census(g,{v:multiplier*x for v,x in g.f.items()})
    if n >= 22:
        k,r = divmod(n,22)
        delta = r%2
        degrees = Counter(map(len,g.adj.values()))
        assert len(g.edges()) == 29*k+r-delta
        assert degrees[3] == 14*k-2*delta
        assert degrees[2] == 8*k+r+2*delta
        c = census(g,g.f)
        assert c["z0"] == r and c["a"] == c["z1"] == 8*k
        assert c["e1"] == 4*k and c["e2"] == 2*k
        assert c["b"] == c["d1"] == c["d2"] == 0

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--max-order",type=int,default=285)
    p.add_argument("--json-order",type=int)
    args = p.parse_args()
    base = Graph()
    add_base(base,0)
    validate(base,22)
    assert base.connected(omit_zero_edges=True)
    if args.json_order is not None:
        n = args.json_order
        g = extremal(n)
        validate(g,n)
        print(json.dumps({"order":n,"edges":g.edges(),"label":g.f,
                          "bipartition_side":g.side,"gamma_b":2*(n//22)},
                         sort_keys=True))
        return
    assert args.max_order >= 22
    for n in range(4,args.max_order+1):
        validate(extremal(n),n)
    print(json.dumps({
        "status":"PASS",
        "orders_checked":[4,args.max_order],
        "graphs_checked":args.max_order-3,
        "label_certificates_checked":3*(args.max_order-3),
        "base_order":22,"base_edges":29,
        "base_connected_after_deleting_all_zero_zero_edges":True,
        "extremal_formula":"2*floor(n/22)",
        "scope":"witness certificates and identities; no exhaustive graph search"
    },sort_keys=True))

if __name__ == "__main__":
    main()
