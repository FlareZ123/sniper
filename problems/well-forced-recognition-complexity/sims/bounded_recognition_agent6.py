#!/usr/bin/env python3
"""Exact replay of the bounded-degree well-forced recognition reduction.
Pure Python; no external solvers. A small exhaustive CSP independently checks
that every nonempty stopping set contains a listed candidate. Ordinary forcing
and every single deletion are checked on explicit seeds.
"""
from itertools import product, combinations
from random import Random
from collections import Counter, deque


def make(v, clauses):
    assert v >= 1 and clauses
    assert all(1 <= len(c) <= 3 and len(set(c)) == len(c) and
               all(1 <= abs(a) <= v and -a not in c for a in c)
               for c in clauses)
    m = len(clauses)
    rows = []
    N = 0
    def col():
        nonlocal N
        k = N
        N += 1
        return k
    def row(*cs):
        assert len(set(cs)) == len(cs)
        k = len(rows)
        rows.append(set(cs))
        return k
    # Clause terminals first, then variable terminals, on the mark path.
    X = [col() for _ in range(m + v)]
    Xeq = [row(a,b) for a,b in zip(X,X[1:])]
    roots = {l:col() for i in range(1,v+1) for l in (i,-i)}
    rails = {l:{c} for l,c in roots.items()}
    tail = dict(roots)
    vr = [row(X[m+i-1],roots[i],roots[-i]) for i in range(1,v+1)]
    Q, blocks = [], []
    for j,c in enumerate(clauses):
        cs = [X[j]]
        local = []
        for l in c:
            h,a,b = col(),col(),col()
            rails[l].update((h,a,b))
            row(tail[l],h)
            row(h,a)
            local.append(row(a,b))
            tail[l] = h
            cs.extend((a,b))
        q = row(*cs)
        Q.append(q)
        blocks.append(set(local)|{q})
    cols = [{j for j,r in enumerate(rows) if i in r} for i in range(N)]
    assert all(1 <= len(c) <= 3 for c in cols)
    assert all(2 <= len(r) <= 7 for r in rows)
    primal = [rails[i]|rails[-i] for i in range(1,v+1)]
    satisfying, nonsatisfying = [], []
    for bits in product((False,True),repeat=v):
        a = tuple(i+1 if b else -(i+1) for i,b in enumerate(bits))
        if all(any(l in a for l in c) for c in clauses):
            satisfying.append(a)
            primal.append(set(X).union(*(rails[l] for l in a)))
        else:
            nonsatisfying.append(a)
    transpose = [blocks[i]|blocks[j]|set(Xeq[i:j])
                 for i,j in combinations(range(m),2)]
    return rows,cols,roots,X,Q,primal,transpose,satisfying,nonsatisfying


def mask(S):
    return sum(1<<j for j in S)


def check_clutter(n, constraints, expected):
    """Independent exact search for a stop avoiding all expected minimal stops.
    Constraint type 0: number of selected variables is not one.
    Constraint type 1: at least one variable is zero (avoid a candidate stop).
    Nonempty is enforced at termination. Bitmask propagation is exhaustive.
    """
    C = [mask(s) for s in constraints]
    E = [mask(s) for s in expected]
    assert all(e and all((e&c).bit_count()!=1 for c in C) for e in E)
    assert all(e&f!=e for i,e in enumerate(E) for j,f in enumerate(E) if i!=j)
    allv = (1<<n)-1
    nodes = 0
    freq = [sum(bool(c>>i&1) for c in C+E) for i in range(n)]
    def dfs(one,zero):
        nonlocal nodes
        nodes += 1
        while True:
            old = (one,zero)
            for c in C:
                k = (one&c).bit_count()
                if k >= 2: continue
                u = c&~(one|zero)
                if not u:
                    if k == 1: return False
                elif u&(u-1)==0:
                    if k == 1: one |= u
                    else: zero |= u
            for e in E:
                if e&zero: continue
                u = e&~(one|zero)
                if not u: return False
                if u&(u-1)==0: zero |= u
            if one&zero: return False
            if one|zero==allv:
                return bool(one) and all((one&c).bit_count()!=1 for c in C) and all(e&one!=e for e in E)
            if old==(one,zero): break
        u = allv&~(one|zero)
        j = max((i for i in range(n) if u>>i&1),key=lambda i:freq[i])
        return dfs(one|(1<<j),zero) or dfs(one,zero|(1<<j))
    assert not dfs(0,0), ('unlisted minimal stop',n,constraints,expected)
    return nodes


def graph(rows, n):
    adj = [set() for _ in range(n+2*len(rows))]
    for i,r in enumerate(rows):
        for a in (n+2*i,n+2*i+1):
            adj[a].update(r)
            for c in r: adj[c].add(a)
    return adj


