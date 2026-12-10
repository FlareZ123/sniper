"""Exact gap spectrum for rational translations of the middle-thirds Cantor set.
No external dependencies. State j represents (q*K-j) intersect [0,1].
The two exceptional states -1 and q are {1} and {0}.
"""
from collections import Counter, deque
from fractions import Fraction as F
from functools import lru_cache
from math import gcd


class CantorMultiplier:
    def __init__(self, q, starts=None):
        assert isinstance(q, int) and q >= 1
        self.q = q
        states = set(range(-1, q+1))
        raw = {j: tuple(frozenset(v for b in (0, 2)
                                  if (v := 3*j+d-q*b) in states)
                         for d in range(3)) for j in states}
        # The largest subgraph in which each vertex has an outgoing edge.
        viable = states
        while True:
            new = {j for j in viable if any(t & viable for t in raw[j])}
            if new == viable:
                break
            viable = new
        self.viable = frozenset(viable)
        self.raw = {j: tuple(t & viable for t in raw[j]) for j in viable}
        if starts is None:
            starts = [range(q)]
        self.starts = [frozenset(s) & self.viable for s in starts]
        self.states, self.trans = [], {}
        pending = deque(dict.fromkeys(s for s in self.starts if s))
        seen = set(pending)
        while pending:
            s = pending.popleft()
            self.states.append(s)
            row = tuple(frozenset().union(*(self.raw[j][d] for j in s))
                        for d in range(3))
            self.trans[s] = row
            for child in row:
                if child and child not in seen:
                    seen.add(child)
                    pending.append(child)
        self.bounds = {s: (self.endpoint(s, False), self.endpoint(s, True))
                       for s in self.states}
        self.gaps = {}
        for s, row in self.trans.items():
            children = [(d,t) for d,t in enumerate(row) if t]
            g = [(F(e-d)+self.bounds[u][0]-self.bounds[t][1])/3
                 for (d,t),(e,u) in zip(children, children[1:])]
            assert all(x >= 0 for x in g)
            self.gaps[s] = tuple(x for x in g if x)

    def endpoint(self, s, upper):
        digits, seen = [], {}
        while s not in seen:
            seen[s] = len(digits)
            row = self.trans[s]
            d = (max if upper else min)(i for i,t in enumerate(row) if t)
            digits.append(d)
            s = row[d]
        k, n = seen[s], len(digits)
        prefix = sum((F(d,3**(i+1)) for i,d in enumerate(digits[:k])), F(0))
        cycle = sum((F(d,3**(i+1)) for i,d in enumerate(digits[k:])), F(0))
        return prefix + cycle * F(1,3**k) / (1-F(1,3**(n-k)))

    def largest_gap(self, root):
        if not root:
            return F(0)
        todo = deque([(root,0)])
        seen = {root}
        ans = F(0)
        while todo:
            s, depth = todo.popleft()
            ans = max(ans, max(self.gaps[s], default=F(0))/3**depth)
            for t in self.trans[s]:
                if t and t not in seen:
                    seen.add(t)
                    todo.append((t,depth+1))
        return ans

    def gap_counts(self, root, threshold, strict=False):
        """All internal gap lengths >= threshold (or > with strict=True)."""
        threshold = F(threshold)
        assert threshold > 0
        ans, level, scale = Counter(), Counter({root: 1}) if root else Counter(), F(1)
        cmp = (lambda a,b:a>b) if strict else (lambda a,b:a>=b)
        while level and cmp(scale,threshold):
            nxt = Counter()
            for s,m in level.items():
                for g in self.gaps[s]:
                    if cmp(g*scale,threshold):
                        ans[g*scale] += m
                for t in self.trans[s]:
                    if t:
                        nxt[t] += m
            level, scale = nxt, scale/3
        return ans

    def sccs(self):
        """Iterative Kosaraju, source SCCs first."""
        finish, seen = [], set()
        for root in self.states:
            if root in seen:
                continue
            seen.add(root)
            stack = [(root, iter(self.trans[root]))]
            while stack:
                s,it = stack[-1]
                t = next(it,None)
                if t is None:
                    finish.append(s); stack.pop()
                elif t and t not in seen:
                    seen.add(t); stack.append((t,iter(self.trans[t])))
        reverse = {s:[] for s in self.states}
        for s,row in self.trans.items():
            for t in row:
                if t: reverse[t].append(s)
        seen, comps = set(), []
        for root in reversed(finish):
            if root in seen: continue
            c, stack = [], [root]
            seen.add(root)
            while stack:
                s = stack.pop(); c.append(s)
                for t in reverse[s]:
                    if t not in seen:
                        seen.add(t); stack.append(t)
            comps.append(c)
        return comps

    @staticmethod
    def solve(A, b):
        """Exact Gaussian elimination; each A is one SCC's strictly dominant system."""
        n = len(b)
        for i in range(n):
            assert A[i][i] != 0
            for j in range(i+1,n):
                if A[j][i]:
                    c = A[j][i]/A[i][i]
                    for k in range(i+1,n):
                        A[j][k] -= c*A[i][k]
                    b[j] -= c*b[i]
                    A[j][i] = F(0)
        ans = [F(0)]*n
        for i in range(n-1,-1,-1):
            ans[i] = (b[i]-sum((A[i][j]*ans[j] for j in range(i+1,n)),F(0)))/A[i][i]
        return ans

    @lru_cache(None)
    def moments(self, n):
        """All exact sums of L**n for internal gaps; integer n>=1.
        n=1 uses zero Lebesgue measure instead of a potentially singular system.
        """
        assert isinstance(n,int) and n>=1
        if n==1:
            return {s:hi-lo for s,(lo,hi) in self.bounds.items()}
        denom = 3**n
        out = {}
        for comp in reversed(self.sccs()):
            pos = {s:i for i,s in enumerate(comp)}
            k = len(comp)
            A = [[F(int(i==j)*denom) for j in range(k)] for i in range(k)]
            b = [denom*sum((g**n for g in self.gaps[s]),F(0)) for s in comp]
            for i,s in enumerate(comp):
                for t in self.trans[s]:
                    if not t: continue
                    if t in pos: A[i][pos[t]] -= 1
                    else: b[i] += out[t]
            out.update(zip(comp,self.solve(A,b)))
        return out

    def positive_part_moment(self, root, n, drift=F(0)):
        """Exact sum of (L-drift)_+**n; n>=1 integer, drift>=0 rational."""
        drift=F(drift)
        assert drift >= 0 and n>=1 and isinstance(n,int)
        if not root: return F(0)
        if not drift: return self.moments(n)[root]
        return sum((m*(g-drift)**n for g,m in self.gap_counts(root,drift,strict=True).items()),F(0))


