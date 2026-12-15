"""Exact witnesses and diagnostics for marked-only transformations and virtual gates."""
from collections import Counter,deque
from itertools import combinations,product
from random import Random
from rounding_cut_agent143 import ear,distances


def graph(n,edges):
    g=[set() for _ in range(n)]
    for u,v in edges:
        if u!=v: g[u].add(v);g[v].add(u)
    return g


def all_dist(g): return [distances(g,s) for s in range(len(g))]


def signatures(d,M,r): return [tuple(d[s][v]-d[r][v] for s in sorted(M)) for v in range(len(d))]


def resolves(d,M,r): return len(set(signatures(d,M,r)))==len(d)


def connected2(g):
    return len(g)>=3 and all(len(distances(g,(v+1)%len(g),v))==len(g)-1 for v in range(len(g)))


def edges_of(g): return [(u,v) for u,ns in enumerate(g) for v in ns if u<v]


def bfs_parent(g,h,r,rng): return {v:rng.choice(sorted(u for u in g[v] if h[u]+1==h[v])) for v in range(len(g)) if v!=r}


def cotree(g,p): return set(edges_of(g))-{tuple(sorted((v,u))) for v,u in p.items()}


def marking(n,cot,r,b,rng):
    H=graph(n,cot);M={r,b};todo={u for u in range(n) if H[u]}
    while todo:
        C=set(distances(H,min(todo)));todo-=C
        if not (C&M) and sum(len(H[v]) for v in C)==2*(len(C)-1):
            M|=C-{rng.choice(sorted(C))}
        else: M|=C
    return M


def parent_switch(g,d,M,r,b,par):
    """A57 criterion, checking (A'), (B), coverage and shared-hole hypothesis."""
    h=d[r];n=len(g);F=[d[b][v]-h[v] for v in range(n)];H=graph(n,cotree(g,par))
    if any(len(H[v]-M)>1 for v in range(n)): return False
    if any(H[v]-M for v in range(n) if v not in M): return False
    shield={v for v in range(n) if any(h[u]==h[v] for u in g[v])}
    bad=set(range(n))-M-shield
    E={v for v in range(n) if sum(u in bad and h[u]+1==h[v] for u in g[v])>1}
    if any(v not in M-{r,b} or len(g[v])!=2 or any(h[u]+1!=h[v] for u in g[v]) for v in E): return False
    support=(M-E)|shield
    return not any(F[v]>=F[u] and not any(d[v][s]+h[v]==h[s] for s in support) for v in range(n) if v not in M for u in H[v] if h[u]+1==h[v])


def quotient(g,M,clusters,extra=()):
    """Clusters contain marks only; no overlap. Extra edges join marks only."""
    n=len(g);rep=list(range(n));used=set()
    for C in clusters:
        assert C and C<=M and not (used&C);used|=C
        for v in C: rep[v]=min(C)
    names=sorted(set(rep));idx={v:i for i,v in enumerate(names)};f=[idx[v] for v in rep]
    assert all(u in M and v in M for u,v in extra)
    return graph(len(names),[(f[u],f[v]) for u,v in edges_of(g)+list(extra)]),{f[v] for v in M},f


def check_transfer(g,d,M,r,Q,D,M2,f):
    """The min-plus distance identity for every vertex and target mark."""
    assert all(D[f[x]][s]==min(d[t][x]+D[f[t]][s] for t in M) for x in range(len(g)) for s in M2)
    sig=signatures(d,M,r);sig2=signatures(D,M2,f[r]);seen={}
    for x,s in enumerate(sig):
        if s in seen:
            y=seen[s];assert f[x]!=f[y] and sig2[f[x]]==sig2[f[y]]
        seen[s]=x
    assert not resolves(D,M2,f[r]) or resolves(d,M,r)


def try_parents(g,d,M,r,b,rng,trials=8):
    for _ in range(trials):
        par=bfs_parent(g,d[r],r,rng)
        if parent_switch(g,d,M,r,b,par): return par
    return None


def terminal_twoport_possible(g,h,M,r,b):
    # For every connected component of marks minus gates, inspect terminal closure.
    # A terminal region is upward-closed under all strict rises and horizontal edges.
    n=len(g);allowed=M-{r,b}
    for s in allowed:
        S={s};todo=[s]
        while todo:
            v=todo.pop()
            for u in g[v]:
                if h[u]>=h[v] and u not in S: S.add(u);todo.append(u)
        if not S<=allowed or len(S)<2:continue
        ports=set().union(*(g[v] for v in S))-S
        if len(ports)==2:return True
    return False


