from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import isqrt
from random import Random


def observations(edges, n):
    # Direct path-union hulls; no cherry/omission formula in the generator.
    adj = defaultdict(list)
    for i, (a, b, w) in enumerate(edges):
        adj[a].append((b, i, w)); adj[b].append((a, i, w))
    paths, dist = {}, {}
    for a in range(n):
        stack = [(a, -1, frozenset(), 0)]
        while stack:
            v, par, path, length = stack.pop()
            if v < n and v > a:
                paths[a, v] = path; dist[a, v] = length
            for u, i, w in adj[v]:
                if u != par:
                    stack.append((u, v, path | {i}, length + w))
    def hull(leaves):
        inds = set().union(*(paths[i, j] for i, j in combinations(sorted(leaves), 2)))
        return sum(edges[i][2] for i in inds)
    allv = set(range(n)); L = hull(allv)
    pend = {x: L-hull(allv-{x}) for x in allv}
    counts = Counter(pend.values()); rows = defaultdict(Counter)
    rhs = defaultdict(Counter); pminus = Counter(); qminus = Counter()
    P = sum(dist.values()); Q = sum(d*d for d in dist.values())
    for x in allv:
        rem = allv-{x}; p = pend[x]
        ds = [dist[i,j] for i,j in combinations(sorted(rem),2)]
        pminus[p] += sum(ds); qminus[p] += sum(d*d for d in ds)
        for y in rem:
            b = L-hull(rem-{y})
            rows[p][b] += 1
            rhs[b][p] += sum(dist[i,j] for i,j in combinations(sorted(rem-{y}),2))
    return counts, rows, rhs, P, Q, pminus, qminus, pend, dist


def reconstruct(counts, rows, rhs, P, Q, pminus, qminus):
    # Recover collapsed omission multigraphs from exact ordered histograms.
    labels = sorted(counts); D = next((p for p in labels if counts[p]==2), None)
    base = {p: Counter({p+q: counts[q]-(q==p) for q in labels}) for p in labels}
    base = {p: Counter({b: counts[p]*c for b,c in row.items() if c}) for p,row in base.items()}
    exceptional = {}
    def diff(a, b):
        return {k:a[k]-b[k] for k in a.keys()|b.keys() if a[k]!=b[k]}
    for p in labels:
        if counts[p]!=1: continue
        delta = diff(rows[p],base[p])
        if not delta: continue
        assert sorted(delta.values())==[-1,1]
        old = next(k for k in delta if delta[k]==-1)
        new = next(k for k in delta if delta[k]==1)
        q = old-p; assert q in counts and new>old
        key = tuple(sorted((p,q)))
        assert key not in exceptional or exceptional[key]==new
        exceptional[key]=new
    if D is not None:
        residual = base[D].copy()
        for (p,q), b in exceptional.items():
            if D in (p,q):
                residual[p+q]-=1; residual[b]+=1
        delta = diff(rows[D],residual)
        if delta:
            assert delta.get(2*D)==-2 and sorted(delta.values())==[-2,2]
            b = next(k for k in delta if delta[k]==2)
            assert b>2*D
            exceptional[D,D]=b
    groups = defaultdict(list)
    for p in labels:
        for q in labels:
            if q<p: continue
            multiplicity = counts[p]*counts[q] if p!=q else counts[p]*(counts[p]-1)//2
            if not multiplicity: continue
            if (p,q) in exceptional:
                groups[exceptional[p,q]].append((p,q)); multiplicity-=1
            if multiplicity: groups[p+q].append((p,q))
    # Solve exact unsigned incidence system, checking full column rank.
    pair_deleted = {}; collision = 0; odd = 0
    for b, es in groups.items():
        assert len(set(es))==len(es)
        k=len(es); vertices=sorted({v for e in es for v in e})
        A=[[F((x==p)+(x==q)) for p,q in es]+[F(rhs[b][x])] for x in vertices]
        collision += any(sum(r[:-1])>1 for r in A)
        # A non-tree component in these graphs has exactly one odd cycle.
        nbr = defaultdict(set)
        for p,q in es: nbr[p].add(q); nbr[q].add(p)
        unseen=set(vertices)
        while unseen:
            todo=[next(iter(unseen))]; comp=set()
            while todo:
                v=todo.pop()
                if v in comp: continue
                comp.add(v); todo.extend(nbr[v]-comp)
            unseen-=comp
            ne=sum(p in comp for p,q in es)
            odd += ne==len(comp)
        for j in range(k):
            pivot=next(i for i in range(j,len(A)) if A[i][j])
            A[j],A[pivot]=A[pivot],A[j]
            fac=A[j][j]; A[j]=[z/fac for z in A[j]]
            for i in range(len(A)):
                if i==j: continue
                fac=A[i][j]
                if fac: A[i]=[a-fac*c for a,c in zip(A[i],A[j])]
        assert all(not any(r) for r in A[k:])
        for j,(p,q) in enumerate(es):
            if counts[p]==counts[q]==1:
                pair_deleted[p,q]=A[j][-1]
    U=[p for p in labels if counts[p]==1]
    metric={(p,q):P-pminus[p]-pminus[q]+pair_deleted[p,q] for p,q in combinations(U,2)}
    if D is None: return metric, collision, odd
    def ud(p,q): return metric[tuple(sorted((p,q)))]
    M={p:P-pminus[p]-sum(ud(p,q) for q in U if q!=p) for p in U}
    N={p:Q-qminus[p]-sum(ud(p,q)**2 for q in U if q!=p) for p in U}
    length=P-sum(metric.values())-sum(M.values()); h={}; v={}
    for p in U:
        disc=2*N[p]-M[p]**2
        assert disc>=0 and disc.denominator==1
        root=isqrt(disc.numerator); assert root*root==disc
        h[p]=(M[p]-length)/2; v[p]=F(root,2)
    a=next((p for p in U if v[p]),None)
    for p in U:
        opposite=bool(a is not None and p!=a and v[p] and ud(a,p)==h[a]+h[p]+v[a]+v[p])
        s=length/2+(-v[p] if opposite else v[p])
        metric[p,('dup',0)]=h[p]+s; metric[p,('dup',1)]=h[p]+length-s
    metric[('dup',0),('dup',1)]=length
    return metric,collision,odd


