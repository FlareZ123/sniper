#!/usr/bin/env python3
"""Independent exact finite diagnostics of the one-layer Hall/spectrum theorem.

Uses expanded-unit matching DP, target-only allocation enumeration, scaled
integer potential enumeration, and a separate successive shortest-path
implementation for arbitrary finite block-profile realizations.
"""
from itertools import product
from fractions import Fraction
from random import Random


def data(r, mu, nu):
    n, m = len(mu), len(nu)
    xs = [i for i in range(n) for _ in range(mu[i])]
    ys = [j for j in range(m) for _ in range(nu[j])]
    rho = [max((r[i][j] for i in range(n) if r[i][j] is not None), default=0)
           for j in range(m)]
    return xs, ys, rho, sum(nu[j]*rho[j] for j in range(m))


def partial_curve(r, mu, nu):
    """All minimum losses by exact matched mass; independent bitmask DP."""
    xs, ys, rho, I = data(r, mu, nu)
    dp = {0:0}
    for i in xs:
        nxt = dp.copy()
        for mask, v in dp.items():
            for k, j in enumerate(ys):
                if mask >> k & 1 or r[i][j] is None:
                    continue
                z = mask | 1<<k
                nv = v+rho[j]-r[i][j]
                if nv < nxt.get(z, 10**9):
                    nxt[z] = nv
        dp = nxt
    ans = [None]*(len(xs)+1)
    for mask, v in dp.items():
        q = mask.bit_count()
        if ans[q] is None or v < ans[q]:
            ans[q] = v
    return ans, I


def relaxed_curve(r, mu, nu):
    """Max reward at each exact source excess; enumerate all target plans."""
    xs, ys, rho, I = data(r, mu, nu)
    opts = [tuple(i for i in range(len(mu)) if r[i][j] is not None) for j in ys]
    ans = {}
    for a in product(*opts):
        u = [0]*len(mu)
        rew = 0
        for i,j in zip(a,ys):
            u[i] += 1
            rew += r[i][j]
        d = sum(max(0,x-y) for x,y in zip(u,mu))
        ans[d] = max(rew, ans.get(d,-1))
    return ans


def bounded_dual(r, mu, nu, h):
    """Integer potential enumeration after scaling rational h and rewards."""
    h = Fraction(h)
    d, H = h.denominator, h.numerator
    best = None
    for a in product(range(H+1), repeat=len(mu)):
        b = [min((a[i]-d*r[i][j] for i in range(len(mu)) if r[i][j] is not None), default=H)
             for j in range(len(nu))]
        v = sum(x*y for x,y in zip(a,mu))-sum(x*y for x,y in zip(b,nu))
        best = v if best is None else min(best,v)
    return Fraction(best,d)


def flow_curve(r, mu, nu):
    """Separate integer min-cost flow: augment one unit along a shortest path."""
    n, m = len(mu), len(nu)
    _, _, rho, I = data(r,mu,nu)
    s,t = n+m,n+m+1
    N = t+1
    G = [[] for _ in range(N)]
    def edge(u,v,cap,cost):
        G[u].append([v,len(G[v]),cap,cost])
        G[v].append([u,len(G[u])-1,0,-cost])
    for i,x in enumerate(mu):
        edge(s,i,x,0)
    for j,y in enumerate(nu):
        edge(n+j,t,y,0)
    for i in range(n):
        for j in range(m):
            if r[i][j] is not None:
                edge(i,n+j,min(mu[i],nu[j]),rho[j]-r[i][j])
    curve=[0]
    for rep in range(sum(mu)):
        dist=[None]*N
        pred=[None]*N
        dist[s]=0
        for _ in range(N-1):
            moved=False
            for u in range(N):
                if dist[u] is None:
                    continue
                for k,(v,_,cap,cost) in enumerate(G[u]):
                    if cap and (dist[v] is None or dist[u]+cost<dist[v]):
                        dist[v]=dist[u]+cost
                        pred[v]=(u,k)
                        moved=True
            if not moved:
                break
        if dist[t] is None:
            break
        # No reachable negative cycle (a basic exact consistency check).
        for u in range(N):
            if dist[u] is not None:
                for v,_,cap,cost in G[u]:
                    if cap:
                        assert dist[v] is not None and dist[v]<=dist[u]+cost
        v=t
        visited=set()
        while v!=s:
            assert v not in visited
            visited.add(v)
            u,k=pred[v]
            e=G[u][k]
            e[2]-=1
            G[v][e[1]][2]+=1
            v=u
        curve.append(curve[-1]+dist[t])
    return curve,I