def forces(adj, seed):
    n = len(adj)
    blue = set(seed)
    w = [len(r-blue) for r in adj]
    q = deque(i for i in blue if w[i]==1)
    while q:
        i = q.popleft()
        if i not in blue or w[i]!=1: continue
        j, = adj[i]-blue
        blue.add(j)
        for k in adj[j]:
            w[k] -= 1
            if k in blue and w[k]==1: q.append(k)
        if w[j]==1: q.append(j)
    return len(blue)==n


def check_seed(adj, seed):
    assert forces(adj, seed)
    for a in seed: assert not forces(adj, seed-{a})
    return len(seed)+1


def subdivide(rows,n,L):
    out = [set() for _ in rows]
    for i,r in enumerate(rows):
        for c in r:
            p = c
            for _ in range(L):
                out.append({p,n})
                p = n
                n += 1
            out[i].add(p)
    return out,n


def check(v, clauses, subdiv=False):
    rows,cols,roots,X,Q,P,T,sat,unsat = make(v,clauses)
    assert unsat # preprocessing guarantees a falsifying assignment
    nodes = check_clutter(len(cols),rows,P)+check_clutter(len(rows),cols,T)
    counts = []
    for expand in ([False,True] if subdiv else [False]):
        rr,nn = subdivide(rows,len(cols),1) if expand else (rows,len(cols))
        adj = graph(rr,nn)
        assert max(map(len,adj))<=7 and min(map(len,adj))>=2
        reached={0}; stack=[0]
        while stack:
            a=stack.pop()
            for b in adj[a]-reached: reached.add(b); stack.append(b)
        assert len(reached)==len(adj)
        if expand:
            remain=set(range(len(adj))); degree=list(map(len,adj)); q=deque(i for i,d in enumerate(degree) if d<=2)
            while q:
                a=q.popleft()
                if a not in remain: continue
                remain.remove(a)
                for b in adj[a]&remain:
                    degree[b]-=1
                    if degree[b]==2:q.append(b)
            assert not remain
        base = {nn+2*i for i in range(len(rr))}|{nn+2*j+1 for j in Q[:-1]}
        S = base|{roots[-l] for l in unsat[0]}
        assert len(S)==len(rr)+len(Q)-1+v
        counts.append(check_seed(adj,S))
        if sat:
            S = base|{roots[-l] for l in sat[0]}|{X[0]}
            assert len(S)==len(rr)+len(Q)+v
            counts.append(check_seed(adj,S))
    return nodes,sum(counts),bool(sat)


def main():
    cases=[]
    # All simple formulas on one or two old variables with <=3 distinct clauses,
    # and a fresh forced dummy variable. Also contradictory unit clauses.
    for old in (1,2):
        universe=[tuple(s*i for s,i in zip(signs,inds))
                  for k in range(1,old+1) for inds in combinations(range(1,old+1),k)
                  for signs in product((-1,1),repeat=k)]
        for k in range(0,4):
            for C in combinations(universe,k):cases.append((old+1,list(C)+[(old+1,)]))
    rng=Random(20261202)
    for i in range(60):
        v=rng.randint(2,5)
        C=[]
        for _ in range(rng.randint(1,7)):
            c=tuple(j*rng.choice((-1,1)) for j in rng.sample(range(1,v+1),rng.randint(1,min(3,v))))
            C.append(c)
        cases.append((v+1,C+[(v+1,)]))
    total=Counter()
    for i,(v,C) in enumerate(cases):
        nodes,tests,sat=check(v,C,subdiv=(i%11==0))
        total['formulas']+=1; total['satisfiable']+=sat
        total['csp_nodes']+=nodes; total['ordinary_closures']+=tests
        total['subdivided_formulas']+=i%11==0
    print(dict(total),'PASS')


def pad_all_literals(v, clauses):
    z,w = v+1,v+2
    present = {l for c in clauses for l in c}
    C = list(clauses)+[(z,),(w,),(-z,w),(-w,z)]
    C += [(l,z) for i in range(1,v+1) for l in (i,-i) if l not in present]
    return v+2,C


def connected_after_deletion(adj, deleted=None):
    start = next((i for i in range(len(adj)) if i!=deleted),None)
    if start is None:return True
    seen={start}; stack=[start]
    while stack:
        a=stack.pop()
        for b in adj[a]-seen:
            if b!=deleted:seen.add(b);stack.append(b)
    return len(seen)==len(adj)-(deleted is not None)


