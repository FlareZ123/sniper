#!/usr/bin/env python3
"""Exact small certificates for projective clique decompositions and gadget gluing."""
from itertools import combinations, product
from collections import Counter


def projective_pack(p):
    """Prime p (prime-power proof uses the same determinant argument)."""
    v = [(1,i) for i in range(p)] + [(0,1)]
    det = lambda x,y: (x[0]*y[1]-x[1]*y[0]) % p
    blocks = [tuple((i,(a*det(v[i],v[j]))%p) for i in range(p+1) if i!=j)
              for j in range(p+1) for a in range(1,p)]
    edge_counts = Counter(e for B in blocks for e in combinations(B,2))
    expected = {((i,x),(j,y)) for i in range(p+1) for j in range(i+1,p+1)
                for x in range(1,p) for y in range(1,p)}
    assert edge_counts.keys() == expected and set(edge_counts.values()) == {1}
    print(f'p={p}: {len(v)*(p-1)} base vertices, {len(blocks)} K_{p} blocks, {len(expected)} edges, exact decomposition')
    return blocks


def verify_gluing():
    r,m,s,g=3,7,1,2
    assert pow(g,r,m)==1 and len({pow(g,i,m) for i in range(r)})==r
    groups=[]
    for a in range(m):
        unseen=set(range(1,m))
        while unseen:
            b=min(unseen); orbit=[b*pow(g,i,m)%m for i in range(r)]
            unseen.difference_update(orbit)
            for k in range(0,r,2):
                groups.append([tuple((a+c*pow(g,i,m))%m for i in range(r)) for c in orbit[k:k+2]])
    lists=[tuple(set(t[i] for t in G) for i in range(r)) for G in groups]
    all_tuples=[t for G in groups for t in G]
    assert len(set(all_tuples))==m*(m-1)
    for i,j in combinations(range(r),2):
        assert Counter((t[i],t[j]) for t in all_tuples)==Counter((x,y) for x in range(m) for y in range(m) if x!=y)
    for G,S in zip(groups,lists):
        assert set(G)=={t for t in product(*S) if len(set(t))==r}
    base=projective_pack(r)
    vecs=list(product(range(m),repeat=2))
    nbh={('B',v,x):set() for v in set().union(*map(set,base)) for x in vecs}
    def add(u,v):
        nbh.setdefault(u,set()).add(v); nbh.setdefault(v,set()).add(u)
    for b,T in enumerate(base):
        for v,w in combinations(T,2):
            for x in vecs:
                for y in vecs:
                    if all(a!=c for a,c in zip(x,y)):
                        add(('B',v,x),('B',w,y))
        for u,v in product(range(len(groups)),repeat=2):add(('U',b,u),('V',b,v))
        for i,v in enumerate(T):
            for x in vecs:
                for u,S in enumerate(lists):
                    if x[0] in S[i]:add(('B',v,x),('U',b,u))
                    if x[1] in S[i]:add(('B',v,x),('V',b,u))
    # Bulk is 4-partite. U and V are independent, and each aux meets only 3
    # base blocks. Thus a K5 has one U, one V, from same base block, and 3
    # bulk vertices. Enumerate these directly from graph adjacency.
    edges={frozenset((u,v)) for u,ns in nbh.items() for v in ns}
    cover=Counter(); k=0
    for u in nbh:
        if u[0]!='U':continue
        for v in nbh[u]:
            if v[0]!='V':continue
            common=nbh[u]&nbh[v]
            for T in combinations(common,3):
                if all(y in nbh[x] for x,y in combinations(T,2)):
                    k+=1;cover.update(frozenset(e) for e in combinations((u,v)+T,2))
    assert cover.keys()==edges
    assert all(c==1 for e,c in cover.items() if all(v[0]=='B' for v in e))
    P=m*(m-1);L=len(groups);M=m*m
    assert len(nbh)==8*M+16*L
    assert len(edges)==8*(3*P*P+L*L+6*m*P)
    assert k==8*P*P
    print(f'glued K5 graph: n={len(nbh)}, e={len(edges)}, K5={k}; all edges covered, bulk edges unique')


if __name__=='__main__':
    for p in (3,5,7,11,13,17):projective_pack(p)
    verify_gluing()
