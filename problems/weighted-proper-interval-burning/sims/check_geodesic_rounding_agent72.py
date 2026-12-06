#!/usr/bin/env python3
"""Exact integer diagnostic for the geodesic LP-rounding theorem.
Run with Python 3 (stdlib only). No floating-point LP decisions.
Enumerates small proper interval orders and all weighted assignments, verifies
literal shortest walks, all partitions' geometric inequalities, exact integer
optima by bit-mask DP, and fractional feasible mixtures using integer weights.
Larger tests include huge endpoint/offpath weights and shortest-path tie breaks.
"""
from itertools import product
from random import Random
from bisect import bisect_right


def orders(n):
    def rec(rs):
        i = len(rs)
        if i == n:
            yield tuple(rs)
        else:
            for r in range(max(rs[-1] if rs else 0, min(i+1, n-1)), n):
                yield from rec(rs + [r])
    yield from rec([])


def adj_matrix(R):
    n = len(R)
    return [[i != j and max(i,j) <= R[min(i,j)] for j in range(n)] for i in range(n)]


def distances(adj, w):
    n = len(w)
    inf = sum(w)+1
    d = [[0 if i == j else w[i] if adj[i][j] else inf for j in range(n)] for i in range(n)]
    for k in range(n):
        for i in range(n):
            di = d[i]
            dk = d[k]
            for j in range(n):
                di[j] = min(di[j], di[k]+dk[j])
    return d


def geodesic(adj, w, max_internal=None):
    """Return shortest monotone endpoint path, with minimum max internal delay
    as a secondary criterion; optionally disallow high internal weights."""
    n = len(w)
    if n == 1:
        return [0]
    dp = [None]*n
    dp[0] = (0,0,(0,))
    for j in range(1,n):
        if j != n-1 and max_internal is not None and w[j] > max_internal:
            continue
        choices = [(dp[i][0]+w[i], max(dp[i][1],w[i] if i else 0), dp[i][2]+(j,))
                   for i in range(j) if adj[i][j] and dp[i] is not None]
        if choices:
            dp[j] = min(choices)
    return list(dp[-1][2]) if dp[-1] is not None else None


