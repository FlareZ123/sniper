#!/usr/bin/env python3
"""Constructive marker-palette theorem for mixed subdivided networks.
Input multigraph has n>=1 original vertices, edge triples (u,v,L), L>=2
except direct pendant edges. Loop lengths >=3. Isolated original vertices
and components expanding to K2 are excluded. All degree-two vertices may
be left in the original multigraph. Output one word per edge.
Stdlib only; running the file checks literal expanded simple graphs.
"""
from collections import defaultdict, deque, Counter
from itertools import product
from math import gcd
from random import Random

COLORS = {0, 1, 2}

def other(*colors):
    return min(COLORS.difference(colors))

def fill(L, mu, mv, su, sv):
    """One path, marker mu/mv (None means leaf), selected su/sv."""
    A = COLORS if mu is None else ({mu} if su else COLORS-{mu})
    B = COLORS if mv is None else ({mv} if sv else COLORS-{mv})
    if L == 1:
        assert mu is None or mv is None
        assert not su and not sv
        return [min(A & B)]
    if L == 2:
        a = min(A & B)
        return [a,a]
    if L == 3:
        assert not(su and sv)
        if su:
            a = mu
            return [a,a,min(B-{a})]
        if sv:
            b = mv
            return [min(A-{b}),b,b]
        m = min(A & B)
        a,b = next((a,b) for a in sorted(A) for b in sorted(B) if a!=b)
        return [a,m,b]
    if L in (4,5):
        a,b = next((a,b) for a in sorted(A) for b in sorted(B) if a!=b)
        return [a,a,b,b] if L==4 else [a,a,other(a,b),b,b]
    a,b = min(A),min(B)
    w = [-1]*L
    w[0]=w[1]=a
    w[-2]=w[-1]=b
    for p in (0,1):
        ix=list(range(p,L,2))
        for j in range(1,len(ix)-1):
            forbidden = {w[ix[j-1]]}
            if j == len(ix)-2: forbidden.add(w[ix[-1]])
            w[ix[j]]=min(COLORS-forbidden)
    return w

