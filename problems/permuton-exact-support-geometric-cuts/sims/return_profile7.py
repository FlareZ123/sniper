#!/usr/bin/env python3
"""Exact finite return-germ profile calculation (integer local powers).

Given the finite first-return germ graph, compute piecewise-linear v_j(t)
for t=y**A and the exact algebraic expression for kappa.  Standard library
only; all breakpoints/slopes/weights and integration coefficients are Fraction.
The graph itself is mathematical input (no decidability claim).
"""
from fractions import Fraction as Q
from itertools import product


def solve_linear(M, b):
    """Square rational system, using elimination with pivoting."""
    n = len(b)
    a = [list(map(Q, row)) + [Q(v)] for row, v in zip(M, b)]
    for i in range(n):
        k = next((k for k in range(i,n) if a[k][i]), None)
        if k is None:
            raise ValueError('singular system')
        a[i], a[k] = a[k], a[i]
        d = a[i][i]
        a[i] = [v/d for v in a[i]]
        for k in range(n):
            if k != i:
                d = a[k][i]
                a[k] = [v-d*w for v,w in zip(a[k],a[i])]
    return [row[-1] for row in a]


def merge(pieces):
    out = []
    for l,r,s,b in pieces:
        if l == r:
            continue
        if out and out[-1][1] == l and out[-1][2:] == (s,b):
            out[-1] = (out[-1][0],r,s,b)
        else:
            out.append((l,r,s,b))
    return out


def line_at(f, x):
    for l,r,s,b in f:
        if l <= x <= r:
            return s,b
    raise ValueError(('out of domain',x,f))


def value(f, x):
    s,b = line_at(f,x)
    return s*x+b


def add_compositions(incoming, fs, constant, T):
    # incoming: (source, probability, argument contraction)
    pts = {Q(0),T}
    for k,w,rho in incoming:
        for l,r,s,b in fs[k]:
            for x in (l/rho,r/rho):
                if 0 < x < T:
                    pts.add(x)
    pts = sorted(pts)
    result=[]
    for l,r in zip(pts,pts[1:]):
        mid=(l+r)/2
        slope, intercept=Q(0),constant
        for k,w,rho in incoming:
            s,b=line_at(fs[k],rho*mid)
            slope += w*rho*s
            intercept += w*b
        result.append((l,r,slope,intercept))
    return merge(result)


def clip_line(f, a, loss=False):
    """Return min(a*t,f(t)), or max(0,f(t)-a*t) if loss."""
    out=[]
    for l,r,s,b in f:
        cuts=[l,r]
        if s != a:
            x=-b/(s-a)
            if l<x<r:
                cuts.insert(1,x)
        for x,y in zip(cuts,cuts[1:]):
            mid=(x+y)/2
            if s*mid+b >= a*mid:
                p=(s-a,b) if loss else (a,Q(0))
            else:
                p=(Q(0),Q(0)) if loss else (s,b)
            out.append((x,y,*p))
    return merge(out)


