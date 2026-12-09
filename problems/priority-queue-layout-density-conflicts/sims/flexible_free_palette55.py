"""Flexible shared-stack exception cover: exact reachability and ordered cuts.

Each record is (anchor, palette, lower endpoint, upper endpoint).  The
interval endpoints may also be restricted to a common finite ordered gap
set containing both lower/upper endpoints.  Records may share anchors;
paths use strictly increasing anchors.  All verification here is exact.
"""
from itertools import product, combinations
from random import Random
import sys


def arcs(B, keep):
    return {i: [j for j in keep if B[i][0] < B[j][0] <= B[i][2]]
            for i in keep}


def reach_formula(B, X=()):
    """Unique least feasible endpoint vector, or None, outside X.

    Also assigns exceptional endpoints their independent minima.
    """
    keep = set(range(len(B))) - set(X)
    D = arcs(B, keep)
    R = {}
    for i in sorted(keep, key=lambda x:B[x][0], reverse=True):
        R[i] = max([B[i][2]] + [R[j] for j in D[i]])
    e = [x[2] for x in B]
    for i in keep:
        e[i] = max([B[i][2]] + [R[j] for j in D[i] if B[j][1] != B[i][1]])
        if e[i] > B[i][3]:
            return None
    assert feasible(B, e, X)
    return tuple(e)


def feasible(B, e, X=()):
    X = set(X)
    return (all(l <= e[i] <= u for i, (_, _, l, u) in enumerate(B)) and
            all(not (a < b <= e[i] < e[j]) for i,(a,c,l,u) in enumerate(B)
                for j,(b,d,v,w) in enumerate(B) if i not in X and j not in X and c != d))


def direct_closure(B, X=()):
    """Independent monotone saturation, no reachability identity."""
    X = set(X)
    e = [x[2] for x in B]
    while True:
        old = e[:]
        for i,(a,c,l,u) in enumerate(B):
            if i in X:
                continue
            for j,(b,d,v,w) in enumerate(B):
                if j not in X and c != d and a < b <= e[i] < e[j]:
                    e[i] = e[j]
            if e[i] > u:
                return None
        if old == e:
            return tuple(e)


def brute_endpoints(B, X=(), G=None):
    domains = [tuple(x for x in range(l,u+1) if G is None or x in G)
               for a,c,l,u in B]
    best = None
    count = 0
    for e in product(*domains):
        if feasible(B,e,X):
            count += 1
            best = e if best is None else tuple(min(x,y) for x,y in zip(best,e))
    return best,count


def cut_graph(B):
    """Ordinary vertex p_i and first-step vertex s_i, each split by a
    removable edge.  All other edges protected. Terminal labels are endpoint
    coordinates. Return (N, edges, deletable-edge->copy, terminals).
    """
    m = len(B)
    labels = sorted({q for a,c,l,u in B for q in (l,u)})
    ts = {q:4*m+i for i,q in enumerate(labels)}
    E = []
    removable = {}
    def add(a,b,owner=None):
        if owner is not None:
            removable[len(E)] = owner
        E.append((a,b))
    for i,(a,c,l,u) in enumerate(B):
        add(4*i,4*i+1,i)     # ordinary copy gate
        add(4*i+2,4*i+3,i)   # source copy gate
        add(ts[u],4*i+2)
        add(4*i+1,ts[l])
    D = arcs(B,set(range(m)))
    for i in D:
        for j in D[i]:
            add(4*i+1,4*j)
            if B[i][1] != B[j][1]:
                add(4*i+3,4*j)
    return 4*m+len(labels), E, removable, [ts[q] for q in labels]


def reachable(N,E,deleted,start,protected=None):
    A = [[] for _ in range(N)]
    for i,(a,b) in enumerate(E):
        if i not in deleted and (protected is None or i in protected):
            A[a].append(b)
    S = {start}
    q = [start]
    for a in q:
        for b in A[a]:
            if b not in S:
                S.add(b)
                q.append(b)
    return S


def cut_valid(G,Z):
    N,E,rem,T = G
    Z=set(Z)
    assert Z <= rem.keys()
    return all(not (reachable(N,E,Z,s) & set(T[i+1:])) for i,s in enumerate(T))


def cut_minflow(N,E,deleted,protected,source,sinks,p):
    """Integral augmenting-path min cut capped at p+1; no protected arc
    is removable within budget.  Parallel arcs represented by edge IDs.
    """
    sink=N
    A=[[] for _ in range(N+1)]
    to=[]; cap=[]
    def add(a,b,w):
        A[a].append(len(to)); to.append(b);cap.append(w)
        A[b].append(len(to)); to.append(a);cap.append(0)
    for i,(a,b) in enumerate(E):
        if i not in deleted:
            add(a,b,p+1 if i in protected else 1)
    for v in sinks:
        add(v,sink,p+1)
    flow=0
    while flow<=p:
        pred=[-1]*(N+1)
        pred[source]=-2
        q=[source]
        for a in q:
            if pred[sink]!=-1:
                break
            for z in A[a]:
                b=to[z]
                if cap[z] and pred[b]==-1:
                    pred[b]=z
                    q.append(b)
        if pred[sink]==-1:
            return flow
        b=sink; d=p+1-flow
        while b!=source:
            z=pred[b];d=min(d,cap[z]);b=to[z^1]
        b=sink
        while b!=source:
            z=pred[b];cap[z]-=d;cap[z^1]+=d;b=to[z^1]
        flow+=d
    return p+1