def geometry(g,d,M,r,b,par):
    """Returns eligible sources and unsupported contacts; None if A' fails."""
    n=len(g);h=d[r];H=graph(n,cotree(g,par))
    if any(len(H[v]-M)>1 for v in range(n)): return None
    if any(H[v]-M for v in range(n) if v not in M):return None
    shield={v for v in range(n) if any(h[u]==h[v] for u in g[v])}
    bad=set(range(n))-M-shield
    E={v for v in range(n) if sum(u in bad and h[u]+1==h[v] for u in g[v])>1}
    if any(v not in M-{r,b} or len(g[v])!=2 or any(h[u]+1!=h[v] for u in g[v]) for v in E):return None
    S=sorted(M-E);support=set(S)|shield
    contacts=[(a,c) for a in range(n) if a not in M and not any(d[a][s]+h[a]==h[s] for s in support) for c in H[a] if h[c]+1==h[a]]
    return S,contacts,E


def potential(d,r,S,w):return [min(w[s]+d[s][v] for s in S)-d[r][v] for v in range(len(d))]


def strict(d,r,S,w,contacts):
    F=potential(d,r,S,w)
    return all(F[a]<F[c] for a,c in contacts)


def synthesize_height(d,h,S,contacts):
    """Least nonnegative integer solution of tropical inequalities, or None.
    Any solution admits a representative bounded by diam+1. Monotone updates
    therefore terminate in polynomially many strict increases.
    """
    assert S
    D=max(max(row.values()) for row in d);B=D+1;w=dict.fromkeys(S,0);constraints=[]
    for a,c in contacts:
        good=[s for s in S if d[s][a]<d[s][c]+1]
        flat=[t for t in S if d[t][a]==d[t][c]+1]
        assert len(good)+len(flat)==len(S)
        if not good:return None
        for t in flat:constraints.append((t,[(s,d[s][a]-d[t][a]+1) for s in good]))
    while True:
        changed=False
        for t,terms in constraints:
            val=min(w[s]+z for s,z in terms)
            if val>w[t]:
                w[t]=val;changed=True
                if val>B:return None
        if not changed:break
    F=[min(w[t]+d[t][v] for t in S)-h[v] for v in range(len(d))]
    assert all(F[a]<F[c] for a,c in contacts)
    return w

def synthesize(d,r,S,contacts):return synthesize_height(d,d[r],S,contacts)


def exhaustive_weights(d,r,S,contacts):
    B=max(max(row.values()) for row in d)+1
    return next((dict(zip(S,w)) for w in product(range(B+1),repeat=len(S)) if min(w)==0 and strict(d,r,S,dict(zip(S,w)),contacts)),None)


def regional(g,d,M,r,b,par,info):
    """Independent virtual-gate weights on every geometrically eligible cone.
    No normalized-code comparisons are used by this sufficient test.
    """
    S,C,E=info;h=d[r];n=len(g);H=graph(n,cotree(g,par));shield={v for v in range(n) if any(h[u]==h[v] for u in g[v])}
    R=[{v for v in range(n) if d[x][v]+h[x]==h[v]} for x in range(n)]
    cache={}
    def region(A):
        contacts=tuple(sorted((a,c) for a in A for c in H[a]-A if h[c]+1==h[a]))
        if contacts not in cache:cache[contacts]=synthesize(d,r,S,contacts)
        return cache[contacts] is not None
    for x in range(n):
        X=R[x]
        if X&M or X&shield:continue
        if any(h[c]+1!=h[a] for a in X for c in H[a]):continue
        # Any unequal collision requires a downward contact.
        if not region(X):return False
    for x in range(n):
        X=R[x]
        for y in range(x):
            if h[x]!=h[y]:continue
            Y=R[y];U=X|Y
            if X&Y-E or U&shield or (X^Y)&M:continue
            # A57 geometry: only exclusive vertices have exits and all exits descend.
            if any(h[c]+1!=h[a] or a in X&Y for a in U for c in g[a]-U):continue
            if any((a,c) not in [(x,par.get(x)),(y,par.get(y))] for a in U for c in g[a]-U if c not in H[a]):continue
            if not region(U):return False
    return True
