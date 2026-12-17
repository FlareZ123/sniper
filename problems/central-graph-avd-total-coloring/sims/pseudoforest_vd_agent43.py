"""Construct full VD edge colorings of central graphs whose direct-edge graph is a pseudoforest.

H is the complement of G on original vertices 0,...,n-1. H edges are direct
edges of C(G); all other pairs are subdivided. A row[u][v] is the color
on the edge from original u towards original v (the direct edge if uv in H,
otherwise the incidence at u of the subdivision of uv).
"""
from itertools import combinations
import random

def normalized(n, edges):
    E = set()
    for u,v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v
        E.add((min(u,v), max(u,v)))
    return E

def components(n, H):
    A=[set() for _ in range(n)]
    for u,v in H:
        A[u].add(v); A[v].add(u)
    seen=set()
    comps=[]
    for root in range(n):
        if root in seen: continue
        todo=[root]; seen.add(root); C=[]
        while todo:
            u=todo.pop(); C.append(u)
            for v in A[u]:
                if v not in seen:
                    seen.add(v); todo.append(v)
        C.sort()
        h=sum(len(A[u]) for u in C)//2
        if h>len(C):
            return A, None
        comps.append((C,h))
    return A, comps

def plan(n, H):
    """Return (parent, repair target dict, color count) or None if not pseudoforest."""
    assert n>=4
    A, comps=components(n,H)
    if comps is None: return None
    p=list(range(n)); children=[[] for _ in range(n)]
    repairs={}; bad=[]; cycle_donors=[]
    # Populate parents using a rooted forest outside the directed cycle.
    def grow(roots, Cset):
        seen=set(roots); order=list(roots)
        for u in order:
            for v in sorted(A[u]):
                if v not in seen:
                    seen.add(v); p[v]=u; children[u].append(v); order.append(v)
        assert seen==Cset
        return order
    def tokens(order, skip):
        T={}
        for u in reversed(order):
            if u in skip: continue
            ch=children[u]
            if not ch: T[u]=u
            else:
                for j in range(1,len(ch)):
                    repairs[ch[j]]=T[ch[j-1]]
                T[u]=T[ch[-1]]
        return T
    for C,h in comps:
        if h==0: continue
        if h==len(C)-1:
            if len(C)==2:
                r,u=C; p[u]=r
                bad.append(u)
                continue
            r=max(C,key=lambda u:len(A[u]))
            order=grow([r],set(C))
            ch=children[r]
            if len(C)==3:
                assert len(ch)==2
                bad.extend(ch)
                continue
            assert len(ch)>=2
            T=tokens(order,{r})
            for j,u in enumerate(ch):
                repairs[u]=T[ch[(j+1)%len(ch)]]
        else:
            assert h==len(C)
            # Strip leaves: the remaining core is the unique cycle.
            deg={u:len(A[u]) for u in C}
            queue=[u for u in C if deg[u]==1]
            for u in queue:
                deg[u]=0
                for v in A[u]:
                    if deg[v]>0:
                        deg[v]-=1
                        if deg[v]==1: queue.append(v)
            core={u for u in C if deg[u]>0}
            assert len(core)>=3 and all(deg[u]==2 for u in core)
            first=min(core); cycle=[first]
            nxt=min(A[first]&core)
            while nxt!=first:
                prev=cycle[-1]; cycle.append(nxt)
                nxt=next(iter((A[nxt]&core)-{prev}))
            assert set(cycle)==core
            for j,u in enumerate(cycle):
                p[u]=cycle[j-1]
            order=grow(cycle,set(C))
            T=tokens(order,core)
            cycle_donors.extend(cycle)
            for j,u in enumerate(cycle):
                ch=children[u]
                if ch:
                    for i in range(1,len(ch)):
                        repairs[ch[i]]=T[ch[i-1]]
                    repairs[cycle[(j+1)%len(cycle)]]=T[ch[-1]]
    # Resolve small tree components (one edge or two adjacent edges).
    if len(bad)>=3:
        for j,u in enumerate(bad):
            repairs[u]=bad[(j+1)%len(bad)]
    elif bad:
        if repairs:
            a,b=next(iter(repairs.items()))
            del repairs[a]
            repairs[a]=bad[0]
            for j,u in enumerate(bad):
                repairs[u]=bad[j+1] if j+1<len(bad) else b
        elif cycle_donors:
            a=cycle_donors[0]
            repairs[a]=bad[0]
            for j,u in enumerate(bad):
                repairs[u]=bad[j+1] if j+1<len(bad) else p[a]
        else:
            assert len(H) in (1,2)
            # For these two forbidden sizes, use an extra color n.
            if len(bad)==1:
                x=bad[0]
                repairs[x]=next(v for v in range(n) if v!=x and v not in A[x])
            else:
                x,y=bad
                if p[x]==p[y]:
                    z=next(v for v in range(n) if v not in (x,y,p[x]))
                    repairs[x]=y; repairs[y]=z
                else:
                    repairs[x]=p[y]; repairs[y]=x
            return p,repairs,n+1
    assert len(H) not in (1,2)
    return p,repairs,n

