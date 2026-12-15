"""Exact small local checks of the successor-Hall proof, not a graph-order census."""
from itertools import combinations

def edge(u,v):
    return tuple(sorted((u,v)))
def route_ok(p,edges):
    return len(p)==len(set(p)) and all(edge(x,y) in edges for x,y in zip(p,p[1:]))
cases=0
for L in range(3,41):
    p=list(range(L));u=0;v=L
    old={edge(x,y) for x,y in zip(p,p[1:])}
    for i in range(1,L-1):
        w=p[i];x=p[i-1];y=p[i+1]
        base=old|{edge(u,w),edge(v,w)}
        moves=[
            (edge(v,y),p[:i+1]+[v]+p[i+1:]),
            (edge(u,y),[v]+p[:i+1][::-1]+p[i+1:]),
            (edge(x,y),[v,w]+p[:i]+p[i+1:]),
        ]
        for extra,q in moves:
            assert set(q)==set(p)|{v}
            assert route_ok(q,base|{extra})
            cases+=1
print("Exact rerouting schemata:",cases,"PASS")

def local_graphs(d):
    pairs=list(combinations(range(d),2))
    for mask in range(1<<len(pairs)):
        edges={p for i,p in enumerate(pairs) if mask>>i&1}
        missing=set(pairs)-edges
        t=1+sum(all(edge(a,b) in edges for b in range(d) if a!=b)
                for a in range(d))
        # w and its universal neighbors are true twins in a regular graph.
        # All are common neighbors of a missing pair in N(w).
        ok=all(sum(z not in (a,b) and edge(a,z) in missing and edge(b,z) in missing
                   for z in range(d))>=t for a,b in missing)
        if ok:
            yield edges,missing,t

for d in range(3,7):
    count=0;max_edges=0
    for edges,missing,t in local_graphs(d):
        if not missing:
            continue
        count+=1
        max_edges=max(max_edges,len(edges))
        assert len(missing)>=d
        assert t<=(d-1)//2
        if d==3: assert not edges
        if d==4: assert len(edges)<=1
        if d==5: assert len(edges)<=4
    print(f"d={d}: {count} labeled nonclique neighborhoods; max edges={max_edges}; PASS")

# If two vertices form a nontrivial module in a quartic graph, both have
# four shared external neighbors. A nonedge among these needs both other
# vertices as matched successors. The only possible nonclique on S is empty.
allowed=[]
for mask in range(64):
    pairs=list(combinations(range(4),2));edges={p for i,p in enumerate(pairs) if mask>>i&1}
    missing=set(pairs)-edges
    if missing and all(sum(z not in (a,b) and edge(a,z) in missing and edge(b,z) in missing
                           for z in range(4))>=2 for a,b in missing):
        allowed.append(mask)
assert allowed==[0]
print("quartic module neighborhood: independent S only; PASS")
