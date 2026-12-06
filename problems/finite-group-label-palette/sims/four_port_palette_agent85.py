#!/usr/bin/env python3
"""Deterministic four-port rank construction; stdlib only. Agent85."""
from itertools import product
import random


def xor(xs):
    z = 0
    for x in xs:
        z ^= x
    return z


def echelon(vectors):
    basis = {}
    for i, v in enumerate(vectors):
        a = 1 << i
        while v:
            j = v.bit_length() - 1
            if j not in basis:
                basis[j] = v, a
                break
            w, b = basis[j]
            v ^= w
            a ^= b
    return basis


def rank(vectors):
    return len(echelon(vectors))


def solve(vectors, v):
    basis = echelon(vectors)
    a = 0
    while v:
        j = v.bit_length() - 1
        if j not in basis:
            raise ValueError('incompatible target')
        w, b = basis[j]
        v ^= w
        a ^= b
    return a


def options(cols, r):
    return [(mask, xor(1 << c for i, c in enumerate(cols) if mask >> i & 1))
            for mask in range(16) if mask.bit_count() % 4 == r]


def boundary(rows, groups, residues, q, b):
    """rows[u] is a column per edge; groups[u] lists disjoint 4-edge index tuples.
    Return local row masks meeting residues mod4 and target column parity mask q.
    Requires rank of selected block signatures = b - number of column components.
    Isolated columns count as singleton components; their target must be zero.
    """
    assert len(rows) == len(groups) == len(residues)
    parent = list(range(b))
    def root(i):
        while parent[i] != i:
            i = parent[i]
        return i
    for row in rows:
        assert len(row) >= 3 and all(0 <= c < b for c in row)
        for c in row[1:]:
            parent[root(c)] = root(row[0])
    dimension = b - len({root(c) for c in range(b)})
    records, masks = [], [0] * len(rows)
    for u, (row, blocks, r) in enumerate(zip(rows, groups, residues)):
        assert 0 <= r < 4
        used = [i for block in blocks for i in block]
        assert len(set(used)) == len(used) and all(0 <= i < len(row) for i in used)
        if not blocks:
            masks[u] = (1 << r) - 1
        for j, block in enumerate(blocks):
            assert len(block) == 4
            cols = [row[i] for i in block]
            opts = options(cols, r if j == 0 else 0)
            sig = xor(1 << c for c in cols)
            assert len(opts) % 2 == 0 and xor(v for _, v in opts) == sig
            records.append((u, block, opts, sig))
    signatures = [x[3] for x in records]
    basis_ids = []
    for i, v in enumerate(signatures):
        if rank([signatures[j] for j in basis_ids] + [v]) > len(basis_ids):
            basis_ids.append(i)
    assert len(basis_ids) == dimension
    basis = [signatures[i] for i in basis_ids]
    pair_choices = {}
    for j, i in enumerate(basis_ids):
        opts = records[i][2]
        for a, z in zip(opts[::2], opts[1::2]):
            diff = a[1] ^ z[1]
            trial = basis[:j] + [diff] + basis[j+1:]
            if rank(trial) == dimension:
                basis = trial
                pair_choices[i] = (a[0], z[0])
                break
        else:
            raise AssertionError('basis exchange failed')
    def apply(u, block, mask):
        for j, e in enumerate(block):
            if mask >> j & 1:
                masks[u] ^= 1 << e
    for i, (u, block, opts, _) in enumerate(records):
        apply(u, block, pair_choices[i][0] if i in pair_choices else opts[0][0])
    def columns():
        return xor(1 << c for u, row in enumerate(rows) for i, c in enumerate(row)
                   if masks[u] >> i & 1)
    coeff = solve(basis, q ^ columns())
    for j, i in enumerate(basis_ids):
        if coeff >> j & 1:
            a, z = pair_choices[i]
            u, block, _, _ = records[i]
            apply(u, block, a ^ z)
    assert columns() == q
    assert [m.bit_count() % 4 for m in masks] == list(residues)
    return masks


def simple_rows(b):
    assert b >= 5
    return [[j for j in range(5) if j != i] for i in range(4)] + [[0, 1, 2, j] for j in range(5, b)]


