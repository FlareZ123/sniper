"""Finite diagnostics for the analytic quadratic gap-free theorem; no third-party deps."""
from itertools import combinations, combinations_with_replacement

def gapfree(edges, adj):
    for (u,v), (w,z) in combinations(edges,2):
        if len({u,v,w,z}) < len({u,v})+len({w,z}):
            continue
        if not any((adj[x]>>y)&1 for x in {u,v} for y in {w,z}):
            return False
    return True

def witness_colon(edges, n, f, k, P):
    """All degree-2k generators are products of k quadratic generators."""
    seen=0
    for factors in combinations_with_replacement(edges,k):
        g=[0]*n
        for x,y in factors:
            g[x]+=1; g[y]+=1
        diff=[max(0,g[i]-f[i]) for i in range(n)]
        assert any(diff[i] and (P>>i)&1 for i in range(n)), (edges,f,k,P,diff)
        if sum(diff)==1:
            seen |= 1<<diff.index(1)
    assert seen==P, (edges,f,k,seen,P)

def check(n, loops):
    universe=list(combinations_with_replacement(range(n),2) if loops else combinations(range(n),2))
    counts=dict(loop=0,triangle=0,dominating=0,cycle=0)
    for mask in range(1,1<<len(universe)):
        edges=[e for i,e in enumerate(universe) if mask>>i&1]
        adj=[0]*n
        for x,y in edges:
            adj[x] |= 1<<y; adj[y] |= 1<<x
        if not gapfree(edges,adj): continue
        sq=next((x for x,y in edges if x==y), None)
        if sq is not None:
            counts['loop']+=1
            P=adj[sq]; f=[0]*n; f[sq]=1
            witness_colon(edges,n,f,1,P)
            f[sq]=3; witness_colon(edges,n,f,2,P)
            continue
        tri=next((t for t in combinations(range(n),3) if all(adj[u]>>v&1 for u,v in combinations(t,2))),None)
        if tri:
            counts['triangle']+=1
            P=adj[tri[0]]|adj[tri[1]]|adj[tri[2]]
            f=[int(i in tri) for i in range(n)]
            witness_colon(edges,n,f,2,P)
            continue
        dom=next((u for u in range(n) if all((adj[u]>>x&1) or (adj[u]>>y&1) for x,y in edges)),None)
        if dom is not None:
            counts['dominating']+=1
            P=adj[dom]; f=[int(i==dom) for i in range(n)]
            witness_colon(edges,n,f,1,P)
            continue
        # A C5-blowup gives independent endpoints of a length-two path.
        found=False
        for x,y,z in combinations(range(n),3):
            for u,v,w in [(x,y,z),(x,z,y),(y,x,z)]:
                if not (adj[u]>>v&1 and adj[v]>>w&1) or adj[u]>>w&1: continue
                P=adj[u]|adj[w]
                if not all((P>>i&1) or (P>>j&1) for i,j in edges): continue
                f=[int(i==u or i==w) for i in range(n)]
                witness_colon(edges,n,f,1,P)
                f[v]+=1; witness_colon(edges,n,f,2,P)
                found=True; break
            if found: break
        assert found, (n,edges)
        counts['cycle']+=1
    return counts

if __name__=='__main__':
    total=0
    for loops, hi in [(False,6),(True,5)]:
        for n in range(2,hi+1):
            counts=check(n,loops); total+=sum(counts.values())
            print('n=%d loops=%s %s'%(n,loops,counts),flush=True)
    print('PASS %d gap-free labelled nonempty quadratic ideals (counted by parameter)'%total)