def linear_cut(G,p):
    """Ordered edge-cut FPT algorithm of Erbacher et al. (2014), Algorithm 1.
    Protected edges remain uncut.  Returns one valid cut within p, or None.
    """
    N,E,rem,T=G
    F0=frozenset(range(len(E)))-rem.keys()
    def search(Z,F,i,b):
        while i<len(T)-1:
            s=T[i]; sinks=T[i+1:]
            if b==0:
                return Z if cut_valid(G,Z) else None
            m=cut_minflow(N,E,Z,F,s,sinks,b)
            if m>b:
                return None
            if m==0:
                i+=1
                continue
            R=reachable(N,E,Z,s,F)
            e=next((j for j,(a,d) in enumerate(E) if j not in Z and j not in F and a in R and d not in R),None)
            assert e is not None
            H=F|{e}
            if cut_minflow(N,E,Z,H,s,sinks,b)==m:
                F=H
                continue
            r=search(Z|{e},F,i,b-1)
            if r is not None:
                return r
            F=H
        return Z
    ans=search(frozenset(),frozenset(F0),0,p)
    assert ans is None or (len(ans)<=p and cut_valid(G,ans))
    return ans


def optimize(B,b):
    """With optimum <=b finds exception set <=2b and valid least ends.
    NO certifies optimum >b, not necessarily >2b.
    """
    G=cut_graph(B)
    Z=linear_cut(G,2*b)
    if Z is None:
        return None
    X={G[2][j] for j in Z}
    e=reach_formula(B,X)
    assert e is not None
    return X,e


def exact_minimum(B):
    for k in range(len(B)+1):
        for X in combinations(range(len(B)),k):
            if direct_closure(B,X) is not None:
                return k,X
    assert False


def random_diagnostics():
    rng=Random(5507122)
    endpoint_cases=assignments=0
    for t in range(2500):
        n=rng.randrange(1,8)
        # Arbitrary same-anchor copies, common holey domain, variable color count.
        G=sorted(set([0,n-1]+[x for x in range(n) if rng.random()<.75]))
        B=[]
        for i in G:
            for c in range(rng.randrange(1,4)):
                if rng.random()<.65 and len(B)<8:
                    D=[v for v in G if v>=i]
                    l=rng.choice(D); u=rng.choice([v for v in D if v>=l])
                    B.append((i,c,l,u))
        X={i for i in range(len(B)) if rng.random()<.25}
        expect,count=brute_endpoints(B,X,G)
        actual=reach_formula(B,X)
        assert actual==expect==direct_closure(B,X),(B,X,G,actual,expect)
        assert actual is None or all(v in G for v in actual)
        assignments+=count
        endpoint_cases+=1
        C=cut_graph(B)
        Z={j for j,i in C[2].items() if i in X}
        assert cut_valid(C,Z)==(actual is not None),(B,X,C)
    print('endpoint and cut-equivalence cases',endpoint_cases,'feasible assignments',assignments,flush=True)
    cut_cases=0; ratio_cases=0
    for t in range(400):
        n=rng.randrange(1,8)
        B=[]
        for i in range(n):
            for c in rng.sample(range(3),rng.randrange(1,3)):
                if len(B)<7:
                    l=rng.randrange(i,n);u=rng.randrange(l,n)
                    B.append((i,c,l,u))
        opt,_=exact_minimum(B)
        C=cut_graph(B)
        E=list(C[2])
        # Compare actual linear cut solver to exhaustive edge deletions for small budgets.
        budget=rng.randrange(0,4)
        expect=any(cut_valid(C,Z) for k in range(budget+1) for Z in combinations(E,k))
        got=linear_cut(C,budget)
        assert (got is not None)==expect,(B,budget,got,expect)
        ans=optimize(B,opt)
        assert ans is not None and opt<=len(ans[0])<=2*opt
        # Any NO at smaller budget is sound. A YES is allowed to be a bicriteria answer.
        if opt:
            ans0=optimize(B,opt-1)
            assert ans0 is None or (opt<=len(ans0[0])<=2*(opt-1))
        cut_cases+=1
        ratio_cases+=1
    print('ordered-cut brute comparisons',cut_cases,'2-approx optimum comparisons',ratio_cases,flush=True)
    # Arbitrarily long inclusion-minimal obstruction: 0 has small cap and
    # all later copies are opposite color, unit overlapping chain.  Use last
    # lower endpoint m+1, but root cap m.  Every intermediate is necessary.
    for m in range(2,31):
        B=[(0,0,1,m)]+[(i,1,i+1,m+1) for i in range(1,m+1)]
        assert reach_formula(B) is None
        assert all(reach_formula(B,{i}) is not None for i in range(len(B)))
    print('unbounded minimal obstruction family 29 PASS',flush=True)
    B=[(0,0,1,1),(1,1,3,3),(2,0,4,4)]
    assert exact_minimum(B)[0]==1 and linear_cut(cut_graph(B),1) is None
    assert linear_cut(cut_graph(B),2) is not None
    print('two-gate relaxation factor 2 tight: PASS',flush=True)


if __name__=='__main__':
    sys.setrecursionlimit(10000)
    random_diagnostics()
    print('PASS',flush=True)
