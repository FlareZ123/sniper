#!/usr/bin/env python3
"""Exact bounded audit of Goddard-Henning planar half-order equality.

No numerical solver or graph library needed for enumeration.  Enumerate all
weighted attachment supports and all bipartite high cores for 3 <= a <= b,
2m <= 16. Necessary planar-core tests can only enlarge the search.  Check
all maximal independent core sets literally.  Canonicalize under side
permutations (and interchange when a=b). Verify explicit planar rotation
systems for every survivor and all full-graph independent dominating sets.
"""
from itertools import combinations, permutations, product


def pairs(n):
    return list(combinations(range(n), 2))


def profiles(n, total):
    """All ordered weights 0 or >=2, summing to total, on all unordered pairs."""
    def go(k, rem):
        if k == 0:
            if rem == 0:
                yield ()
            return
        for w in [0] + list(range(2, rem+1)):
            for rest in go(k-1, rem-w):
                yield (w,) + rest
    return list(go(len(pairs(n)), total))


def canonical_profiles(n, total):
    keys=set()
    for w in profiles(n,total):
        d=dict(zip(pairs(n),w))
        if sum(x>0 for x in w)<2: continue
        keys.add(min(tuple(d[tuple(sorted((p[i],p[j])))] for i,j in pairs(n)) for p in permutations(range(n))))
    return sorted(keys)

def support(n, w):
    return [(u, v, x) for (u,v),x in zip(pairs(n),w) if x]


def nec_core(a,b,mask,wa,wb):
    """Necessary conditions only, all from simple planarity and A68 theorem."""
    if mask.bit_count() > 2*(a+b)-4:
        return False
    rows=[(mask>>(i*b))&((1<<b)-1) for i in range(a)]
    cols=[sum(((rows[i]>>j)&1)<<i for i in range(a)) for j in range(b)]
    if min(x.bit_count() for x in rows+cols) < 2:
        return False
    if any((rows[i]&rows[j]&rows[k]).bit_count() >=3 for i,j,k in combinations(range(a),3)):
        return False
    sa,sb=support(a,wa),support(b,wb)
    if any(rows[i].bit_count()+sum(w for u,v,w in sa if i in (u,v)) <3 for i in range(a)):
        return False
    if any(cols[j].bit_count()+sum(w for u,v,w in sb if j in (u,v)) <3 for j in range(b)):
        return False
    if any(not any((r>>u)&1 and (r>>v)&1 for u,v,w in sb) for r in rows):
        return False
    if any(not any((r>>u)&1 and (r>>v)&1 for u,v,w in sa) for r in cols):
        return False
    n,e=edge_list(a,b,mask,wa,wb,False)
    adj=[set() for _ in range(n)]
    for u,v in e: adj[u].add(v); adj[v].add(u)
    seen={0}; stack=[0]
    while stack:
        v=stack.pop()
        for u in adj[v]-seen:
            seen.add(u); stack.append(u)
    return len(seen)==n


def core_costs(a,b,mask,wa,wb):
    """Enumerate all maximal independent sets of H, checking literal conditions."""
    adj = [0]*(a+b)
    for i,j in product(range(a),range(b)):
        if mask>>(i*b+j)&1:
            adj[i] |= 1<<(a+j)
            adj[a+j] |= 1<<i
    sa = support(a,wa)+[(a+u,a+v,w) for u,v,w in support(b,wb)]
    for s in range(1<<(a+b)):
        if any((s>>i)&1 and (s&adj[i]) for i in range(a+b)):
            continue
        if any(not ((s>>i)&1 or s&adj[i]) for i in range(a+b)):
            continue
        yield s, s.bit_count()+sum(w for u,v,w in sa if not (s>>u&1 or s>>v&1))


def canonical(a,b,mask,wa,wb):
    """Canonical under independent relabelings of the two parts."""
    sa=dict(zip(pairs(a),wa)); sb=dict(zip(pairs(b),wb))
    keys=[]
    for pa,pb in product(permutations(range(a)),permutations(range(b))):
        aa=tuple(sa[tuple(sorted((pa[i],pa[j])))] for i,j in pairs(a))
        bb=tuple(sb[tuple(sorted((pb[i],pb[j])))] for i,j in pairs(b))
        mm=sum(((mask>>(pa[i]*b+pb[j]))&1)<<(i*b+j) for i,j in product(range(a),range(b)))
        keys.append((mm,aa,bb))
        if a==b:
            mt=sum(((mm>>(i*b+j))&1)<<(j*a+i) for i,j in product(range(a),range(b)))
            keys.append((mt,bb,aa))
    return min(keys)


