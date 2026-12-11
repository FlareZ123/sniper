"""Exact all-element omega-primality in arbitrary Leamer monoids.

The optimized formula is uniform in the target.  All finite loop bounds
are functions only of the underlying numerical semigroup and step.
None is an enumeration cutoff or floating point approximation.

This module intentionally uses arbitrary nonzero monoid elements in
minimal-divisor lists.  Atomic refinement gives the same maximal length.
"""
from dataclasses import dataclass
from math import gcd, inf
from functools import reduce
from heapq import heappop, heappush


def numerical_semigroup(gens):
    """Return conductor c and membership tuple on [0,c)."""
    gens = tuple(sorted(set(gens)))
    assert gens and min(gens)>0 and reduce(gcd, gens)==1
    a = min(gens)
    reach = [True]
    streak = 1
    x = 0
    while streak < a:
        x += 1
        ok = any(g <= x and reach[x-g] for g in gens)
        reach.append(ok)
        streak = streak+1 if ok else 0
    c = x-a+1
    return c, tuple(reach[:c])


@dataclass(frozen=True)
class Columns:
    """h(p)=0 if no positive-height column; infinity for p>F."""
    finite: tuple
    m: int
    F: int
    H: int

    @classmethod
    def from_gens(cls, gens, s):
        c, mem = numerical_semigroup(gens)
        assert 0 < s < c and not mem[s], 'step must be a positive gap'
        def member(x): return x>=c or (x>=0 and mem[x])
        heights = [0]*c
        for p in range(1,c):
            if not member(p): continue
            q = 1
            while p+q*s<c and member(p+q*s): q += 1
            heights[p] = inf if p+q*s>=c else q-1
        F = max(p for p,h in enumerate(heights) if h!=inf)
        m = next(p for p in range(1,c+1) if p>=c or heights[p]>=1)
        H = max(h for h in heights if h!=inf)
        return cls(tuple(heights[:F+1]),m,F,H)

    def h(self,p):
        if p<=0: return 0
        return inf if p>self.F else self.finite[p]

    def contains(self,p,q):
        return (p==q==0) or (q>=1 and q<=self.h(p))

    @property
    def B(self): return self.F+self.m*(self.H+2)
    @property
    def D(self): return 2*self.B
    @property
    def E(self): return 2*self.H
    @property
    def jmax(self): return 1+(self.m-1+self.F)//self.m
    @property
    def threshold(self): return self.D+self.E+self.H+1

    def apery(self):
        m=self.m
        return tuple(next(p for p in range(r,self.F+m+1,m) if self.h(p)==inf)
                     for r in range(m))


def max_capacity(delta,L,capacities):
    """Maximum sum of heights for L starts of total excess delta.

    capacities[a] is a nonnegative integer cap for start m+a;
    cap zero means prohibited. Return -1 if infeasible.
    """
    c0=capacities[0]
    allowed=[(a,c) for a,c in enumerate(capacities) if a and c]
    if c0 and L>=delta:
        # Positive-excess starts number at most delta; pad the rest by m.
        dp=[None]*(delta+1); dp[0]=0
        for a in range(1,delta+1):
            candidates=[dp[a-b]+c-c0 for b,c in allowed if b<=a and dp[a-b] is not None]
            if candidates: dp[a]=max(candidates)
        return -1 if dp[delta] is None else L*c0+dp[delta]
    if not c0 and L>delta: return -1
    # All starts including m if allowed. Exactly L are required here.
    allowed=([(0,c0)] if c0 else [])+allowed
    dp=[None]*(delta+1); dp[0]=0
    for _ in range(L):
        nxt=[None]*(delta+1)
        for a,val in enumerate(dp):
            if val is None: continue
            for b,c in allowed:
                if a+b>delta: break
                v=val+c
                if nxt[a+b] is None or v>nxt[a+b]: nxt[a+b]=v
        dp=nxt
        if all(v is None for v in dp): return -1
    return -1 if dp[delta] is None else dp[delta]


def feasible(C,L,x,n,delta,v):
    u=L*C.m+delta-x
    if not C.contains(u,v) or L<n+2 or v<L-n: return False
    caps=[]
    for a in range(delta+1):
        p=C.m+a
        h=C.h(u-p)
        cap=0 if h==inf else max(0,min(C.H+1,C.h(p),v-h-1))
        caps.append(cap)
    return max_capacity(delta,L,caps)>=n+v


def omega(C,x,n):
    """Return the exact value for a nonzero target (x,n) in the monoid."""
    assert x>0 and n>=1 and C.contains(x,n)
    m,F,H=C.m,C.F,C.H
    ell=x//m
    upper=1+(x+F)//m
    for L in range(upper,max(n+2,ell-H)-1,-1):
        B=x+F-m*(L-1)
        # Sharper version of delta <= 2B using all deletion inequalities.
        cap=L*B//(L-1)
        d=L-n
        for delta in range(cap+1):
            u=L*m+delta-x
            hu=C.h(u)
            if hu<d: continue
            if d>=H+2:
                # In the high regime, all height-one terms suffice.
                if feasible(C,L,x,n,delta,d): return L
            else:
                for v in range(d,min(2*H+2,hu)+1):
                    if feasible(C,L,x,n,delta,v): return L
    return n+1


def horizontal_offsets(C):
    """Eventual offsets A[r] in the horizontal-dominant region.

    For each infinite-column Apéry representative u, find shortest
    nonnegative excess sums modulo m using admissible p-m increments.
    Only the least increment for each residue matters.
    """
    m=C.m
    ans=[-10**30]*m
    for u in C.apery():
        weights=[None]*m
        # All p>max(F,u) have h(p)=inf and h(u-p)=0.
        end=max(C.F,u,m)+m
        for p in range(m+1,end+1):
            if C.h(p)>=1 and C.h(u-p)!=inf:
                a=p-m; r=a%m
                if weights[r] is None: weights[r]=a
        dist=[inf]*m; dist[0]=0
        todo=[(0,0)]
        while todo:
            d,r=heappop(todo)
            if d!=dist[r]: continue
            for a in weights:
                if a is None: continue
                z=(r+a)%m
                if d+a<dist[z]:
                    dist[z]=d+a; heappush(todo,(d+a,z))
        for r in range(m):
            a=dist[(u+r)%m]
            assert a!=inf
            val=(u+r-a)//m
            ans[r]=max(ans[r],val)
    return tuple(ans)


def asymptotic(C,x,n,offsets=None):
    """Exact fixed-table formula once floor(x/m)>=threshold.

    The middle-strip values are obtained by evaluating one representative
    of the same (residue, floor(x/m)-n) pair at the fixed threshold.
    """
    assert C.contains(x,n) and x//C.m>=C.threshold
    ell,r=divmod(x,C.m); d=ell-n
    if d<=1-C.jmax: return n+1
    if d>=C.H+1:
        if offsets is None: offsets=horizontal_offsets(C)
        return ell+offsets[r]
    k=max(C.threshold,d+1)
    return ell + omega(C,k*C.m+r,k-d)-k