def construct(n, edges):
    edges=list(edges)
    inc=[[] for _ in range(n)]
    for i,(u,v,L) in enumerate(edges):
        assert 0<=u<n and 0<=v<n and L>=1
        assert u!=v or L>=3
        inc[u].append((i,0,v))
        inc[v].append((i,1,u))
    deg=list(map(len,inc))
    assert all(deg)
    for u,v,L in edges:
        if L==1: assert min(deg[u],deg[v])==1 and max(deg[u],deg[v])>=2
    words=[None]*len(edges)
    visited=set(); modes=Counter()
    def setword(i, side, w):
        assert words[i] is None
        words[i]=list(w if side==0 else reversed(w))
    def tree(adj,root):
        parent={root:None}; order=[root]
        for v in order:
            for i,side,u in adj[v]:
                if u not in parent:
                    # at child, incidence on same edge is opposite side
                    parent[u]=(i,1-side,v)
                    order.append(u)
        return parent,order
    for start in range(n):
        if start in visited: continue
        comp=[start];visited.add(start)
        for v in comp:
            for i,side,u in inc[v]:
                if u not in visited:visited.add(u);comp.append(u)
        hubs={v for v in comp if deg[v]>=2}
        E=sorted({i for v in comp for i,_,_ in inc[v]})
        if not hubs:
            assert len(E)==1 and edges[E[0]][2]>=2
            i=E[0];words[i]=fill(edges[i][2],None,None,False,False)
            modes['path']+=1;continue
        adj={v: [(i,s,u) for i,s,u in inc[v] if u in hubs and u!=v] for v in hubs}
        root=min(hubs); parent,order=tree(adj,root)
        assert len(order)==len(hubs)
        tree_edges={a[0] for a in parent.values() if a is not None}
        double=next((i for i in E if edges[i][0]!=edges[i][1] and edges[i][0] in hubs and edges[i][1] in hubs and edges[i][2]!=3),None)
        solo=next(((v,i,s) for v in sorted(hubs) for i,s,u in inc[v] if (u==v and edges[i][2]>=4) or (deg[u]==1 and edges[i][2]>=2)),None)
        non_tree=next((i for i in E if edges[i][0]!=edges[i][1] and edges[i][0] in hubs and edges[i][1] in hubs and i not in tree_edges),None)
        sel={}
        if double is not None:
            u,v,L=edges[double];root=u
            parent,order=tree(adj,root)
            # Our chosen edge may be parallel to another. Root both ends,
            # then attach all remaining vertices by BFS from this two-root forest.
            sel[u]=(double,0);sel[v]=(double,1)
            order=[u,v]
            for w in order:
                for i,s,z in adj[w]:
                    if z not in sel: sel[z]=(i,1-s);order.append(z)
            modes['double_seed']+=1
        elif solo is not None:
            root,i,s=solo;parent,order=tree(adj,root)
            sel[root]=(i,s)
            for v in order[1:]:sel[v]=parent[v][:2]
            modes['single_seed']+=1
        elif non_tree is not None:
            u,v,L=edges[non_tree];root=u
            # Delete the non-tree edge, reroot at one endpoint. Still connected.
            a2={w:[a for a in adj[w] if a[0]!=non_tree] for w in hubs}
            parent,order=tree(a2,root);assert len(order)==len(hubs)
            sel[root]=(non_tree,0)
            for v in order[1:]:sel[v]=parent[v][:2]
            modes['cycle_seed']+=1
        else:
            # Deficient: a hub tree with only length-three edges, length-three
            # loops (triangle bouquets) and direct leaves.
            assert len(tree_edges)==len(hubs)-1
            for i in E:
                u,v,L=edges[i]
                assert L==3 or (L==1 and min(deg[u],deg[v])==1)
            if len(hubs)==1:
                root=next(iter(hubs));loops=sorted({i for i,s,u in inc[root] if u==root})
                leaves=[(i,s) for i,s,u in inc[root] if u!=root]
                q,p=len(loops),len(leaves)
                if q==0:
                    assert p>=2
                    for j,(i,s) in enumerate(leaves):setword(i,s,[min(j,2)])
                elif p==0:
                    for i in loops:words[i]=[0,2,1]
                elif p%2==0:
                    for i in loops:words[i]=[0,2,1]
                    for j,(i,s) in enumerate(leaves):setword(i,s,[2 if j<2 else 0])
                else:
                    words[loops[0]]=[0,2,2]
                    for i in loops[1:]:words[i]=[0,0,1]
                    for j,(i,s) in enumerate(leaves):setword(i,s,[0 if j<(p-1)//2 else 1])
                modes['bouquet']+=1;continue
            # Root has marker count 0 if no direct leaves, 2 otherwise.
            root=min(hubs); parent,order=tree(adj,root)
            rleaves=[(i,s) for i,s,u in inc[root] if deg[u]==1]
            rchildren=[(i,s,u) for i,s,u in adj[root]]
            rl=sorted({i for i,s,u in inc[root] if u==root})
            p,q=len(rleaves),len(rl)
            rselected=set()
            if p:
                for i,s in rleaves[:2]:rselected.add(i)
                if p==1:rselected.add(rchildren[0][0])
                assert len(rselected)==2
            for i in rl:words[i]=[0,2,1]
            for i,s in rleaves:setword(i,s,[2 if i in rselected else 0])
            mark={root:2}
            freechild=[i for i,s,u in rchildren if i not in rselected]
            flip=freechild[0] if p>2 and deg[root]%2==1 and q%2==0 else None
            for v in order[1:]:
                i,s,u=parent[v]
                if u==root:
                    selected=(i in rselected)
                    mark[v]=0 if selected else 2
                    root_color=2 if selected else (1 if i==flip else 0)
                    # child side word, child selected marker doubled
                    setword(i,s,[mark[v],mark[v],root_color])
                else:
                    mark[v]=other(mark[u]);setword(i,s,fill(3,mark[v],mark[u],True,False))
                for j,t,z in inc[v]:
                    if deg[z]==1:setword(j,t,[other(mark[v])])
                    elif z==v and words[j] is None:words[j]=fill(3,mark[v],mark[v],False,False)
            modes['deficient_tree']+=1;continue
        assert set(sel)==hubs
        # All selections consume one incidence per hub. Equality is a matching.
        uf={v:v for v in hubs}
        def find(v):
            while uf[v]!=v:uf[v]=uf[uf[v]];v=uf[v]
            return v
        def union(u,v):uf[find(u)]=find(v)
        neq=[]
        for i in E:
            u,v,L=edges[i];su=sel.get(u)==(i,0);sv=sel.get(v)==(i,1)
            if u==v:
                assert not(su or sv) or L>=4
                continue
            if u not in hubs or v not in hubs: continue
            if su and sv:
                assert L!=3
                if L==2:union(u,v)
                elif L in (4,5):neq.append((u,v))
            elif (su or sv) and L in (2,3):neq.append((u,v))
        Q={find(v):set() for v in hubs}
        for u,v in neq:
            a,b=find(u),find(v);assert a!=b
            Q[a].add(b);Q[b].add(a)
        # Degeneracy order. Pseudoforest quotient is 2-degenerate.
        work={a:set(B) for a,B in Q.items()};order=[]
        todo=deque(a for a,B in work.items() if len(B)<=2)
        while todo:
            a=todo.popleft()
            if a not in work or len(work[a])>2:continue
            B=work.pop(a);order.append(a)
            for b in B:
                work[b].remove(a)
                if len(work[b])<=2:todo.append(b)
        assert not work
        c={}
        for a in reversed(order):c[a]=min(COLORS-{c[b] for b in Q[a] if b in c})
        mark={v:c[find(v)] for v in hubs}
        for i in E:
            u,v,L=edges[i]
            words[i]=fill(L,mark.get(u),mark.get(v),sel.get(u)==(i,0),sel.get(v)==(i,1))
    assert all(w is not None and len(w)==e[2] for w,e in zip(words,edges))
    return words,modes

def verify(n,edges,words):
    """Expand literal graph and test nonnegative counts, simplicity, gcd on every edge."""
    N=n;E=[]
    for (u,v,L),w in zip(edges,words):
        assert len(w)==L and all(c in COLORS for c in w)
        z=u
        for i,c in enumerate(w):
            t=v if i==L-1 else N
            if i!=L-1:N+=1
            assert z!=t
            E.append((z,t,c));z=t
    assert len({tuple(sorted((u,v))) for u,v,c in E})==len(E)
    P=[[0,0,0] for _ in range(N)]
    for u,v,c in E:P[u][c]+=1;P[v][c]+=1
    unit=True
    for u,v,c in E:
        delta=[abs(a-b) for a,b in zip(P[u],P[v])]
        assert gcd(*delta)==1,(n,edges,words,u,v,P[u],P[v])
        unit &= 1 in delta
    return len(E),unit

def tests():
    modes=Counter();edges_checked=0;cases=0;nonunit=0
    def check(n,E):
        nonlocal edges_checked,cases,nonunit
        w,m=construct(n,E);k,unit=verify(n,E,w)
        cases+=1;edges_checked+=k;modes.update(m);nonunit+=not unit
        if not(m['deficient_tree'] or m['bouquet']):assert unit
        if all(L>=2 for u,v,L in E):assert unit
    # Exhaust all loopless four-original-vertex simple networks over lengths 2..4
    # and disjoint components, omitting isolated vertices.
    for n in range(2,5):
        pairs=[(u,v) for u in range(n) for v in range(u+1,n)]
        for vals in product((0,2,3,4),repeat=len(pairs)):
            E=[(u,v,L) for (u,v),L in zip(pairs,vals) if L]
            if len({v for u,w,L in E for v in (u,w)})==n:check(n,E)
    # Complete bouquet grid, odd/even leaves, length-three loops, paths/star.
    for q in range(41):
        for p in range(41):
            if q==0 and p<2:continue
            check(1+p,[(0,0,3)]*q+[(0,i+1,1) for i in range(p)])
    # Every deficient rooted-tree profile over a small path/tree, then mixed cases.
    for shape in [[(0,1,3)],[(0,1,3),(1,2,3)],[(0,1,3),(0,2,3)]]:
        h=1+max(max(u,v) for u,v,L in shape)
        for counts in product(range(4),repeat=2*h):
            E=list(shape);n=h
            for v in range(h):
                q,p=counts[2*v:2*v+2]
                E += [(v,v,3)]*q
                for _ in range(p):E.append((v,n,1));n+=1
            # Direct edges between two degree-one vertices cannot occur here;
            # degree-one original hubs are simply leaves on L3 paths.
            check(n,E)
    rng=Random(320126)
    for _ in range(4000):
        h=rng.randrange(1,17);n=h;E=[]
        # A connected mixed multigraph with arbitrary parallel paths and loops.
        for v in range(1,h):E.append((v,rng.randrange(v),rng.randrange(2,10)))
        for j in range(rng.randrange(0,4*h+1)):
            u,v=rng.randrange(h),rng.randrange(h)
            E.append((u,v,rng.randrange(3 if u==v else 2,10)))
        for v in range(h):
            for j in range(rng.randrange(4)):
                E.append((v,n,rng.randrange(1,10)));n+=1
        if not E:continue
        d=Counter(v for u,w,L in E for v in (u,w))
        if len(d)!=n or any(L==1 and max(d[u],d[v])==1 for u,v,L in E):continue
        check(n,E)
    print('PASS',cases,'networks;',edges_checked,'literal expanded edges;',nonunit,'nonunit robust cases;',dict(modes))

if __name__=='__main__':tests()