def profiles(A, caps, density, edges):
    """A positive integer; edges are (source,target,inverse derivative modulus)."""
    assert isinstance(A,int) and A>0
    caps,density=list(map(Q,caps)),list(map(Q,density))
    n=len(caps)
    assert n>0 and len(density)==n and min(caps)>0 and min(density)>0
    incoming=[[] for _ in range(n)]
    seen=set()
    for k,j,rho in edges:
        rho=Q(rho)
        assert 0<=k<n and 0<=j<n and 0<rho<1 and k not in seen
        seen.add(k)
        w=density[k]*rho/density[j]
        incoming[j].append((k,w,rho**A))
    b=[1-sum(w for k,w,r in row) for row in incoming]
    assert min(b)>=0 and max(b)>0
    zero=[j for j in range(n) if b[j]==0]
    # Solve exact unique local slopes by the active-set characterization.
    candidates=[]
    for choice in product((False,True),repeat=len(zero)):
        continuation={j for j,c in zip(zero,choice) if c}
        M=[[Q(i==j) for j in range(n)] for i in range(n)]
        rhs=caps.copy()
        for j in continuation:
            rhs[j]=Q(0)
            for k,w,r in incoming[j]:
                M[j][k]-=w*r
        slopes=solve_linear(M,rhs)
        if min(slopes)>=0 and all(slopes[j]==(caps[j] if b[j]>0 else min(caps[j],sum(w*r*slopes[k] for k,w,r in incoming[j]))) for j in range(n)):
            candidates.append(slopes)
    assert candidates and all(x==candidates[0] for x in candidates)
    slopes=candidates[0]
    t0=min(b[j]/caps[j] for j in range(n) if b[j]>0)
    T=max(1/a for a in caps)
    rmax=max((r for row in incoming for k,w,r in row),default=Q(1,2))
    depth=0
    bound=T
    while bound>t0:
        bound*=rmax
        depth+=1
    fs=[[(Q(0),T,s,Q(0))] for s in slopes]
    for _ in range(depth):
        fs=[clip_line(add_compositions(incoming[j],fs,b[j],T),caps[j]) for j in range(n)]
    cs=[add_compositions(incoming[j],fs,b[j],T) for j in range(n)]
    # This is an exact equality on each affine piece, not grid sampling.
    for j in range(n):
        rhs=clip_line(cs[j],caps[j])
        pts={x for f in (fs[j],rhs) for l,r,s,c in f for x in (l,r)}
        assert all(value(fs[j],x)==value(rhs,x) for x in pts)
        assert all(0<=value(fs[j],x)<=1 for x in pts)
    losses=[clip_line(cs[j],caps[j],loss=True) for j in range(n)]
    # Exact algebraic expression sum coeff*x^(1/A).
    # Integral of (s*t+c) times t^(1/A-1)/A is (s*t/(A+1)+c)*t^(1/A).
    expr={}
    for j,f in enumerate(losses):
        for l,r,s,c in f:
            for x,sgn in ((l,-1),(r,1)):
                if x:
                    expr[x]=expr.get(x,Q(0))+sgn*density[j]*(s*x/(A+1)+c)
    expr={x:c for x,c in expr.items() if c}
    return {'profiles':fs,'losses':losses,'kappa_expression':expr,
            'kappa':sum(c*x for x,c in expr.items()) if A==1 else None,
            'depth':depth,'slopes':slopes,'T':T}


def regressions():
    # No return, symmetric minimum split into two germ sides.
    a=profiles(1,[Q(1,4)]*2,[1,1],[])
    assert a['kappa']==4
    # Endpoint min, symmetric tent inverse weight 1/2; limit 1/kappa=3/2.
    a=profiles(1,[Q(1,4)],[1],[(0,0,Q(1,2))])
    assert a['kappa']==Q(2,3)
    # Two-point cycle of the symmetric tent: each point has two sides.
    # With local slopes 1 and 2, orientation reverses one edge per cycle.
    a=profiles(1,[1,1,2,2],[1]*4,[(0,2,Q(1,2)),(1,3,Q(1,2)),(2,1,Q(1,2)),(3,0,Q(1,2))])
    assert a['kappa']==Q(3,5)
    print('two-point-cycle kappa =',a['kappa'],'leading constant =',1/a['kappa'])
    print('  point 1 one-sided loss pieces:',a['losses'][0])
    print('  point 2 one-sided loss pieces:',a['losses'][2])
    # Quadratic germ: threshold t=1 gives kappa=1/3, hence constant=36.
    a=profiles(2,[Q(4,7)],[1],[(0,0,Q(1,2))])
    assert a['kappa_expression']=={Q(1):Q(1,3)}
    # Zero-intercept row with multiple incoming edges. All breakpoints exact.
    a=profiles(1,[Q(1,2),1,3],[1,1,1],[(1,0,Q(1,2)),(2,0,Q(1,2))])
    assert a['slopes']==[Q(1,2),Q(1),Q(3)]
    # Exhaustive tiny graphs with weights chosen so each row is substochastic.
    cases=0
    for n in (1,2,3):
        for targets in product(range(-1,n),repeat=n):
            edges=[(k,j,Q(1,3)) for k,j in enumerate(targets) if j>=0]
            for caps in product((Q(1),Q(2)),repeat=n):
                a=profiles(1,caps,[1]*n,edges)
                assert a['kappa']>0
                cases+=1
    print('PASS',cases,'small return graphs, 5 exact analytic regressions')


if __name__=='__main__':
    regressions()