def construct(n,edges):
    H=normalized(n,edges)
    P=plan(n,H)
    if P is None: return None
    p,repairs,k=P
    # The parent map determines precisely the oriented direct graph.
    assert H=={(min(u,p[u]),max(u,p[u])) for u in range(n) if p[u]!=u}
    assert all(p[p[u]]!=u for u in range(n) if p[u]!=u)
    for u,v in repairs.items():
        assert u!=v and (min(u,v),max(u,v)) not in H and p[u]!=u
        assert repairs.get(v)!=u
    rows=[[None]*n for _ in range(n)]
    for u in range(n):
        for v in range(n):
            if u==v: continue
            if repairs.get(u)==v:
                rows[u][v]=p[u] if k==n else n
            else:
                rows[u][v]=u if v==p[u] else v
    verify(n,H,k,rows)
    return k,rows

def verify(n,H,k,rows):
    """Independent literal check of all original and subdivision palettes."""
    palettes=set()
    for u in range(n):
        r=[rows[u][v] for v in range(n) if v!=u]
        assert len(r)==n-1 and len(set(r))==n-1
        assert all(isinstance(c,int) and 0<=c<k for c in r)
        S=frozenset(r); assert S not in palettes; palettes.add(S)
    for u,v in combinations(range(n),2):
        a,b=rows[u][v],rows[v][u]
        if (u,v) in H:
            assert a==b
        else:
            assert a!=b
            S=frozenset((a,b)); assert S not in palettes; palettes.add(S)
    assert len(palettes)==n+n*(n-1)//2-len(H)
    assert k==n+(len(H) in (1,2))

def random_pseudoforest(n,rng):
    # Randomly create forest components, then add <=1 nonedge per component.
    E=set()
    for u in range(1,n):
        if rng.random()<0.8:
            E.add((rng.randrange(u),u))
    A,cs=components(n,E)
    for C,h in cs:
        options=[(u,v) for u,v in combinations(C,2) if (u,v) not in E]
        if options and rng.random()<0.55:
            E.add(rng.choice(options))
    perm=list(range(n)); rng.shuffle(perm)
    return normalized(n,((perm[u],perm[v]) for u,v in E))

def main():
    counts={}
    for n in range(4,7):
        pairs=list(combinations(range(n),2)); count=0
        for mask in range(1<<len(pairs)):
            E={e for j,e in enumerate(pairs) if (mask>>j)&1}
            result=construct(n,E)
            if result is not None: count+=1
        counts[n]=count
    rng=random.Random(434325)
    total=0
    for n in (7,8,10,16,30,64):
        for _ in range(100):
            assert construct(n,random_pseudoforest(n,rng)) is not None
            total+=1
    # Explicit cases of the exceptional splice, including pure cycle donors.
    fixtures=[
        (4,[(0,1)]),
        (4,[(0,1),(1,2)]),
        (4,[(0,1),(2,3)]),
        (5,[(0,1),(2,3),(3,4),(2,4)]),
        (6,[(0,1),(1,2),(3,4),(4,5),(3,5)]),
        (6,[(0,1),(2,3),(3,4),(4,5)]),
        (7,[(0,1),(1,2),(3,4),(4,5),(5,6),(3,6)]),
        (6,[(0,1),(1,2),(2,0),(1,3),(3,4),(3,5)]),
        (6,[(0,1),(2,3),(4,5)]),
    ]
    for n,E in fixtures: assert construct(n,E) is not None
    print("labeled pseudoforests checked:",counts)
    print("random pseudoforests checked:",total)
    print("targeted fixtures checked:",len(fixtures))
    print("PASS")

if __name__=="__main__":
    main()