def incidence(rows,n):
    adj=[set() for _ in range(n+len(rows))]
    for i,r in enumerate(rows):
        adj[n+i].update(r)
        for c in r:adj[c].add(n+i)
    return adj


def weighted_graph(rows,n,kappa):
    if kappa==2:
        weights=[1]*n+[2]*len(rows)
    else:
        b=(kappa+1)//2
        weights=[b]*(n+len(rows))
        if kappa%2:
            c=next(iter(next(r for r in rows if len(r)==2)))
            weights[c]-=1
    classes=[]; p=0
    for a in weights:
        classes.append(set(range(p,p+a)));p+=a
    adj=[set() for _ in range(p)]
    for i,r in enumerate(rows):
        R=classes[n+i]
        for c in r:
            C=classes[c]
            for u in C:adj[u].update(R)
            for u in R:adj[u].update(C)
    return adj,classes


def check_connected(v,clauses,subdiv=False):
    v,clauses=pad_all_literals(v,clauses)
    rows,cols,roots,X,Q,P,T,sat,unsat=make(v,clauses)
    assert unsat
    nodes=check_clutter(len(cols),rows,P)+check_clutter(len(rows),cols,T)
    deletion_tests=0; seed_tests=0; expansions=0
    for expand in ([False,True] if subdiv else [False]):
        rr,nn=subdivide(rows,len(cols),1) if expand else (rows,len(cols))
        H=incidence(rr,nn)
        assert min(map(len,H))==2
        for a in range(len(H)):
            assert connected_after_deletion(H,a)
            deletion_tests+=1
        for k in (2,3,4,5):
            G,cls=weighted_graph(rr,nn,k)
            assert min(map(len,G))==k
            assert max(map(len,G))<=7*((k+1)//2)
            base=set().union(*(c-{min(c)} for c in cls))
            A={roots[-l] for l in unsat[0]}|{nn+j for j in Q[:-1]}
            S=base|set().union(*(cls[j] for j in A))
            assert len(S)==len(base)+v+len(Q)-1
            seed_tests+=check_seed(G,S)
            if sat:
                A={roots[-l] for l in sat[0]}|{nn+j for j in Q[:-1]}|{X[0]}
                S=base|set().union(*(cls[j] for j in A))
                assert len(S)==len(base)+v+len(Q)
                seed_tests+=check_seed(G,S)
            expansions+=1
    return nodes,deletion_tests,seed_tests,expansions


def main_connected():
    rng=Random(2026120207)
    cases=[(1,[]),(1,[(1,),(-1,)]),(2,[(1,2),(-1,),(-2,)])]
    for i in range(37):
        v=rng.randint(1,4)
        C=[]
        for _ in range(rng.randint(0,6)):
            c=tuple(j*rng.choice((-1,1)) for j in rng.sample(range(1,v+1),rng.randint(1,min(3,v))))
            C.append(c)
        cases.append((v,C))
    total=Counter()
    for i,(v,C) in enumerate(cases):
        a,b,c,d=check_connected(v,C,subdiv=(i%7==0))
        total['formulas']+=1;total['csp_nodes']+=a
        total['base_vertex_deletions']+=b;total['ordinary_closures']+=c;total['weighted_expansions']+=d
    print(dict(total),'PASS (all-literal padded, prescribed connectivity)')


def triangle_pad(n, edges):
    E={tuple(sorted(e)) for e in edges}
    assert all(0<=a<b<n for a,b in E)
    assert n>=1
    for a in range(n):
        u,v=n+2*a,n+2*a+1
        E.update(((a,u),(a,v),(u,v)))
    return 3*n, sorted(E)


def make_color(n, edges):
    # All vertices belong to triangles, all rails therefore occur.
    E=set(edges)
    assert all(any(tuple(sorted((u,w))) in E for u,w in combinations(
                   [b if a==i else a for a,b in edges if i in (a,b)],2))
               for i in range(n))
    clauses=[(a,b,c) for a,b in edges for c in range(3)]
    m=len(clauses)
    rows=[];N=0
    def col():
        nonlocal N
        k=N;N+=1;return k
    def row(*cs):
        assert len(set(cs))==len(cs)
        k=len(rows);rows.append(set(cs));return k
    X=[col() for _ in range(m+2*n)]
    Xeq=[row(a,b) for a,b in zip(X,X[1:])]
    roots={(i,c):col() for i in range(n) for c in range(3)}
    rails={l:{c} for l,c in roots.items()};tail=dict(roots)
    for i in range(n):
        row(X[m+2*i],roots[i,0],roots[i,2])
        row(X[m+2*i+1],roots[i,1],roots[i,2])
    Q=[];blocks=[]
    for j,(u,v,c) in enumerate(clauses):
        cs=[X[j]];local=[]
        for l in ((u,c),(v,c)):
            h,a,b=col(),col(),col();rails[l].update((h,a,b))
            row(tail[l],h);row(h,a);local.append(row(a,b));tail[l]=h
            cs.extend((a,b))
        q=row(*cs);Q.append(q);blocks.append(set(local)|{q})
    cols=[{j for j,r in enumerate(rows) if i in r} for i in range(N)]
    assert all(2<=len(c)<=3 for c in cols)
    assert all(2<=len(r)<=5 for r in rows)
    P=[set().union(*(rails[i,c] for c in range(3))) for i in range(n)]
    # Exact proper coloring enumeration with early edge checks.
    neighbors=[set() for _ in range(n)]
    for a,b in edges:neighbors[a].add(b);neighbors[b].add(a)
    order=sorted(range(n),key=lambda i:-len(neighbors[i]));color=[-1]*n;good=[]
    def dfs(k):
        if k==n:
            good.append(tuple(color));return
        i=order[k]
        for c in range(3):
            if any(color[j]==c for j in neighbors[i]):continue
            color[i]=c;dfs(k+1);color[i]=-1
    dfs(0)
    for a in good:
        P.append(set(X).union(*(rails[i,c] for i in range(n) for c in range(3) if c!=a[i])))
    T=[blocks[i]|blocks[j]|set(Xeq[i:j]) for i,j in combinations(range(m),2)]
    return rows,cols,roots,X,Q,P,T,good


def check_color(n,E,full_clutter=True,subdiv=False):
    n,E=triangle_pad(n,E)
    rows,cols,roots,X,Q,P,T,good=make_color(n,E)
    nodes=0
    if full_clutter:
        nodes=check_clutter(len(cols),rows,P)+check_clutter(len(rows),cols,T)
    else:
        # For larger coloring sets, replay validity and explicit seed witnesses;
        # completeness is the analytic proof, not this reduced diagnostic.
        for F in P:assert all(len(F&r)!=1 for r in rows)
        for F in T:assert all(len(F&c)!=1 for c in cols)
    deletion_tests=0;seed_tests=0;expansions=0
    for expand in ([False,True] if subdiv else [False]):
        rr,nn=subdivide(rows,len(cols),1) if expand else (rows,len(cols))
        H=incidence(rr,nn);assert min(map(len,H))==2
        for a in range(len(H)):
            assert connected_after_deletion(H,a);deletion_tests+=1
        for k in (2,3,4,5):
            G,cls=weighted_graph(rr,nn,k)
            assert min(map(len,G))==k
            # k=2: row twins and singleton columns; k>=3: largest base degree 5.
            assert max(map(len,G))<=(6 if k==2 else 5*((k+1)//2))
            base=set().union(*(c-{min(c)} for c in cls))
            A={roots[i,0] for i in range(n)}|{nn+j for j in Q[:-1]}
            S=base|set().union(*(cls[j] for j in A))
            assert len(S)==len(base)+n+len(Q)-1;seed_tests+=check_seed(G,S)
            if good:
                A={roots[i,c] for i,c in enumerate(good[0])}|{nn+j for j in Q[:-1]}|{X[0]}
                S=base|set().union(*(cls[j] for j in A))
                assert len(S)==len(base)+n+len(Q);seed_tests+=check_seed(G,S)
            expansions+=1
    return nodes,deletion_tests,seed_tests,expansions,len(good)


def main_color():
    # Selected small graphs and fixed-seed larger cases.
    # Keep exhaustive CSP diagnostics bounded; K4 and K5 are unsatisfiable.
    cases=[(1,[]),(2,[]),(2,[(0,1)]),(3,[(0,1),(1,2),(0,2)]),
           (3,[(0,1),(1,2)]),(4,list(combinations(range(4),2))),
           (5,list(combinations(range(5),2)))]
    rng=Random(2026120208)
    for i in range(3):
        n=rng.randint(2,5)
        E=[e for e in combinations(range(n),2) if rng.random()<0.5]
        cases.append((n,E))
    total=Counter()
    for j,(n,E) in enumerate(cases):
        full=(n<=2 or j==5)
        a,b,c,d,e=check_color(n,E,full_clutter=full,subdiv=(j==0))
        total['graphs']+=1;total['full_clutter_cases']+=full
        total['csp_nodes']+=a;total['base_vertex_deletions']+=b
        total['ordinary_closures']+=c;total['weighted_expansions']+=d
        total['proper_colorings']+=e;total['colorable']+=bool(e)
    print(dict(total),'PASS (triangle-padded degree-six reduction)')

if __name__=='__main__':
    main()
    main_connected()
    main_color()
