#!/usr/bin/env python3
"""Construct an actual primitive three-palette, with seven plain 2-paths
per 2-tree edge. Standard library only. A piece is (u,v,L), with v=None
for a private pendant path; u=v permits returning paths only for L>=4.
Hub indices are insertion order (0,1,2 form the root triangle).
"""
from collections import Counter
from itertools import product
from math import gcd
from random import Random


def quotas(kind, d):
    if kind == 0:
        return 7, 11 if d % 2 == 0 else 4 if d % 3 == 2 else 6
    assert d % 2 == 0
    if kind == 1:
        if d % 3 != 1 and d % 5 != 4:
            return 1, 1
        if d % 3 != 2 and d % 5 != 1:
            return 1, 3
        return 1, 5
    if kind == 2:
        return (3 if d % 3 != 2 else 5 if d % 5 not in (1, 2) else 13), 5
    assert kind == 3 and 14 <= d <= 24
    return 1, 3 if d % 3 != 2 else 5


def profile(b, d, k):
    a, c = quotas(k, d)
    out = [0]*3
    out[b], out[(b+1)%3], out[(b+2)%3] = d-a-c, a, c
    assert min(out) >= 0
    return tuple(out)


def primitive(p, q):
    return gcd(*(a-b for a,b in zip(p,q))) == 1


def pair(a, b):
    return tuple(int(i==a)+int(i==b) for i in range(3))


def singleton(a):
    return tuple(int(i==a) for i in range(3))


def fill(P, Q, L, a, b):
    if L == 2:
        assert primitive(P, pair(a,b)) and primitive(Q, pair(a,b))
        return [a,b]
    states = {(a,x):[a,x] for x in range(3) if primitive(P,pair(a,x))}
    for i in range(2,L):
        nxt = {}
        for (x,y), w in states.items():
            for z in ([b] if i==L-1 else range(3)):
                if z!=x and (i<L-1 or primitive(Q,pair(y,z))):
                    nxt[y,z]=w+[z]
        states=nxt
    assert states, (P,Q,L,a,b)
    return next(iter(states.values()))


def construct(bulk, skeleton, pieces):
    n=len(bulk)
    deg=[0]*n
    adj=[set() for _ in range(n)]
    for u,v in skeleton:
        assert bulk[u]!=bulk[v]
        adj[u].add(v); adj[v].add(u)
    L2=[[[],[]] for _ in range(n)]
    L3=[[[],[]] for _ in range(n)]
    free=[[] for _ in range(n)]
    fixed=[[0,0] for _ in range(n)]
    ends=[]
    def role(u,v):
        return (bulk[v]-bulk[u])%3-1
    for i,(u,v,L) in enumerate(pieces):
        assert L>=1 and (u!=v or L>=4)
        deg[u]+=1
        if v is not None: deg[v]+=1
        ends.append([bulk[u], None if v is None else bulk[v]])
        if v is None:
            free[u].append((i,0))
        elif L==1:
            assert v in adj[u]
            lo,hi=sorted((u,v))
            ends[i]=[bulk[lo]]*2
            fixed[hi][role(hi,lo)]+=1
        elif L in (2,3):
            assert v in adj[u]
            pool=L2 if L==2 else L3
            pool[u][role(u,v)].append((i,0))
            pool[v][role(v,u)].append((i,1))
        else:
            assert u==v or v in adj[u]
            free[u].append((i,0));free[v].append((i,1))
    D={u for u in range(n) if deg[u]%2==0 and
       len(L2[u][1])+len(L3[u][0])+len(free[u])<11}
    kind=[int(u in D) for u in range(n)]
    center={}
    for u in D:
        gs=[v for v in adj[u] if role(u,v)==1]
        assert len(gs)==1
        if gs[0] in D:
            center[u]=gs[0]
    if n==3 and len(D)==3:
        kind=[3]*3
    else:
        for u,v in center.items():
            assert len(adj[u])==2 and v not in center
            other=next(w for w in adj[u] if w!=v)
            assert other not in D
            if quotas(1,deg[v])[1]==1:
                kind[u]=2
    P=[profile(b,d,k) for b,d,k in zip(bulk,deg,kind)]
    stats=Counter(kind)
    used3=set()
    for u in range(n):
        a,b=quotas(kind[u],deg[u]); f=(bulk[u]+1)%3;g=(bulk[u]+2)%3
        assert fixed[u][0]<=1 and fixed[u][1]<=1
        A=L2[u][0]+(L3[u][1] if kind[u]==2 else [])
        B=L2[u][1]+(L3[u][0]+free[u] if kind[u]==0 and deg[u]%2==0 else [])
        assert len(A)>=a-fixed[u][0] and len(B)>=b-fixed[u][1]
        for marker,ports,need in [(f,A,a-fixed[u][0]),(g,B,b-fixed[u][1])]:
            for i,side in ports[:need]:
                assert ends[i][side]==bulk[u]
                if pieces[i][1] is not None and pieces[i][2]==3:
                    assert i not in used3
                    used3.add(i)
                    if marker==f: stats['repair_L3']+=1
                ends[i][side]=marker
        if kind[u]==2 and a==13: stats['repair13']+=1
    edges=[];nextv=n
    for (u,v,L),(a,b) in zip(pieces,ends):
        if L==1:
            if v is None: v=nextv;nextv+=1
            edges.append((u,v,a));continue
        if v is None:
            # choose first inward color, then enforce distance-two inequality.
            word=[a,next(x for x in range(3) if primitive(P[u],pair(a,x))) ]
            while len(word)<L:
                word.append((word[-2]+1)%3)
            v=nextv;nextv+=1
        else:
            word=fill(P[u],P[v],L,a,b)
        path=[u]+list(range(nextv,nextv+L-1))+[v]
        nextv+=L-1
        edges.extend(zip(path,path[1:],word))
    assert len({tuple(sorted((u,v))) for u,v,c in edges})==len(edges)
    assert all(u!=v for u,v,c in edges)
    counts=[[0]*3 for _ in range(nextv)]
    for u,v,c in edges:
        counts[u][c]+=1;counts[v][c]+=1
    assert list(map(tuple,counts[:n]))==P
    assert all(primitive(counts[u],counts[v]) for u,v,c in edges)
    return len(edges),stats