def rational_orbit_moment(p,q,N,s,drift=F(0)):
    """Integral of distance**s to K + {j*p/q:0<=j<N} + [0,drift] on R/Z.
    Integer s>=1, N>=1, rational drift>=0. Fraction result.
    """
    assert q>0 and N>=1 and isinstance(s,int) and s>=1 and drift>=0
    d=gcd(p,q); p//=d; q//=d
    # For q coordinates a=0,...,q-1, local t in [0,1],
    # q*(K+offset) mod q intersects [a,a+1] in P_j for j=(a-offset) mod q.
    # Include j=-1,q if the corresponding residue is present (boundary copies).
    offsets = {j*p%q for j in range(min(q,N))}
    starts=[]
    for a in range(q):
        S={(a-o)%q for o in offsets}
        if q-1 in S: S.add(-1)
        if 0 in S: S.add(q)
        starts.append(S)
    machine=CantorMultiplier(q,starts)
    drift=F(drift)*q
    nonempty=[(a,t) for a,t in enumerate(machine.starts) if t]
    n=s+1
    total=sum((machine.positive_part_moment(t,n,drift) for a,t in nonempty),F(0))
    for (a,t),(b,u) in zip(nonempty, nonempty[1:]+[(nonempty[0][0]+q,nonempty[0][1])]):
        gap=F(b-a)+machine.bounds[u][0]-machine.bounds[t][1]
        assert gap>=0
        total+=max(F(0),gap-drift)**n
    return total/F((2**s)*n*q**n)


def balanced_digits(a,q):
    """Period of balanced ternary digits of a/(2q), 0<|a|<q, gcd(q,3)=1."""
    assert 0<abs(a)<q and gcd(q,3)==1
    mod=2*q
    r=a
    out=[]
    while True:
        t=3*r
        e=(t+q)//mod
        # half-integer ties impossible under hypotheses
        assert e in (-1,0,1) and (t+q)%mod!=0
        out.append(e)
        r=t-e*mod
        if r==a: return tuple(out)


def intersection_dimension_ratio(q):
    assert q>=2 and gcd(q,3)==1
    return max(F(ds.count(0),len(ds)) for a in range(1,q)
               for ds in [balanced_digits(a,q)])


if __name__=='__main__':
    for q in range(1,41):
        if q%3==0: continue
        m=CantorMultiplier(q)
        root=m.starts[0]
        G=m.largest_gap(root)
        v=m.moments(2)[root]/4
        print(q,len(m.states),max(map(len,m.sccs())),G,v, float(q*v),
              intersection_dimension_ratio(q) if q>1 else '-')
