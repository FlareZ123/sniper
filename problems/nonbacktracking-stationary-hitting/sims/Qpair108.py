#!/usr/bin/env python3
"""Exact all-pair resistance budgets for induced partial cubic kernels.
No floating decisions. SymPy integer inverse numerators are exact.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import floor
from sympy import Matrix
from sympy.polys.matrices import DomainMatrix

SCALE = 360  # divisible by k(6-k) and 6-k for k=1,2,3
ROUND = 1 << 30  # downward integer rounding of exact cost rows


def inverse_num(A):
    """Integer matrix N and positive integer d such that A^-1=N/d."""
    N, d = DomainMatrix.from_Matrix(Matrix(A)).inv_den()
    d = int(d)
    N = [[int(v) for v in row] for row in N.to_Matrix().tolist()]
    if d < 0:
        d = -d
        N = [[-v for v in row] for row in N]
    assert d > 0
    return N, d


def edge(a, b):
    return (min(a, b), max(a, b))


class Geometry:
    """Wired and free graph resistance and mask costs for every pair."""
    def __init__(self, G, front, s, masks):
        n = len(G)
        assert n >= 2 and any(s) and len(front) == len(s)
        assert len(set(front)) == len(front)
        assert all(0 <= 3-len(G[v]) <= 3 for v in range(n))
        assert {v:3-len(G[v]) for v in range(n) if len(G[v]) < 3} == {v:k for v,k in zip(front,s) if k}
        self.G, self.front, self.s, self.masks = G, front, s, tuple(masks)
        self.active = [i for i,k in enumerate(s) if k]
        self.inc = {i:[j for j,ns in enumerate(self.masks) if i in ns] for i in self.active}
        assert all(self.inc.values())
        A = [[3*int(i==j)-int(j in G[i]) for j in range(n)] for i in range(n)]
        self.N, self.d = inverse_num(A)
        L = [[len(G[i])*int(i==j)-int(j in G[i]) for j in range(1,n)] for i in range(1,n)]
        M,e = inverse_num(L)
        self.free = [[0]*n]+[[0]+row for row in M]
        self.e = e
        self.den = SCALE*self.d*self.d
        self.cache = {}

    def pair(self, a, b):
        a,b = edge(a,b)
        if (a,b) in self.cache:
            return self.cache[a,b]
        N,d = self.N,self.d
        r0 = F(N[a][a]+N[b][b]-2*N[a][b],d)
        rf = F(self.free[a][a]+self.free[b][b]-2*self.free[a][b],self.e)
        x = [N[v][a]-N[v][b] for v in self.front]
        costs = []
        for ns in self.masks:
            z = sum(x[i] for i in ns)
            costs.append(z*z*(SCALE//(6-len(ns))))
        # Per-stub minima and maxima of cost/|N|. All divisions exact.
        low = sum(self.s[i]*min(costs[j]//len(self.masks[j]) for j in self.inc[i]) for i in self.active)
        high = sum(self.s[i]*max(costs[j]//len(self.masks[j]) for j in self.inc[i]) for i in self.active)
        assert r0 > 0 and rf >= r0
        gap = r0-F(low,self.den)
        if gap <= 0:
            lo = None  # impossible for a finite connected completion
        else:
            lo = r0*r0/gap
        ret = (lo,rf,r0,costs,high)
        self.cache[a,b] = ret
        return ret

    def budget(self, a,b,T):
        """Return exact numerator capacity and per-mask costs, or None if impossible."""
        lo,rf,r0,costs,high = self.pair(a,b)
        if T <= 0 or T < r0:
            return None
        cap = (r0-r0*r0/T)*self.den
        return cap,costs,high


def prepare(G, m, front, s, masks, fixed, exact):
    """Filter integral labels and build safe rounded necessary mask-cost rows.
    fixed: known edge/stub labels keyed by (u,v), stubs (u,-1-k).
    exact: known pair resistances (Fractions), keyed by sorted vertex pairs.
    masks: tuple of allowed frontier-index incidence masks (a superset of actual ones).
    Returns (reason, info). A nonempty reason is an exact contradiction.
    """
    if any(not any(i in ns for ns in masks) for i,k in enumerate(s) if k):
        return 'no_mask',None
    geo = Geometry(G,front,s,masks)
    n=len(G)
    domains={edge(u,v):{1,2} for u in range(n) for v in G[u] if u<v}
    for u in range(n):
        for k in range(3-len(G[u])):
            domains[u,-1-k]={1,2}
    for k,l in fixed.items():
        assert k in domains and l in (1,2)
        domains[k].intersection_update({l})
    def interval(a,b):
        lo,hi,*_=geo.pair(a,b)
        if lo is None or lo>hi:
            return None
        if edge(a,b) in exact:
            t=exact[edge(a,b)]
            if not lo<=t<=hi:return None
            return t,t
        return lo,hi
    intervals={}
    for a,b in exact:
        z=interval(a,b)
        if z is None:return 'exact_pair',None
        intervals[a,b]=z
    for e,dom in domains.items():
        a,b=e
        if b<0:continue
        z=interval(a,b)
        if z is None:return 'edge_interval',None
        intervals[e]=z
        lo,hi=z
        dom.intersection_update(l for l in (1,2) if lo<=F(2,3)-F(l,m)<=hi)
        if not dom:return 'edge_label',None
    cons=[]
    for u in range(n):
        for a,b in combinations(sorted(G[u]),2):
            p=edge(a,b)
            z=interval(a,b)
            if z is None:return 'neighbor_interval',None
            intervals[p]=z
            other=edge(u,next(v for v in G[u] if v not in (a,b))) if len(G[u])==3 else (u,-1)
            es=(edge(u,a),edge(u,b),other)
            lo,hi=z
            opts=[(x,y,z) for x,y,z in product((1,2),repeat=3) if lo<=1-F(2*x+2*y-z,m)<=hi]
            if not opts:return 'neighbor_label',None
            cons.append((p,es,opts))
    while True:
        changed=False
        for p,es,opts in cons:
            good=[q for q in opts if all(x in domains[e] for x,e in zip(q,es))]
            if not good:return 'label_arc',None
            for i,e in enumerate(es):
                d={q[i] for q in good}
                if d!=domains[e]:
                    assert d<domains[e]
                    domains[e]=d;changed=True
        if not changed:break
    targets=dict(exact)
    def tighten(p,t):targets[p]=min(targets.get(p,t),t)
    for (a,b),dom in domains.items():
        if b>=0:tighten((a,b),F(2,3)-F(min(dom),m))
    for p,es,opts in cons:
        good=[q for q in opts if all(x in domains[e] for x,e in zip(q,es))]
        tighten(p,max(1-F(2*x+2*y-z,m) for x,y,z in good))
    # Each row has an exact denominator, and downward rounding can only
    # weaken its necessary inequality. All costs are nonnegative.
    caps=[]; rows=[]
    for (a,b),T in sorted(targets.items()):
        ret=geo.budget(a,b,T)
        if ret is None:return 'budget',None
        cap,costs,high=ret
        if high<=cap:continue  # every possible partition meets this row
        C=floor(F(cap,geo.den)*ROUND)
        coeff=[(x*ROUND)//geo.den for x in costs]
        if C<0:return 'budget',None
        assert C<2**50 and all(0<=x<2**50 for x in coeff)
        caps.append(C);rows.append(coeff)
    costs={ns:tuple(row[j] for row in rows) for j,ns in enumerate(masks)}
    return None,{'caps':tuple(caps),'costs':costs,'domains':domains}