def family(k):
    """k = 3 mod4, >=7. Return literal simple all-odd bipartite graph."""
    assert k >= 7 and k % 4 == 3
    rows = simple_rows(k+1)
    sides = [0] + [1]*k
    edges = [(0,u+1) for u in range(k)]
    comps, port_edges = [], [[] for _ in rows]
    ports = [[u for u,row in enumerate(rows) if c in row] for c in range(k+1)]
    for c, us in enumerate(ports):
        r = len(us)
        a = list(range(len(sides),len(sides)+r+4)); sides += [0]*(r+4)
        z = list(range(len(sides),len(sides)+4)); sides += [1]*4
        deleted = {(a[r+j],z[j if r%2==0 else j//2]) for j in range(4)}
        internal = [(x,y) for x in a for y in z if (x,y) not in deleted]
        vertices = a+z
        if c == 0:
            # Degree-preserving 2-switch joining a fresh K3,3.
            x,y = internal.pop(0)
            aa = list(range(len(sides),len(sides)+3)); sides += [0]*3
            zz = list(range(len(sides),len(sides)+3)); sides += [1]*3
            internal += [(v,w) for v in aa for w in zz if (v,w)!=(aa[0],zz[0])]
            internal += [(x,zz[0]),(aa[0],y)]
            vertices += aa+zz
        ids = list(range(len(edges),len(edges)+len(internal))); edges += internal
        comps.append((vertices,ids))
        for j,u in enumerate(us):
            port_edges[u].append((c,len(edges)))
            edges.append((u+1,a[j]))
    # Match the order of the four row edges to their actual columns.
    rows = [[c for c,_ in ports_u] for ports_u in port_edges]
    ids = [[i for _,i in ports_u] for ports_u in port_edges]
    return sides, edges, comps, rows, ids


def tree_parity(vertices, edge_ids, edges, demands):
    adj = {v:[] for v in vertices}
    for i in edge_ids:
        u,v = edges[i]; adj[u].append((v,i)); adj[v].append((u,i))
    root = vertices[0]; parent = {root:None}; order = [root]
    for u in order:
        for v,i in adj[u]:
            if v not in parent:
                parent[v] = (u,i); order.append(v)
    assert len(order)==len(vertices)
    red = set(); p = {v:demands[v] for v in vertices}
    for v in reversed(order[1:]):
        u,i=parent[v]
        if p[v]: red.add(i); p[u]^=1
    assert p[root]==0
    return red


def graph_case(k):
    sides,edges,comps,rows,ids=family(k)
    n=len(sides); m=len(edges); degrees=[0]*n
    assert len(set(tuple(sorted(e)) for e in edges))==m
    for u,v in edges:
        assert sides[u]!=sides[v]; degrees[u]+=1; degrees[v]+=1
    assert n==13*k+15 and m==33*k+21
    assert min(degrees)>=3 and all(d%2 for d in degrees)
    assert sum(sides)%2==0 and (m-n//2)%2==1
    p=[c^(d//2%2) for c,d in zip(sides,degrees)]
    p[0]^=1; assert sum(p)%2==0
    red=tree_parity(list(range(n)),list(range(m)),edges,p)
    center=(degrees[0]+2*sum(i in red for i in range(k)))%8
    desired=center^4
    residues=[((desired-degrees[u+1])//2-(u in red))%4 for u in range(k)]
    q=xor(1<<c for u,row in enumerate(rows) for j,c in enumerate(row) if ids[u][j] in red)
    masks=boundary(rows,[[(0,1,2,3)]]*k,residues,q,k+1)
    for u,mask in enumerate(masks):
        for j,i in enumerate(ids[u]):
            red.discard(i)
            if mask>>j&1:red.add(i)
    for vs,es in comps:
        red.difference_update(es)
        demands=p.copy(); ss=set(vs)
        for i in red:
            u,v=edges[i]
            if u in ss: demands[u]^=1
            if v in ss: demands[v]^=1
        red.update(tree_parity(vs,es,edges,demands))
    counts=[0]*n
    for i in red:
        u,v=edges[i]; counts[u]+=1; counts[v]+=1
    assert [x%2 for x in counts]==p
    weights=[(d+2*r)%8 for d,r in zip(degrees,counts)]
    assert all(weights[u]!=weights[v] for u,v in edges)
    return n,m,len(red)


def main():
    exact=0
    # Independent parity convolution: for 4 rows on 5 columns, every compatible
    # target occurs oddly, for every residue tuple (no appeal to chosen pairs).
    for residues in product(range(4),repeat=4):
        rows=simple_rows(5)
        counts=[0]*32;counts[0]=1
        for row,r in zip(rows,residues):
            next_counts=[0]*32
            for a,x in enumerate(counts):
                for _,v in options(row,r): next_counts[a^v]+=x
            counts=next_counts
        for q in range(32):
            compatible=q.bit_count()%2==sum(residues)%2
            assert bool(counts[q]%2)==compatible
            if compatible:
                boundary(rows,[[(0,1,2,3)]]*4,residues,q,5);exact+=1
    # Exact negative control: 4 simple rows on 4 columns give rank 1.
    # With all residues zero only 0 and 1111 are attainable, not 0011.
    bad=[0]*16;bad[0]=1
    for _ in range(4):
        nxt=[0]*16
        for a,x in enumerate(bad):
            for _,v in options([0,1,2,3],0):nxt[a^v]+=x
        bad=nxt
    assert {q for q,x in enumerate(bad) if x}=={0,15}
    rng=random.Random(851206); random_checks=0
    # Several disjoint blocks per row, parallel ports, unused blocks,
    # degree-three rows, and disconnected quotient. No skipped failures.
    for _ in range(1000):
        b=rng.randint(2,30); split=rng.randint(1,b)
        rows=[]; groups=[]
        for lo,hi in [(0,split),(split,b)]:
            if lo==hi:continue
            startrow=len(rows); count=rng.randint(1,hi-lo+2)
            rows.extend([[] for _ in range(count)])
            groups.extend([[] for _ in range(count)])
            for c in range(lo+1,hi):
                u=startrow+rng.randrange(count); start=len(rows[u])
                a=rng.randrange(lo,hi); rows[u]+=[lo,c,a,a]
                groups[u].append(tuple(range(start,start+4)))
            for u in range(startrow,len(rows)):
                if not rows[u]: rows[u]=[rng.randrange(lo,hi) for _ in range(3)]
                elif rng.randrange(2):
                    start=len(rows[u]); rows[u]+=[rng.randrange(lo,hi) for _ in range(4)]
                    groups[u].append(tuple(range(start,start+4)))
        r=[rng.randrange(4) for _ in rows]
        base=xor(1<<c for row,t in zip(rows,r) for c in row[:t])
        sigs=[xor(1<<rows[u][i] for i in g) for u,gs in enumerate(groups) for g in gs]
        q=base^xor(v for v in sigs if rng.randrange(2))
        boundary(rows,groups,r,q,b);random_checks+=1
    graphs=[graph_case(k) for k in (7,11,15,19,23,31,43,63)]
    print('PASS exact=%d random=%d graphs=%s edges=%d'%(exact,random_checks,graphs,sum(m for _,m,_ in graphs)))


if __name__=='__main__':main()