def check(r,mu,nu,half=False):
    L,I=partial_curve(r,mu,nu)
    if L[-1] is None:
        return (0,0,0)
    assert all(x is not None for x in L)
    assert flow_curve(r,mu,nu)==(L,I)
    m=sum(mu)
    C=I-L[-1]
    slopes=[v-u for u,v in zip(L,L[1:])]
    assert all(x>=0 for x in slopes) and slopes==sorted(slopes)
    R=relaxed_curve(r,mu,nu)
    assert R[0]==C
    top=max(slopes,default=0)
    heights=list(map(Fraction,range(top+2)))
    if half:
        heights += [Fraction(2*h+1,2) for h in range(top+1)]
    count=0
    for h in heights:
        val=C+sum(max(0,j-h) for j in slopes)
        assert val==max(Fraction(v)-h*d for d,v in R.items())
        assert val==max(I-v-h*(m-q) for q,v in enumerate(L))
        assert val==bounded_dual(r,mu,nu,h)
        masses=[q for q,v in enumerate(L) if I-v-h*(m-q)==val]
        lo=sum(j<h for j in slopes)
        hi=sum(j<=h for j in slopes)
        assert masses==list(range(lo,hi+1))
        # For a strictly positive price, target-only optimum discrepancies
        # agree with the partial-flow deficits at that price.
        if h>0:
            ds=sorted(d for d,v in R.items() if v-h*d==val)
            assert ds==list(range(m-hi,m-lo+1))
        count+=1
    return 1,count,len(slopes)


def block_profile(w,C,unused):
    """Finite block analogue of the fixed half-square regular-closed witness."""
    mu=[];side=[];edges={}
    def node(a,s):
        k=len(mu);mu.append(a);side.append(s);edges[k,k]=0
        return k
    for j,a in w.items():
        if not a:
            continue
        ids=[node(a,k%2) for k in range(2*j)]
        for x,y in zip(ids,ids[1:]):
            edges[x,y]=int(side[x]==0 and side[y]==1)
    if C:
        x,y=node(C,0),node(C,1)
        edges[x,y]=1;edges[y,x]=0
    if unused:
        node(unused,0);node(unused,1)
    r=tuple(tuple(edges.get((i,j)) for j in range(len(mu))) for i in range(len(mu)))
    return r,tuple(mu),side


def main():
    total=[0,0,0]
    for flat in product([None,0,1,2],repeat=4):
        r=(flat[:2],flat[2:])
        for mu in product(range(3),repeat=2):
            for nu in product(range(3),repeat=2):
                if sum(mu)!=sum(nu):
                    continue
                for i,x in enumerate(check(r,mu,nu,True)):
                    total[i]+=x
    print('complete 2x2:',total,'(feasible cases, integer/half-height checks, price atoms)')
    rng=Random(2914256)
    total=[0,0,0]
    for k in range(1000):
        n,m=rng.choice([(3,3),(3,2),(2,3)])
        # Construct a sparse integer feasible reference with at most six units.
        pairs=[(rng.randrange(n),rng.randrange(m)) for _ in range(rng.randrange(7))]
        mu=tuple(sum(i==x for i,j in pairs) for x in range(n))
        nu=tuple(sum(j==y for i,j in pairs) for y in range(m))
        r=tuple(tuple(rng.randrange(4) if (i,j) in pairs or rng.random()<.6 else None
                      for j in range(m)) for i in range(n))
        for i,x in enumerate(check(r,mu,nu,k<200)):
            total[i]+=x
    print('random 2x3/3x3:',total)
    tests=0;atoms=0
    for rep in range(120):
        js=rng.sample(range(1,9),rng.randrange(1,5))
        w={j:rng.randrange(1,4) for j in js}
        C=rng.randrange(4);unused=rng.randrange(4)
        r,mu,side=block_profile(w,C,unused)
        assert sum(a for a,s in zip(mu,side) if s==0)==sum(mu)//2
        L,I=flow_curve(r,mu,mu)
        assert len(L)==sum(mu)+1
        assert I==C+sum(j*a for j,a in w.items())
        assert I-L[-1]==C
        observed=[y-x for x,y in zip(L,L[1:])]
        expected=[0]*(sum(mu)-sum(w.values()))+sorted(j for j,a in w.items() for _ in range(a))
        assert observed==expected
        for h2 in range(2*max(js)+3):
            h=Fraction(h2,2)
            v=max(I-x-h*(sum(mu)-q) for q,x in enumerate(L))
            assert v==C+sum(a*max(0,j-h) for j,a in w.items())
            tests+=1
        atoms+=sum(mu)
    print('fixed-half-square block profiles: 120 cases,',tests,'height checks,',atoms,'unit masses')

if __name__=='__main__':
    main()
