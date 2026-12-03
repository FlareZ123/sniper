#!/usr/bin/env python3
"""Exact small-instance regression for split-cell geodesic hardness.

Works on the length/cost macrograph before replacing each edge by internally
vertex-disjoint unit chains. Distances are integer and all shortest paths are
enumerated. No floating-point optimization or external package is used.
"""
from collections import defaultdict
from itertools import product
import heapq


class Graph:
    def __init__(self):
        self.edges = []
        self.adj = defaultdict(list)

    def edge(self, u, v, length, cost, kind):
        assert u != v and length >= 2 and length % 2 == 0
        assert all(w != v for w, _, _ in self.adj[u]), (u,v)
        idx = len(self.edges)
        self.edges.append((u, v, length, cost, kind))
        self.adj[u].append((v, length, idx))
        self.adj[v].append((u, length, idx))
        return idx

    def distances(self, s):
        d = {s: 0}
        q = [(0, s)]
        while q:
            ds, u = heapq.heappop(q)
            if ds != d[u]:
                continue
            for v, w, _ in self.adj[u]:
                z = ds + w
                if z < d.get(v, float('inf')):
                    d[v] = z
                    heapq.heappush(q, (z, v))
        return d

    def geodesics(self, s, t):
        ds, dt = self.distances(s), self.distances(t)
        d = ds[t]
        ans = set()
        def visit(u, mask):
            if u == t:
                ans.add(mask)
                return
            for v, w, e in self.adj[u]:
                if ds[u] + w == ds[v] and ds[v] + dt[v] == d:
                    visit(v, mask | (1 << e))
        visit(s, 0)
        return d, ans


def make_instance(k, pattern, n):
    """All grid cells deletable; allowed-cell mask specifies a host instance."""
    m = len(pattern)
    deg = [sum(i in p for p in pattern) for i in range(k)]
    assert all(deg) and all(i < j for i,j in pattern)
    B = 13*m + 40
    protected = B + 1
    C = 100*(n+1)
    H = 8*n - 6
    A = C + 1 - H//2
    L = 10*(C+2*n+1)
    Q = 2*L - 2
    g = Graph()
    chains, connectors, grids, cells, attach, shortcuts = {}, {}, {}, {}, {}, {}
    def add(u,v,w,c,kind):
        return g.edge(u,v,w,c,kind)
    def path(name, cost):
        vs = [('P',name,a) for a in range(n+1)]
        es = [add(vs[a],vs[a+1],2,cost,'selection') for a in range(n)]
        chains[name]=(vs,es,cost)
    for i in range(k):
        path(('Z',i),2*deg[i])
    oriented = [(i,j) for p in pattern for i,j in (p,p[::-1])]
    for i,j in oriented:
        for ty in ('X','Y'):
            name=(ty,i,j)
            path(name,2)
            for a in range(n+1):
                connectors[name,a]=add(chains[name][0][a],chains[('Z',i)][0][a],C,protected,'connector')
    for i,j in pattern:
        def U(a,b): return ('U',i,j,a,b)
        def V(a,b): return ('V',i,j,a,b)
        right,down = {},{}
        for a,b in product(range(1,n+1),repeat=2):
            cells[i,j,a,b] = add(U(a,b),V(a,b),2,1,'cell')
            if b<n: right[a,b]=add(V(a,b),U(a,b+1),6,protected,'grid-link')
            if a<n: down[a,b]=add(V(a,b),U(a+1,b),6,protected,'grid-link')
        for a in range(1,n+1):
            for name,end,v in [(('X',i,j),a,U(a,1)), (('Y',i,j),a-1,V(a,n)),
                               (('X',j,i),a,U(1,a)), (('Y',j,i),a-1,V(n,a))]:
                grids[name,a] = add(chains[name][0][end],v,A,protected,'grid-access')
        grids[i,j,'right']=right
        grids[i,j,'down']=down
    pairs=[]
    def terminal_pair(tag, starts, ends):
        s,t=('T',tag,0),('T',tag,1)
        pairs.append((s,t))
        for v in starts: attach[s,v]=add(s,v,L,protected,'terminal-stem')
        for v in ends: attach[t,v]=add(t,v,L,protected,'terminal-stem')
        return s,t
    s0,t0=terminal_pair(0,[v[0][0] for v in chains.values()],[v[0][-1] for v in chains.values()])
    s1,t1=terminal_pair(1,[chains['X',i,j][0][0] for i,j in oriented],[chains['Z',i][0][-1] for i in range(k)])
    s2,t2=terminal_pair(2,[chains['Z',i][0][0] for i in range(k)],[chains['Y',i,j][0][-1] for i,j in oriented])
    for tag,group in [(3,pattern),(4,[p[::-1] for p in pattern])]:
        terminal_pair(tag,[chains['X',i,j][0][-1] for i,j in group],[chains['Y',i,j][0][0] for i,j in group])
    terms=[v for p in pairs for v in p]
    for a,s in enumerate(terms):
        for b,t in enumerate(terms[a+1:],a+1):
            if (s,t) not in pairs:
                shortcuts[s,t]=add(s,t,Q,1,'shortcut')
    def bit(*es): return sum(1<<e for e in es)
    def seg(name,a,b): return bit(*chains[name][1][min(a,b):max(a,b)])
    def ext(s,t,P,a,R,b): return bit(attach[s,chains[P][0][a]],attach[t,chains[R][0][b]])
    expected=[]
    expected.append((2*L+2*n,{ext(s0,t0,P,0,P,n)|seg(P,0,n) for P in chains}))
    paths1,paths2=set(),set()
    for i,j in oriented:
        X,Y,Z=('X',i,j),('Y',i,j),('Z',i)
        for a in range(n+1):
            paths1.add(ext(s1,t1,X,0,Z,n)|seg(X,0,a)|bit(connectors[X,a])|seg(Z,a,n))
            paths2.add(ext(s2,t2,Z,0,Y,n)|seg(Z,0,a)|bit(connectors[Y,a])|seg(Y,a,n))
    expected += [(2*L+C+2*n,paths1),(2*L+C+2*n,paths2)]
    for tag,group in [(3,pattern),(4,[p[::-1] for p in pattern])]:
        s,t=pairs[tag]
        paths=set()
        for i,j in group:
            X,Y,Z=('X',i,j),('Y',i,j),('Z',i)
            for ii,jj in group:
                if ii!=i:continue
                R=('Y',ii,jj)
                for a in range(n+1):
                    for b in range(a+1):
                        paths.add(ext(s,t,X,n,R,0)|seg(X,n,a)|bit(connectors[X,a])|seg(Z,a,b)|bit(connectors[R,b])|seg(R,b,0))
            lo,hi=sorted((i,j))
            for a in range(1,n+1):
                if i<j:
                    es=[cells[lo,hi,a,b] for b in range(1,n+1)]
                    es += [grids[lo,hi,'right'][a,b] for b in range(1,n)]
                else:
                    es=[cells[lo,hi,b,a] for b in range(1,n+1)]
                    es += [grids[lo,hi,'down'][b,a] for b in range(1,n)]
                paths.add(ext(s,t,X,n,Y,0)|seg(X,n,a)|bit(grids[X,a],grids[Y,a],*es)|seg(Y,a-1,0))
        expected.append((2*L+2*C+2*n,paths))
    actual=[]
    for (s,t),want in zip(pairs,expected):
        found=g.geodesics(s,t)
        assert found==want, (k,pattern,n,s,t,found[0],want[0],len(found[1]),len(want[1]),len(found[1]-want[1]),len(want[1]-found[1]))
        actual += list(found[1])
    for (s,t),e in shortcuts.items():
        assert g.geodesics(s,t)==(Q,{1<<e})
    assert len(shortcuts)==40
    return g,chains,cells,actual