def twotree(n,rng):
    bulk=[0,1,2];es=[(0,1),(0,2),(1,2)]
    for u in range(3,n):
        v,w=rng.choice(es)
        bulk.append(3-bulk[v]-bulk[w])
        es.extend([(v,u),(w,u)])
    return bulk,es


def run():
    rng=Random(541207)
    stats=Counter();edges=graphs=0
    def test(b,es,p):
        nonlocal edges,graphs
        e,s=construct(b,es,p);edges+=e;graphs+=1;stats.update(s)
        return s
    # All root multiplicities 7..10 and direct subsets, including three-way exception.
    b=[0,1,2]; es=[(0,1),(0,2),(1,2)]
    for ms in product(range(7,11),repeat=3):
        for ds in product(range(2),repeat=3):
            p=[(u,v,2) for (u,v),m in zip(es,ms) for _ in range(m)]
            p += [(u,v,1) for (u,v),d in zip(es,ds) if d]
            test(b,es,p)
    # A13 repair on u=0, its g-neighbor v=2 is deficient with B=1.
    # A=13 cannot be obtained from the twelve f-neighbor L2 ports alone.
    b=[1,2,0,1];es=[(0,1),(0,2),(1,2),(1,3),(2,3)]
    ms=[12,10,7,7,9]
    p=[(u,v,2) for (u,v),m in zip(es,ms) for _ in range(m)]
    p += [(0,2,3)]*2+[(0,1,1),(0,2,1),(1,2,1)]
    s=test(b,es,p);assert s['repair13'] and s['repair_L3']
    # Broad arbitrary lengths, extra short multiplicities, returns and pendants.
    for j in range(700):
        n=rng.randrange(3,60) if j<680 else rng.randrange(200,1001)
        b,es=twotree(n,rng);p=[]
        for u,v in es:
            p += [(u,v,2)]*rng.choice([7,7,7,8,9,10,11,15,30])
            if rng.randrange(2):p.append((u,v,1))
            if rng.randrange(3)==0:p += [(u,v,3)]*rng.randrange(1,5)
            if rng.randrange(4)==0:p.append((u,v,rng.randrange(4,12)))
        for u in range(n):
            if rng.randrange(3)==0:p.append((u,None,rng.randrange(1,9)))
            if rng.randrange(5)==0:p.append((u,u,rng.randrange(4,12)))
        test(b,es,p)
    assert stats[0] and stats[1] and stats[2] and stats[3]
    print(f'PASS graphs={graphs} literal_edges={edges} kinds={[stats[k] for k in range(4)]} repair13={stats["repair13"]} repair_L3={stats["repair_L3"]}')


if __name__=='__main__':run()