def edge_list(a,b,mask,wa,wb,expand):
    edges=[(i,a+j) for i,j in product(range(a),range(b)) if (mask>>(i*b+j))&1]
    att=support(a,wa)+[(a+u,a+v,w) for u,v,w in support(b,wb)]
    n=a+b
    for u,v,w in att:
        if expand:
            for _ in range(w):
                edges += [(u,n),(v,n)]
                n += 1
        else:
            edges += [(u,v)]
    return n,edges


def full_ids(n,edges):
    adj=[0]*n
    for u,v in edges:
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    sizes=[]
    for s in range(1<<n):
        if any(s>>i&1 and s&adj[i] for i in range(n)):
            continue
        if all(s>>i&1 or s&adj[i] for i in range(n)):
            sizes.append(s.bit_count())
    return min(sizes),len(sizes)


def verify_rotation(n,edges,rotation):
    """Orientable cellular rotation system: Euler characteristic 2 -> sphere.
    Connectedness verified separately. All cyclic successor lists literal."""
    adj=[set() for _ in range(n)]
    for u,v in edges:
        adj[u].add(v); adj[v].add(u)
    assert all(len(r)==len(set(r)) and set(r)==adj[i] for i,r in enumerate(rotation))
    seen={0}; stack=[0]
    while stack:
        v=stack.pop()
        for u in adj[v]-seen:
            seen.add(u); stack.append(u)
    assert len(seen)==n
    darts={(u,v) for u in range(n) for v in adj[u]}; faces=[]
    while darts:
        start=min(darts); cur=start; face=[]
        while True:
            assert cur in darts
            darts.remove(cur); u,v=cur; face.append(u)
            r=rotation[v]; cur=(v,r[(r.index(u)+1)%len(r)])
            if cur==start: break
        faces.append(face)
    assert n-len(edges)+len(faces)==2
    return faces


def run():
    survivors={}
    for m in range(5,9):
        for a in range(3,m-1):
            for b in range(a,m-1):
                # A unique support pair forces A size 2 in a planar equality graph;
                # so both totals >= 4, regardless of high-side sizes >=3.
                if min(m-a,m-b)<4:
                    continue
                feasible=0; raw=0; keys=set()
                for wa,wb in product(canonical_profiles(a,m-b),canonical_profiles(b,m-a)):
                    if sum(x>0 for x in wa)<2 or sum(x>0 for x in wb)<2:
                        continue
                    sa,sb=support(a,wa),support(b,wb)
                    row_options=[[r for r in range(1<<b) if r.bit_count()>=2 and r.bit_count()+sum(w for u,v,w in sa if i in (u,v))>=3 and any((r>>u)&1 and (r>>v)&1 for u,v,w in sb)] for i in range(a)]
                    for rows in product(*row_options):
                        mask=sum(r<<(i*b) for i,r in enumerate(rows))
                        if not nec_core(a,b,mask,wa,wb):
                            continue
                        feasible += 1
                        if min(c for s,c in core_costs(a,b,mask,wa,wb))<m:
                            continue
                        raw+=1; keys.add(canonical(a,b,mask,wa,wb))
                print(f'm={m} a={a} b={b} necessary={feasible} surviving_labeled={raw} types={len(keys)}')
                for k in sorted(keys):
                    print('  ',k)
                    assert (m,a,b) not in survivors
                    survivors[m,a,b]=k
    assert set(survivors)=={(8,3,3),(8,3,4),(8,4,4)}
    expected = {
        (8,3,3): (255,(3,0,2),(3,0,2)),
        (8,3,4): (1023,(2,0,2),(3,0,0,0,0,2)),
        (8,4,4): (13311,(2,0,0,0,0,2),(2,0,0,0,0,2)),
    }
    assert survivors == expected
    rotations = {
        (8,3,3): ((3,4,5,1),(3,0,5,4,2),(4,3,1),(0,1,2,4),(1,5,0,3,2),(4,1,0)),
        (8,3,4): ((3,4,6,5,1),(3,0,5,6,4,2),(4,3,1),(0,1,2,4),(1,0,3,2),(1,0,6),(5,0,1)),
        (8,4,4): ((4,5,7,6,1),(4,0,6,7,5),(5,4,3),(2,4,5),(0,1,5,3,2),(1,0,2,3,4),(1,0,7),(6,0,1)),
    }
    for (m,a,b),(mask,wa,wb) in survivors.items():
        n,edges = edge_list(a,b,mask,wa,wb,False)
        faces = verify_rotation(n,edges,rotations[m,a,b])
        n,edges = edge_list(a,b,mask,wa,wb,True)
        degrees = [sum(v in e for e in edges) for v in range(n)]
        assert n == 16 and min(degrees) == 2
        assert all(d >= 3 for d in degrees[:a+b])
        assert all(d == 2 for d in degrees[a+b:])
        assert full_ids(n,edges) == (8,8)
        print(f'  sphere and literal expanded graph verified: {(m,a,b)}, faces={len(faces)}, i=8, IDS=8')
    return survivors

if __name__=='__main__':
    run()
