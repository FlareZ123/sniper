#!/usr/bin/env python3
"""Exact degree/eccentricity extrema; branching-prefix and U-shaped tail DP.
Inputs f[d] and g[e] can be exact integer/rational costs. The structural
proof in the accompanying manuscript applies to f(d)=d^a, g(e)=e^b,
a<0,b>0. The optional harmonic g regression also has the same exchange
and tail-shape inequalities. Scaled integer weights are used for tests.
"""
from math import lcm
from functools import lru_cache


def row_min(rows, cols, A):
    """Leftmost Monge row minima by elementary divide-and-conquer."""
    ans = {}
    def go(i, j, lo, hi):
        if i >= j:
            return
        k = (i+j)//2
        r = rows[k]
        v, c = min((A(r, cols[s]), s) for s in range(lo, hi+1))
        ans[r] = (v, cols[c])
        go(i, k, lo, c)
        go(k+1, j, c, hi)
    if rows and cols:
        go(0, len(rows), 0, len(cols)-1)
    return ans


def tail_table(n, H, F, penalty):
    """All k,m with k>=1, k+m<=n, sum of k path lengths=m, each<=H.
    F(0),...,F(H) is increasing and successive increments are strictly
    decreasing up to their least minimizing index, then strictly increasing
    except possibly one tie at the minimum. Return exact optimum values.
    """
    assert len(F) == H+1
    if H == 0:
        return {(k,0):k*F[0] for k in range(1,n+1)}
    F0 = F[0]
    g = [x-F0 for x in F]
    inc = [g[i+1]-g[i] for i in range(H)]
    p = min(range(H),key=inc.__getitem__)
    assert all(inc[i]>inc[i+1] for i in range(p))
    assert all(inc[i]<=inc[i+1] for i in range(p,H-1))
    assert all(inc[i]<inc[i+1] for i in range(p+1,H-1))
    assert all(x>0 for x in inc)
    exact = [[None]*(n+1) for _ in range(n+1)]
    exact[0][0] = 0
    for s in range(1,min(p,n)+1):
        exact[1][s] = g[s]
    def upd(j,m,v):
        old = exact[j][m]
        if old is None or v<old:
            exact[j][m]=v
    for q in range(1,n//(p+1)+1):
        lo,hi=q*(p+1),q*H
        def B(t):
            a,r=divmod(t,q)
            if r==0:
                return q*g[a]
            return (q-r)*g[a]+r*g[a+1]
        def ext(t):
            if t<lo:
                return B(lo)+(lo-t)*penalty
            if t>hi:
                return B(hi)+(t-hi)*penalty
            return B(t)
        for m in range(lo,min(n,hi)+1):
            upd(q,m,B(m))
        if p and q<n:
            vals=row_min(list(range(lo+1,min(n,hi+p)+1)),
                         list(range(1,p+1)),lambda m,s:g[s]+ext(m-s))
            for m,(v,s) in vals.items():
                if v<penalty:
                    assert lo<=m-s<=hi
                    upd(q+1,m,v)
    ans={}
    for m in range(n):
        v=exact[0][m]
        for k in range(1,n-m+1):
            y=exact[k][m]
            if y is not None and (v is None or y<v):
                v=y
            if v is not None:
                ans[k,m]=k*F0+v
    return ans


def min_fast(n,D,f,g):
    """Global exact minimum, exact max degree D, branching-prefix DP."""
    if D==2:
        return 2*g[n-1]*f[1] + f[2]*sum(g[max(i,n-1-i)] for i in range(1,n-1))
    C=D-1
    M=4*n*max(f[1:])*max(g[1:])+1
    def B(k,l):
        v,u=divmod(l,k)
        return (k-u)*f[v+1]+(u*f[v+2] if u else 0)
    best=None
    for diam in range(2,n):
        r=(diam+1)//2
        R=diam//2
        L=min(R,n.bit_length())
        future={}
        for t in range(L,0,-1):
            H=R-t
            x=r+t
            F=[f[1]*g[x]]
            for ell in range(H):
                F.append(F[-1]+f[1]*g[x+ell+1]-(f[1]-f[2])*g[x+ell])
            here=tail_table(n,H,F,M)
            if t<L:
                for m in range(1,n):
                    cols=[l for l in range(1,m+1) if (l,m-l) in future]
                    def cost(k,l):
                        return g[x]*B(k,l)+future[l,m-l]+M*max(0,l-C*k)
                    vals=row_min(list(range(1,n-m+1)),cols,cost)
                    for k,(v,l) in vals.items():
                        if v<M and ((k,m) not in here or v<here[k,m]):
                            assert l<=C*k
                            here[k,m]=v
            future=here
        if diam%2==0:
            if (D,n-1-D) not in future: continue
            val=f[D]*g[r]+future[D,n-1-D]
        else:
            vals=[g[r]*(f[D]+f[1+l-C])+future[l,n-2-l]
                  for l in range(C+1,min(2*C,n-2)+1) if (l,n-2-l) in future]
            if not vals: continue
            val=min(vals)
        if best is None or val<best:
            best=val
    assert best is not None
    return best


def min_reference(n,D,f,g):
    """Independent uncompressed center-layer recurrence, exact witness flag."""
    C=D-1
    def B(k,l):
        v,u=divmod(l,k)
        return (k-u)*f[v+1]+(u*f[v+2] if u else 0)
    vals=[]
    for diam in range(2,n):
        r=(diam+1)//2; R=diam//2
        @lru_cache(None)
        def rec(t,k,m,need):
            if t==R:
                return k*f[1]*g[diam] if m==0 and not need else None
            ans=[]
            for l in range(2,min(C*k,m)+1):
                z=rec(t+1,l,m-l,need)
                if z is not None: ans.append(g[r+t]*B(k,l)+z)
                if need and l>=C+1:
                    z=rec(t+1,l,m-l,False)
                    if z is not None: ans.append(g[r+t]*(f[D]+B(k-1,l-C))+z)
            return min(ans) if ans else None
        if diam%2==0:
            for k in range(2,min(D,n-1)+1):
                z=rec(1,k,n-1-k,k<D)
                if z is not None: vals.append(f[k]*g[r]+z)
        else:
            z=rec(0,2,n-2,True)
            if z is not None: vals.append(z)
    return min(vals)


def max_fast(n,D,f,g):
    """Linear-time scan of canonical caterpillars with power prefix sums."""
    c=D-2
    if c==0:
        return 2*g[n-1]*f[1]+f[2]*sum(g[max(i,n-1-i)] for i in range(1,n-1))
    s=[0]
    for v in g: s.append(s[-1]+v)
    def interval_sum(a,b):
        return s[b+1]-s[a] if a<=b else 0
    def eccsum(d,k,shift):
        q,r=divmod(k,2)
        return 2*interval_sum(d-q+shift,d-1+shift)+(g[d-q-1+shift] if r else 0)
    vals=[]
    for d in range((n+2*c-1)//(c+1),n-c):
        K=n-d-1
        q,r=divmod(K,c)
        v=2*f[1]*g[d]+f[2]*eccsum(d,d-1,0)
        v+=(f[D]-f[2])*eccsum(d,q,0)+f[1]*c*eccsum(d,q,1)
        if r:
            e=d-(q+2)//2
            v+=(f[r+2]-f[2])*g[e]+f[1]*r*g[e+1]
        vals.append(v)
    return max(vals)


def scaled_weights(n,a,b):
    """a is a negative integer; b positive integer or 'harmonic'."""
    L=lcm(*range(1,2*n+2))
    f=[0]+[(L//i)**(-a) for i in range(1,2*n+2)]
    if b=='harmonic':
        g=[0]
        for i in range(1,2*n+2): g.append(g[-1]+L//i)
    else:
        g=[i**b for i in range(2*n+2)]
    return f,g


def test_tail():
    import random
    rng=random.Random(139)
    cnt=0; nonconvex=0
    for H in range(0,11):
        for _ in range(40):
            n=20
            if H:
                p=rng.randrange(H)
                inc=[0]*H; inc[p]=rng.randrange(1,5)
                for i in range(p-1,-1,-1): inc[i]=inc[i+1]+rng.randrange(1,8)
                for i in range(p+1,H): inc[i]=inc[i-1]+rng.randrange(0 if i==p+1 else 1,8)
                nonconvex+=p>0
            else: inc=[]
            F=[rng.randrange(1,20)]
            for x in inc:F.append(F[-1]+x)
            a=tail_table(n,H,F,10**9)
            brute={(0,0):0}
            for k in range(1,n+1):
                for m in range(n-k+1):
                    z=[brute[k-1,m-l]+F[l] for l in range(min(H,m)+1) if (k-1,m-l) in brute]
                    if z: brute[k,m]=min(z)
                    assert a.get((k,m))==brute.get((k,m)),(H,inc,k,m,a.get((k,m)),brute.get((k,m)))
                    cnt+=1
    print('tail exact',cnt,'state comparisons;',nonconvex,'nonconvex trials',flush=True)


def test_trees():
    import networkx as nx
    cnt=0; alltrees=0
    for n in range(3,13):
        params=[(-1,1),(-2,1),(-1,2),(-3,4),(-4,'harmonic'),(-6,'harmonic')]
        weights=[scaled_weights(n,a,b) for a,b in params]
        bounds={}
        for T in nx.nonisomorphic_trees(n):
            alltrees+=1
            ds=dict(T.degree()); es=nx.eccentricity(T); D=max(ds.values())
            for j,(f,g) in enumerate(weights):
                v=sum(f[ds[u]]*g[es[u]] for u in T)
                if (D,j) not in bounds: bounds[D,j]=[v,v]
                else:
                    mn,mx=bounds[D,j]; bounds[D,j]=[min(mn,v),max(mx,v)]
        for (D,j),(mn,mx) in bounds.items():
            f,g=weights[j]
            assert min_fast(n,D,f,g)==mn,(n,D,params[j],mn,min_fast(n,D,f,g))
            assert max_fast(n,D,f,g)==mx,(n,D,params[j],mx,max_fast(n,D,f,g))
            assert min_reference(n,D,f,g)==mn
            cnt+=1
        print('trees n=',n,'cumulative cases',cnt,flush=True)
    print('tree exact',cnt,'min/max/reference triples;',alltrees,'nonisomorphic trees',flush=True)


def test_larger():
    import random
    rng=random.Random(9139)
    for i in range(80):
        n=rng.randrange(13,31); D=rng.randrange(2,n); a=-rng.randrange(1,9); b=rng.choice([1,2,3,'harmonic'])
        f,g=scaled_weights(n,a,b)
        x,y=min_fast(n,D,f,g),min_reference(n,D,f,g)
        assert x==y,(n,D,a,b,x,y)
    print('80 larger exact full-recurrence comparisons',flush=True)

if __name__=='__main__':
    test_tail();test_trees();test_larger()