def enumerate_feasible_cell_masks(k,pattern,n):
    """Enumerate all budget-feasible heavy selections, then branch on uncovered
    actual geodesics, using only unit cells for the residual budget. All cells
    are initially allowed. A host allows exactly those masks contained in its
    adjacency mask. This is independent of the inequality/charging argument.
    """
    g,chains,cells,paths=make_instance(k,pattern,n)
    m=len(pattern)
    cellids=list(cells.values())
    cmask=sum(1<<e for e in cellids)
    # Collapse each path to all deletable logical edges. Stems/shortcuts and
    # protected links cannot help with the five designated demands.
    heavyids=[e for _,es,_ in chains.values() for e in es]
    hmask=sum(1<<e for e in heavyids)
    paths=list(set(p&(hmask|cmask) for p in paths))
    bycost=[]
    from itertools import combinations
    for _,es,cost in chains.values():
        opts=[]
        for r in range(1,min(n,1+m//cost)+1):
            for sub in combinations(es,r):opts.append((sum(1<<e for e in sub),(r-1)*cost))
        bycost.append(opts)
    feasible=set()
    tested=0
    def residual(uncovered,b,chosen):
        if not uncovered:
            feasible.add(chosen)
            return
        if b==0:return
        p=min(uncovered,key=int.bit_count)
        while p:
            e=p&-p;p-=e
            residual([q for q in uncovered if not q&e],b-1,chosen|e)
    def visit(i,mask,extra):
        nonlocal tested
        if extra>m:return
        if i==len(bycost):
            tested+=1
            uncovered=[p&cmask for p in paths if not p&mask]
            if not any(p==0 for p in uncovered):
                residual(uncovered,m-extra,0)
            return
        for q,c in bycost[i]:visit(i+1,mask|q,extra+c)
    visit(0,0,0)
    # compare all possible host adjacency patterns, no random sampling
    clique=[]
    for selection in product(range(1,n+1),repeat=k):
        clique.append(sum(1<<cells[i,j,selection[i],selection[j]] for i,j in pattern))
    assert feasible==set(clique),(len(feasible),len(clique),feasible^set(clique))
    for allowed in range(1<<len(cellids)):
        allowedmask=sum(1<<e for a,e in enumerate(cellids) if allowed>>a&1)
        found=any(q&allowedmask==q for q in feasible)
        want=any(q&allowedmask==q for q in clique)
        assert found==want
    print('exhaustive',k,pattern,n,'heavy selections',tested,'cell masks',len(feasible),'host instances',1<<len(cellids))
    return tested,1<<len(cellids)


def main():
    cases=[(2,[(0,1)],2),(2,[(0,1)],3),(3,[(0,1),(1,2)],2),(3,[(0,1),(0,2),(1,2)],2)]
    totals=[0,0]
    for args in cases:
        a,b=enumerate_feasible_cell_masks(*args);totals[0]+=a;totals[1]+=b
    larger=[(4,[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)],4),(4,[(0,1),(1,2),(2,3)],5),(5,[(0,1),(0,2),(0,3),(0,4)],3),(6,[(0,1),(2,3),(4,5)],3)]
    paths=0
    for k,p,n in larger:
        g,_,_,actual=make_instance(k,p,n)
        paths+=len(actual)+40
        print('geodesic families',k,len(p),n,'vertices',len(g.adj),'edges',len(g.edges),'paths',len(actual)+40)
    print('PASS: exhaustive heavy selections',totals[0],'host instances',totals[1],'additional exact geodesics',paths)

if __name__=='__main__':main()