def path_params(P,w):
    x=[0]
    for v in P[:-1]:
        x.append(x[-1]+w[v])
    M=max(w[v] for v in P[1:-1])
    m=min(w)
    A=max((w[a]+w[b] for a,b in zip(P[1:-2],P[2:-1])),default=M+m)
    assert M+m<=A<=2*M
    C=max(M,A-(m+2)//2)
    assert M<=C<=2*M-1 and (A-m)+A<=2*C+2
    return x,M,A,m,C


def greedy(P,w,radii):
    x,M,A,m,C=path_params(P,w)
    k=len(P)-1
    i=1
    planned=[]
    for r in radii:
        assert r>=M and i<=k
        # Largest internal c with x[c+1] <= x[i]+r.
        c=min(k-1,bisect_right(x,x[i]+r)-2)
        assert 1<=c<k and x[c+1]<=x[i]+r and x[i]<=x[c]+r
        planned.append((P[c],r))
        q=bisect_right(x,x[c]+r)
        if q>k:
            return planned
        assert c+1<k and q>i
        assert x[q]+A>=x[i]+2*r+2
        for j in range(i,q):
            assert x[c+1]<=x[j]+r and x[j]<=x[c]+r
        i=q
    return None


def simulate(adj,w,H,planned):
    """Literal simultaneous round semantics; skip sources active at start."""
    n=len(w)
    src={H-r:c for c,r in planned}
    assert len(src)==len(planned)
    assert all(1<=t<=H for t in src)
    active=[None]*n
    for t in range(1,H+1):
        sending=[i for i,a in enumerate(active) if a is not None and a+w[i]==t]
        if t in src and active[src[t]] is None:
            active[src[t]]=t
        for i in sending:
            for j in range(n):
                if adj[i][j] and active[j] is None:
                    active[j]=t
    assert all(a is not None for a in active),(H,planned,w,active)
    return max(active)


def explicit_schedule(adj,w,P):
    n=len(w)
    if n==1:
        return 1,[(0,0)]
    if len(P)==2:
        H=min(n,min(w)+1)
        if H==n:
            return H,[(i,H-i-1) for i in range(n)]
        return H,[(min(range(n),key=lambda i:w[i]),H-1)]
    x,M,A,m,C=path_params(P,w)
    L=x[-1]-x[1]
    # t(t+2M+1-A)>L, H=M+t.  Search only useful horizons <n.
    lo,hi=1,max(1,n-M)
    if M>=n or hi*(hi+2*M+1-A)<=L:
        return n,[(i,n-i-1) for i in range(n)]
    while lo<hi:
        t=(lo+hi)//2
        if t*(t+2*M+1-A)>L:
            hi=t
        else:
            lo=t+1
    H=M+lo
    if H>=n:
        return n,[(i,n-i-1) for i in range(n)]
    planned=greedy(P,w,range(M,H))
    assert planned is not None
    return H,planned


def demands(d):
    n=len(d)
    out=[[0]*n for _ in range(n)]
    for l in range(n):
        for u in range(l,n):
            out[l][u]=min(max(d[c][v] for v in range(l,u+1)) for c in range(n))
    return out


def partitions(n,dem,P):
    """Yield full and restricted radius lists, exact for every cut pattern."""
    for mask in range(1<<(n-1)):
        l=0; full=[]; restricted=[]
        for u in range(n):
            if u==n-1 or mask>>u&1:
                r=dem[l][u]
                full.append(r)
                if any(l<=p<=u for p in P[1:]):
                    restricted.append(r)
                l=u+1
        yield tuple(full),tuple(restricted)


def optimum(d):
    n=len(d); allmask=(1<<n)-1
    balls=[tuple(set(sum(1<<j for j in range(n) if d[i][j]<=r) for i in range(n))) for r in range(n)]
    covers={0}
    for r in range(n):
        covers={a|b for a in covers for b in balls[r]}
        if allmask in covers:
            return r+1
    raise AssertionError


def mixture_budget(rows):
    """Exact min B for this particular rational mixture, not the LP optimum."""
    D=sum(mult for mult,rs in rows)
    maxr=max(r for mult,rs in rows for r in rs)
    return max(maxr+1,max(t+(sum(mult*sum(r>=t for r in rs) for mult,rs in rows)+D-1)//D
                           for t in {0,*(r for mult,rs in rows for r in rs)}))


def check_small(R,w,rng,counts):
    n=len(w); adj=adj_matrix(R); d=distances(adj,w); P=geodesic(adj,w)
    assert P is not None
    assert d[0][-1]==sum(w[v] for v in P[:-1])
    H,planned=explicit_schedule(adj,w,P)
    simulate(adj,w,H,planned)
    B=optimum(d)
    counts['graphs']+=1
    if len(P)==2:
        assert B==H==min(n,min(w)+1)
        counts['complete']+=1
        return
    x,M,A,m,C=path_params(P,w); L=x[-1]-x[1]
    assert L+A-w[P[1]]<=B*(B+A-m-1)
    assert B<=H<=B+C
    # Check every geodesic subpath, then every literal ball span.
    for i in range(len(P)):
        for j in range(i,len(P)):
            assert d[P[i]][P[j]]==x[j]-x[i]
            for c in range(n):
                r=max(d[c][P[i]],d[c][P[j]])
                assert x[j]-x[i]+w[c]<=2*r+w[P[i]]
                counts['ball_spans']+=1
    dem=demands(d); ps=list(partitions(n,dem,P))
    for full,restricted in ps:
        assert L+A-w[P[1]]<=2*sum(restricted)+(A-m)*len(restricted)
        counts['partitions']+=1
    for _ in range(4):
        rows=[(rng.randint(1,10),rng.choice(ps)[0]) for _ in range(rng.randint(1,6))]
        Bmix=mixture_budget(rows)
        D=sum(mult for mult,rs in rows)
        assert D*(L+A-w[P[1]])<=sum(mult*(2*sum(rs)+(A-m)*len(rs)) for mult,rs in rows)
        assert all(sum(mult*sum(r>=t for r in rs) for mult,rs in rows)<=D*(Bmix-t) for t in {0,Bmix,*(r for mult,rs in rows for r in rs)})
        assert L+A-w[P[1]]<=Bmix*(Bmix+A-m-1)
        assert H<=Bmix+C
        if Bmix+C<n:
            gp=greedy(P,w,range(C,Bmix+C))
            assert gp is not None
            simulate(adj,w,Bmix+C,gp)
        counts['rational_mixtures']+=1
    counts['strict_improvement']+=C<2*max(w)-1


def random_order(n,rng):
    R=[]
    for i in range(n):
        lo=max(min(i+1,n-1),R[-1] if R else 0)
        R.append(rng.randint(lo,min(n-1,max(lo,i+rng.randint(1,6)))))
    return tuple(R)


def main():
    rng=Random(720126); counts={k:0 for k in ['graphs','complete','ball_spans','partitions','rational_mixtures','strict_improvement','large_graphs','large_threshold_paths','endpoint_heavy','scaled_profiles']}
    for n in range(2,7):
        for R in orders(n):
            for w in product((1,2,5),repeat=n):
                check_small(R,w,rng,counts)
    for _ in range(500):
        n=rng.randint(3,10); R=random_order(n,rng)
        w=tuple(rng.choice((1,2,3,7,10**20)) for _ in range(n))
        check_small(R,w,rng,counts)
    for _ in range(500):
        n=rng.randint(3,10); R=random_order(n,rng); adj=adj_matrix(R)
        w=[rng.randint(1,6) for _ in range(n)]; q=rng.randint(2,7)
        scaled=[q*v for v in w]; P=geodesic(adj,w)
        if len(P)==2:
            continue
        x,M,A,m,C=path_params(P,w)
        d=distances(adj,scaled); B=optimum(d); H=B+q*C
        radii=[r//q+C for r in range(B)]
        pl=greedy(P,w,radii)
        assert pl is not None
        original_plan=[(center,r+q*C) for r,(center,_) in enumerate(pl)]
        simulate(adj,scaled,H,original_plan)
        counts['scaled_profiles']+=1
    for _ in range(500):
        n=rng.randint(20,120); R=random_order(n,rng); adj=adj_matrix(R)
        w=[rng.randint(1,9) if rng.random()<.85 else rng.randint(10,10000) for _ in range(n)]
        if rng.random()<.5:
            w[0]=10**80;w[-1]=10**100;counts['endpoint_heavy']+=1
        P=geodesic(adj,w);H,plan=explicit_schedule(adj,w,P)
        simulate(adj,w,H,plan)
        counts['large_graphs']+=1
        # Threshold-path tradeoff: all candidate paths are valid, though only
        # an actual endpoint geodesic is used for the LP lower bound.
        for W in (1,3,5,9,10000):
            Q=geodesic(adj,w,W)
            if Q is not None:
                HQ,planQ=explicit_schedule(adj,w,Q)
                simulate(adj,w,HQ,planQ)
                counts['large_threshold_paths']+=1
    print('PASS',counts)

if __name__=='__main__':
    main()