def make_tree(n,rng,duplicate):
    nxt=n+1; es=[(i,n) for i in range(3)]
    for i in range(3,n):
        if rng.randrange(3):
            j=rng.randrange(len(es)); a,b=es.pop(j)
            es.extend([(a,nxt),(b,nxt),(i,nxt)]); nxt+=1
        else:
            es.append((i,rng.randrange(n,nxt)))
    w=rng.sample(range(1,2*n+1),n)
    if duplicate:
        x,y=rng.sample(range(n),2); w[y]=w[x]
    return [(a,b,w[a] if a<n else w[b] if b<n else rng.randrange(1,2*n+1)) for a,b in es]


def verify(es,n):
    c,rows,rhs,P,Q,pm,qm,pend,dist=observations(es,n)
    got,coll,odd=reconstruct(c,rows,rhs,P,Q,pm,qm)
    dup=[x for x in range(n) if c[pend[x]]==2]
    def expected(swap):
        def label(x):
            return ('dup',dup.index(x)^swap) if x in dup else pend[x]
        d={}
        for (x,y),z in dist.items():
            a,b=label(x),label(y)
            if isinstance(a,tuple) and isinstance(b,int): a,b=b,a
            elif type(a)==type(b) and a>b: a,b=b,a
            d[a,b]=z
        return d
    assert got==expected(0) or (dup and got==expected(1)),(got,expected(0))
    return coll,odd


if __name__=='__main__':
    rng=Random(20261203); tests=coll=odd=0
    # Forced triangle in a collapsed omission graph: b=7, duplicate p=1.
    es=[(0,5,1),(1,6,1),(2,5,3),(3,6,4),(4,7,5),(5,7,3),(6,7,2)]
    x,y=verify(es,5); assert y>=1; tests+=1; coll+=x; odd+=y
    for n in range(4,11):
        for duplicate in (False,True):
            for _ in range(100):
                x,y=verify(make_tree(n,rng,duplicate),n); tests+=1; coll+=x; odd+=y
    print(f'{tests} trees PASS; {coll} collision-bearing omission classes; {odd} unicyclic components (loops included)')
