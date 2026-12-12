#!/usr/bin/env python3
"""Exact witnesses for two limitations of Ore-seven coloring methods.
Python 3 standard library only.  All assertions are deterministic.
"""
from itertools import combinations, product
from collections import Counter

LOW_SETS = [(2,6),(5,7),(0,1),(6,7),(2,3,7),(0,1,5),(1,3,4),
            (1,4,7),(2,5,6),(0,3,6),(3,4,5),(0,2,4)]
COLORS = [6,9,1,5,8,7,1,6,1,2,3,2,5,3,6,4,8,1,2,4,7,4,8,6,5,3,7,9,6,4,5,3,
          4,1,3,4,2,5,3,5,3,2,1,8,9,1,4,8,3,7,2,6,8,5,7,4,5,6,7,9,6,7,6,1,2,2,3,2]

def graph(n, edges):
    g=[set() for _ in range(n)]
    for u,v in edges:
        assert 0<=u<n and 0<=v<n and u!=v and v not in g[u]
        g[u].add(v);g[v].add(u)
    return g

def conflicts(g,e,f):
    return any(u==v or v in g[u] for u in e for v in f)

def connected(g, deleted=()):
    deleted=set(deleted)
    root=next(v for v in range(len(g)) if v not in deleted)
    seen={root};stack=[root]
    while stack:
        for w in g[stack.pop()]-seen-deleted:
            seen.add(w);stack.append(w)
    return len(seen)==len(g)-len(deleted)

def validate(n, edges, colors=None):
    g=graph(n,edges)
    assert all(len(g[u])+len(g[v])<=7 for u,v in edges)
    side={0:0};stack=[0]
    while stack:
        u=stack.pop()
        for v in g[u]:
            if v in side:assert side[v]!=side[u]
            else:side[v]=1-side[u];stack.append(v)
    assert len(side)==n
    if colors is not None:
        assert len(edges)==len(colors)
        for i,j in combinations(range(len(edges)),2):
            assert colors[i]!=colors[j] or not conflicts(g,edges[i],edges[j])
    return g

def column_witness():
    counts=Counter()
    for mask in range(1<<12):
        ds=[0]*8
        for i,s in enumerate(LOW_SETS):
            if (mask>>i)&1:
                for v in s:ds[v]+=1
        if len(set(ds))==1:counts[ds[0]]+=1
    assert counts=={0:1,4:1}
    edges=[(off+v,off+8+i) for off in (0,20) for i,s in enumerate(LOW_SETS) for v in s]
    edges += [(8+i,28+i) for i in range(4)]
    g=validate(40,edges,COLORS)
    assert [len(g[v]) for v in range(40)]==[4]*8+[3]*12+[4]*8+[3]*12
    assert len(edges)==68 and max(COLORS)==9
    for k in range(3):
        for delete in combinations(range(40),k):assert connected(g,delete)
    print('column witness: 4096 subsets, only degrees 0 and 4; 40 vertices, 68 edges, 3-connected, explicit strong 9-coloring PASS')

P=set(range(12))
UA=[{0,1},{6,7},{8,9}]; LA=[{2,3,4,5},{8,9,10,11},{0,1,6,7}]
UB=[{0,1,2},{0,1,2},{6,7,8}]; LB=[{3,4,5},{6,7,8},{0,1,2}]

def side_gadgets(d, U, L):
    n=3;edges=[];colors=[];leaves=[]
    for i in range(3):
        outer=iter(sorted(P-U[i]-L[i]))
        for c in sorted(U[i]):
            h=n;n+=1;edges.append((i,h));colors.append(c)
            for _ in range(6-d):
                leaf=n;n+=1;leaves.append(leaf);edges.append((h,leaf));colors.append(next(outer))
        assert next(outer,None) is None
    fixed=len(edges)
    for i,u in enumerate(leaves):
        v=leaves[(i+1)%len(leaves)];w=n;n+=1
        edges.extend([(u,w),(w,v)])
    g=graph(n,edges)
    for i in range(fixed,len(edges)):
        used={c for f,c in zip(edges[:i],colors) if conflicts(g,edges[i],f)}
        colors.append(min(P-used))
    validate(n,edges,colors)
    assert all(connected(g,[v]) for v in range(n))
    for i in range(3):
        inc={c for e,c in zip(edges,colors) if i in e}
        forbidden={c for e,c in zip(edges,colors) if any(v==i or v in g[i] for v in e)}
        assert inc==U[i] and P-forbidden==L[i]
    return n,edges,colors

def palette_witness():
    a,ea,ca=side_gadgets(3,UA,LA)
    b,eb,cb=side_gadgets(4,UB,LB)
    edges=ea+[(u+a,v+a) for u,v in eb]+[(i,i+a) for i in range(3)]
    g=validate(a+b,edges)
    assert all(len(g[i])==3 and len(g[i+a])==4 for i in range(3))
    # Selected color pairs must be mapped by one permutation. The cross
    # rectangle condition alone rules out every pair of representative triples.
    checked=0
    for aa in product(*LA):
        for bb in product(*LB):
            checked+=1
            assert any(aa[i] in UA[j] and bb[i] in UB[j] for i in range(3) for j in range(3))
    assert checked==1728
    # Explicitly exhibit a global coloring (not a counterexample to the conjecture).
    C=[{j for j,f in enumerate(edges) if i!=j and conflicts(g,e,f)} for i,e in enumerate(edges)]
    col={}
    while len(col)<len(edges):
        i=max((i for i in range(len(edges)) if i not in col), key=lambda i:(len({col[j] for j in C[i] if j in col}),len(C[i]),-i))
        used={col[j] for j in C[i] if j in col}
        col[i]=min(P-used)
    validate(a+b,edges,[col[i] for i in range(len(edges))])
    print(f'palette witness: {a+b} vertices, {len(edges)} edges; both sides 2-connected; {checked} representative pairs obstructed; global strong {max(col.values())+1}-coloring PASS')

if __name__=='__main__':
    column_witness();palette_witness()
