"""Enumerate all minimum-order power-domination/burning witnesses via Zhao equality theorem.
No external graph packages. Full labeled core scan, exact isomorphism via all permutations.
"""
from itertools import combinations, permutations

def data(n):
    pairs=list(combinations(range(n),2))
    pair_index={p:i for i,p in enumerate(pairs)}
    perms=list(permutations(range(n)))
    emaps=[[1<<pair_index[tuple(sorted((p[i],p[j])))] for i,j in pairs] for p in perms]
    vmaps=[[1<<p[i] for i in range(n)] for p in perms]
    def move(bits, mp): return sum(x for i,x in enumerate(mp) if bits>>i&1)
    def connected_deg(m):
        adj=[0]*n
        for i,(u,v) in enumerate(pairs):
            if m>>i&1: adj[u]|=1<<v;adj[v]|=1<<u
        reached=1
        while True:
            nr=reached
            for u in range(n):
                if reached>>u&1: nr|=adj[u]
            if nr==reached: break
            reached=nr
        return reached==(1<<n)-1, max(a.bit_count() for a in adj)
    all_cores=[]; result=[]; labeled=0
    for m in range(1<<len(pairs)):
        conn,d=connected_deg(m)
        if not conn:continue
        if m!=min(move(m,mp) for mp in emaps):continue
        all_cores.append(m)
        if n==5 and d<3:continue
        aut=[vm for em,vm in zip(emaps,vmaps) if move(m,em)==m]
        decorations=[s for s in range(1<<n) if s==min(move(s,vm) for vm in aut)]
        fixed=[sum(move(s,vm)==s for s in range(1<<n)) for vm in aut]
        assert len(decorations)*len(aut)==sum(fixed)
        labeled+=(len(perms)//len(aut))*(1<<n)
        result.append((m,m.bit_count(),d,len(aut),len(decorations)))
    print('n',n,'connected unlabeled cores',len(all_cores),'eligible cores',len(result),'decorated isomorphism classes',sum(x[-1] for x in result),'labeled decorated eligible cores',labeled)
    print('core edge_mask edges max_degree automorphism_order decoration_orbits')
    for x in result:print(*x)
    return result
if __name__=='__main__':
    a=data(5);b=data(3)
    assert len(a)==19 and len(b)==2
    assert sum(x[-1] for x in b)==10