def virtual_geometry(g,d,M,roots):
    """All parent choices in a prescribed weighted virtual-root geometry.
    roots maps at least two old marks to nonnegative additive weights.
    A parent value -1 denotes the private marked attachment path.
    """
    n=len(g);S=set(roots);assert S<=M and len(S)>=2
    h=[min(w+d[s][v] for s,w in roots.items()) for v in range(n)]
    shield={v for v in range(n) if any(h[u]==h[v] for u in g[v])}
    bad=set(range(n))-M-shield
    E={v for v in range(n) if sum(u in bad and h[u]+1==h[v] for u in g[v])>1}
    if any(v not in M-S or len(g[v])!=2 or any(h[u]+1!=h[v] for u in g[v]) for v in E):return None
    # No cotree edge between unmarked vertices, so every such edge is vertical
    # and a higher unmarked endpoint has at most one lower unmarked neighbor.
    if any(u not in M for v in shield-M for u in g[v] if h[u]==h[v]):return None
    opts=[]
    for v in range(n):
        low=[u for u in g[v] if h[u]+1==h[v]]
        force=[u for u in low if u not in M and v not in M]
        if len(force)>1:return None
        if force:opts.append(force);continue
        # Any source with its prescribed height has a marked attachment parent.
        if v in S and h[v]==roots[v]:low.append(-1)
        if not low:return None
        opts.append(low)
    # A vertex supports an unmarked vertex when tight from it in the new height.
    support=(M-E)|shield
    supported={v for v in range(n) if any(d[v][s]+h[v]==h[s] for s in support)}
    for p in product(*opts):
        H=graph(n,[(a,c) for a,c in edges_of(g) if p[a]!=c and p[c]!=a])
        if any(len(H[v]-M)>1 for v in range(n)):continue
        if any(H[v]-M for v in range(n) if v not in M):continue
        contacts=[(a,c) for a in range(n) if a not in M and a not in supported for c in H[a] if h[c]+1==h[a]]
        # Apply auxiliary parent-switching; original root attachments have
        # only marked ends, so the geometry hypotheses are unchanged.
        w=synthesize_height(d,h,sorted(M-E),contacts)
        if w is not None:return h,p,E,contacts,w
    return None


def explicit_augmentation(g,M,roots):
    """New root and internally marked paths of length L+w to old marks."""
    d=all_dist(g);L=max(max(row.values()) for row in d)+1;n=len(g);r=n;new=n+1;ed=edges_of(g)
    attach={}
    for s,w in sorted(roots.items()):
        path=[r]+list(range(new,new+L+w-1))+[s];new+=L+w-1
        ed.extend(zip(path,path[1:]));attach[s]=path[-2]
    Q=graph(new,ed);M2=M|set(range(n,new));D=all_dist(Q)
    assert connected2(Q)
    assert all(D[x][y]==d[x][y] for x in range(n) for y in range(n))
    assert all(D[r][v]==L+min(w+d[s][v] for s,w in roots.items()) for v in range(n))
    # Every old collision persists to ALL new marks by first-hit formula.
    assert all(D[x][s]==min(d[x][t]+D[t][s] for t in M) for x in range(n) for s in M2)
    return Q,D,M2,r,attach


def real_root_any(g,d,M):
    for r in sorted(M):
        h=d[r];opts=[[u for u in g[v] if h[u]+1==h[v]] for v in range(len(g)) if v!=r]
        for p in product(*opts):
            par=dict(zip([v for v in range(len(g)) if v!=r],p))
            # b may be any actual mark outside the exception set.
            for b in sorted(M-{r}):
                info=geometry(g,d,M,r,b,par)
                if info is not None and synthesize(d,r,info[0],info[1]) is not None:return True
    return False


