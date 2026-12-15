#!/usr/bin/env python3
"""Independent lifted-presentation check; no third-party packages."""
from collections import deque
from itertools import combinations

units = (1, 3, 5, 7)
group = [(u,b) for u in units for b in range(8)]
W = (2,1,0,0,2,0,0,1)
Z = (7,10,1,-14,7,-14,1,10)

def action(g,i,side):
    u,b=g
    return (u*i+b-(4 if side and u in (3,5) else 0))%8

def inverse(g):
    u,b=g
    return (u,-u*b%8)

def word_inv(w):
    return w[::-1].swapcase()

def comm(a,b):
    return a+b+word_inv(a)+word_inv(b)

rels = ['t'*8,'rr','ss','xx',comm('r','s'),comm('r','x'),comm('s','x'),
        'rtRTTT','stSttt',comm('x','txT'),comm('x','ttxTT'),'xtt'*4]
assert len(rels)==12 and sum(map(len,rels))==70

# Check the rational intertwiner and its explicit inverse on all affine maps.
for u,b in group:
    g=(u,b)
    for i in range(8):
        for j in range(8):
            assert W[(i-action(g,j,0))%8]==W[(action(inverse(g),i,1)-j)%8]
for i in range(8):
    assert sum(W[(i-j)%8]*Z[j] for j in range(8))==48*(i==0)

# Compute coinvariant dimensions directly in F2^8, with both parity relations.
def rank_bitsets(rows):
    piv={}
    for v in rows:
        while v:
            h=v.bit_length()-1
            if h in piv:
                v^=piv[h]
            else:
                piv[h]=v
                break
    return len(piv)

H=[(u,0) for u in units]
K=[(u,4 if u in (3,5) else 0) for u in units]
for side,U in enumerate((H,K)):
    rows=[0x55,0xaa]+[(1<<i)^(1<<action(g,i,0)) for g in U for i in range(8)]
    assert 8-rank_bitsets(rows)==3+side

# Build each cover directly by lifting whole relator walks, then attaching
# private triangulated cylinders and cones. No base-simplex voltage code used.
for side in (0,1):
    volt={'t':(1,1),'r':(3,0),'s':(5,0),'x':(1,0)}
    edges=set()
    tris=set()
    n=72 # eight lifts of a 9-vertex, four-loop bouquet
    loops={}
    for k,c in enumerate('trsx'):
        for i in range(8):
            j=action(inverse(volt[c]),i,side)
            path=(i,8*(2*k+1)+i,8*(2*k+2)+i,j)
            loops[c,i]=path
            loops[c.upper(),j]=path[::-1]
            edges.update(tuple(sorted(e)) for e in zip(path,path[1:]))
    for w in rels:
        for i in range(8):
            f=[i]
            for c in w:
                f.extend(loops[c,f[-1]][1:])
            assert f[-1]==i
            f.pop()
            m=len(f)
            top=list(range(n,n+m)); apex=n+m; n+=m+1
            for j in range(m):
                k=(j+1)%m
                for tri in ((top[j],f[j],f[k]),(top[j],top[k],f[k]),(apex,top[j],top[k])):
                    tri=tuple(sorted(tri))
                    assert len(set(tri))==3 and tri not in tris
                    tris.add(tri)
                    edges.update(combinations(tri,2))
    assert (n,len(edges),len(tris))==(1848,6816,5040)
    adj=[[] for _ in range(n)]
    for a,b in edges:
        adj[a].append(b); adj[b].append(a)
    seen={0}; q=deque([0])
    while q:
        for b in adj[q.popleft()]:
            if b not in seen:
                seen.add(b); q.append(b)
    assert len(seen)==n
    index={e:i for i,e in enumerate(sorted(edges))}
    r=rank_bitsets(sum(1<<index[e] for e in combinations(t,2)) for t in sorted(tris))
    b1=len(edges)-n+1-r
    assert b1==5+side
    print(f'PASS cover {side}: f={(n,len(edges),len(tris))}, rank_F2 D2={r}, b1_F2={b1}')
print('PASS intertwiner, parity coinvariants, all lifted relators, connected literal complexes, mod-2 homology')