def try_roots(g,d,M,rng,trials=300):
    D=max(max(row.values()) for row in d)
    for j in range(trials):
        if j<min(trials//3,100):
            S=rng.sample(sorted(M),2)
        else:S=rng.sample(sorted(M),rng.randrange(2,len(M)+1))
        roots={s:rng.randrange(D+1) for s in S};m=min(roots.values());roots={s:w-m for s,w in roots.items()}
        result=virtual_geometry(g,d,M,roots)
        if result is not None:return roots,result
    return None




def witnesses():
    g=graph(7,[(0,1),(0,5),(1,2),(1,6),(2,3),(2,5),(3,4),(4,5),(4,6)])
    d=all_dist(g);M={0,1,2,4,5};r,b=0,1;p={1:0,2:1,3:4,4:5,5:0,6:1}
    assert M=={0,1,2,4,5} and cotree(g,p)=={(2,3),(2,5),(4,6)}
    assert not parent_switch(g,d,M,r,b,p) and not terminal_twoport_possible(g,d[r],M,r,b)
    Q,M2,f=quotient(g,M,[{4,5}]);D=all_dist(Q);p2={1:0,2:1,3:4,4:0,5:1}
    assert connected2(Q) and parent_switch(Q,D,M2,f[r],f[b],p2)
    check_transfer(g,d,M,r,Q,D,M2,f)
    # Genuine multiple-source virtual gate; no single mark works.
    g=graph(7,[(0,1),(0,2),(0,3),(1,2),(2,5),(3,4),(3,6),(4,5),(5,6)])
    d=all_dist(g);M={0,2,3,5,6};r,b=6,3;p={0:3,1:2,2:5,3:6,4:3,5:6}
    S,C,E=geometry(g,d,M,r,b,p);assert C==[(1,0),(4,5)] and not E
    assert not any(all(d[s][a]<d[s][c]+1 for a,c in C) for s in S)
    w=synthesize(d,r,S,C);assert w=={0:1,2:0,3:0,5:1,6:0} and resolves(d,M,r)
    # Global synthesis infeasible, regional synthesis succeeds.
    g=graph(8,[(0,1),(0,6),(1,2),(1,5),(1,7),(2,3),(3,4),(3,7),(4,5),(5,6)])
    d=all_dist(g);M={0,1,3,4,7};r,b=7,1;p={0:1,1:7,2:1,3:7,4:3,5:1,6:5}
    I=geometry(g,d,M,r,b,p);assert I[1]==[(2,3),(6,0)]
    assert synthesize(d,r,I[0],I[1]) is None and regional(g,d,M,r,b,p,I) and resolves(d,M,r)
    # Explicit limitation of regional test, not a counterexample to rounding.
    g=graph(6,[(0,1),(0,3),(1,2),(2,3),(2,5),(3,4),(4,5)])
    d=all_dist(g);M={1,2,4,5};r,b=5,2;p={0:3,1:2,2:5,3:2,4:5}
    I=geometry(g,d,M,r,b,p);assert not regional(g,d,M,r,b,p,I) and resolves(d,M,r)
    # Virtual root wins even after exhaustive rerooting at every original mark.
    g=graph(9,[(0,1),(0,3),(0,5),(1,2),(1,4),(2,8),(2,3),(4,5),(5,6),(6,7),(7,8)])
    d=all_dist(g);M={0,2,4,5,6};r,b=2,4;p={0:1,1:2,3:2,4:1,5:0,6:7,7:8,8:2}
    assert not real_root_any(g,d,M)
    roots={0:0,2:0};h,pv,E,C,w=virtual_geometry(g,d,M,roots)
    assert C==[(3,0)] and not E
    Q,D,M2,R,attach=explicit_augmentation(g,M,roots);rng=Random(1)
    pa={v:(attach[v] if pv[v]==-1 else pv[v]) for v in range(len(g))}
    for v in range(len(g),len(Q)):
        if v!=R:pa[v]=rng.choice([u for u in Q[v] if D[R][u]+1==D[R][v]])
    I=geometry(Q,D,M2,R,0,pa);assert I is not None and synthesize(D,R,I[0],I[1]) is not None
    assert resolves(D,M2,R) and resolves(d,M,r)


def diagnostics(trials=6000):
    rng=Random(1436375);cnt=Counter()
    for _ in range(trials):
        n=rng.randrange(5,25);g=graph(n,ear(rng,n));d=all_dist(g);r,b=rng.sample(range(n),2)
        p=bfs_parent(g,d[r],r,rng);M=marking(n,cotree(g,p),r,b,rng);ok=resolves(d,M,r);cnt['graphs']+=1
        # All marked-edge contractions, including nonterminal multiport regions.
        for a,z in edges_of(g):
            if not {a,z}<=M or {a,z}&{r,b}:continue
            Q,M2,f=quotient(g,M,[{a,z}]);D=all_dist(Q);cnt['quotients']+=1
            check_transfer(g,d,M,r,Q,D,M2,f)
            if connected2(Q) and not parent_switch(g,d,M,r,b,p):
                if try_parents(Q,D,M2,f[r],f[b],rng,3) is not None:
                    assert ok;cnt['new_quotient']+=1
        I=geometry(g,d,M,r,b,p)
        if I is not None:
            S,C,E=I;w=synthesize(d,r,S,C);cnt['geometry']+=1
            if n<=7 and len(S)<=4 and C:
                assert (w is None)==(exhaustive_weights(d,r,S,C) is None);cnt['exhaustive_weights']+=1
            if w is not None:
                assert ok;cnt['virtual_gate']+=1
                if any(d[b][a]==d[b][c]+1 for a,c in C):cnt['new_gate']+=1
                if not any(all(d[s][a]<d[s][c]+1 for a,c in C) for s in S):cnt['multi_gate']+=1
            elif regional(g,d,M,r,b,p,I):assert ok;cnt['regional']+=1
        if n<=12 and ok and not real_root_any(g,d,M):
            cnt['no_real_root']+=1
            sol=try_roots(g,d,M,rng,60)
            if sol is not None:
                cnt['virtual_root']+=1
                roots,(h,pv,E,C,w)=sol
                # Explicit augmentation and all-target first-mark check.
                Q,D,M2,R,attach=explicit_augmentation(g,M,roots)
                assert resolves(D,M2,R)
    assert all(cnt[x] for x in ('new_quotient','new_gate','multi_gate','regional','virtual_root','exhaustive_weights'))
    print(dict(sorted(cnt.items())))

if __name__=='__main__':
    witnesses();diagnostics()
