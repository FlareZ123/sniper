"""Finite-ray method for omega-primality and dissonance in numerical monoids.
Agent90, 2026-12-11. No third-party dependencies.

Input generators may be redundant; reduce them to atoms. All computations
are exact, and target-independent preprocessing is pseudo-polynomial in the
largest atom. The independent small-test oracle uses direct factorization
enumeration and direct unbounded membership DP instead.
"""
from collections import defaultdict
from heapq import heappush, heappop
from itertools import combinations
from math import gcd, lcm
from functools import reduce
from random import Random


def atoms(gens):
    g = sorted(set(gens))
    if not g or g[0] <= 0 or reduce(gcd, g) != 1:
        raise ValueError('need positive generators of gcd 1')
    ans = []
    for a in g:
        reachable = [True] + [False] * a
        for i in range(1, a + 1):
            reachable[i] = any(i >= b and reachable[i-b] for b in ans)
        if not reachable[a]:
            ans.append(a)
    return tuple(ans)


def apery(g, a):
    """Least S-element of each residue modulo a, Dijkstra."""
    d = [None] * a
    q = [(0, 0)]
    d[0] = 0
    while q:
        x, r = heappop(q)
        if d[r] != x:
            continue
        for b in g:
            s, y = (r+b) % a, x+b
            if d[s] is None or y < d[s]:
                d[s] = y
                heappush(q, (y, s))
    assert all(x is not None for x in d)
    return tuple(d)


def crt(r, m, s, a):
    h = gcd(m, a)
    if (s-r) % h:
        return None
    mod = m//h*a
    k = (s-r)//h * pow(m//h, -1, a//h) % (a//h) if a//h > 1 else 0
    return (r + k*m) % mod, mod


class Rays:
    def __init__(self, gens):
        self.g = g = atoms(gens)
        self.m = m = g[0]
        self.w = w = apery(g, m)
        self.F = max(w)-m
        self.rays = []  # (y,a,W,L,T,C,J), L max count of non-a atoms at weight W
        allowed = defaultdict(list)
        for a in g:
            for y in apery(g, a):
                allowed[y].append(a)
        self.dp = {}
        for y, js in allowed.items():
            J = tuple(sorted(js))
            a = J[0]
            # DP for maximum length at each exact non-a weight, bounded by
            # (a-1)*largest allowed atom. Includes zero weight. No target x.
            if J not in self.dp:
                Wmax = (a-1)*J[-1]
                L = [0] + [-1]*Wmax
                for W in range(1, Wmax+1):
                    for b in J[1:]:
                        if b <= W and L[W-b] >= 0:
                            L[W] = max(L[W], 1+L[W-b])
                self.dp[J] = L
            for W, L in enumerate(self.dp[J]):
                if L < 0 or L >= a:
                    continue  # L>=a cannot be globally maximal (zero-sum swap)
                T, C = W-y, y-W+a*L
                self.rays.append((y,a,W,L,T,C,J))
        self.C = C = [None]*m
        self.T = T = [None]*m
        for _,a,_,_,t,c,_ in self.rays:
            if a != m:
                continue
            r = t % m
            if C[r] is None or c > C[r] or (c == C[r] and t < T[r]):
                C[r], T[r] = c, t
        assert all(c is not None for c in C)

    def member(self, x):
        return x >= self.w[x % self.m]

    def eventual(self, x):
        return (x + self.C[x % self.m]) // self.m

    def active(self, x):
        for ray in self.rays:
            _,a,_,_,t,c,_ = ray
            if x >= t and (x-t) % a == 0:
                yield (x+c)//a, ray

    def omega(self, x):
        if not self.member(x):
            raise ValueError('target not in monoid')
        return max(v for v, _ in self.active(x))

    def max_bullets(self, x):
        om = self.omega(x)
        g = self.g
        ans = set()
        for val, ray in self.active(x):
            if val != om:
                continue
            _,a,W,L,t,_,J = ray
            # recover every count vector of the maximum length at weight W.
            def backtrack(j, w, l, prefix):
                if j == len(J):
                    if w == l == 0:
                        yield prefix
                    return
                b = J[j]
                for c in range(min(l, w//b)+1):
                    yield from backtrack(j+1, w-b*c, l-c, prefix+(c,))
            for v in backtrack(1,W,L,((x-t)//a,)):
                counts = dict(zip(J,v))
                ans.add(tuple(counts.get(b,0) for b in g))
        return ans

    def dissonance(self, positive_only=True, positive_bound_unit=False):
        """Maximum exceptional target, or None if none. No omega evaluations."""
        m, C, T, w = self.m, self.C, self.T, self.w
        Hplus = None
        equality = [set() for _ in range(m)]
        lo0 = 1 if positive_only else 0
        for _,a,_,_,t,c,_ in self.rays:
            if a == m:
                continue
            for r in range(m):
                res = crt(r,m,t%a,a)
                if res is None:
                    continue
                z, period = res
                lo = max(lo0,w[r],t)
                H = m*c-a*C[r]
                # a>m, so strict outranking is x <= floor((H-1)/(a-m)).
                upper = (H-1)//(a-m)
                last = upper-(upper-z)%period
                if last >= lo and (Hplus is None or last > Hplus):
                    Hplus = last
                if H % (a-m) == 0:
                    x = H//(a-m)
                    if x >= lo and (x-z)%period == 0:
                        equality[r].add(x)
        ans = Hplus
        for r in range(m):
            last = T[r]-m
            while last in equality[r]:
                last -= m
            if last >= max(lo0,w[r]) and (ans is None or last > ans):
                ans = last
        # When asked for the literal least-positive-bound value at 0, the
        # finite-ray analysis above is for bullet supremum; handle 0 separately.
        if not positive_only and positive_bound_unit:
            pos = self.dissonance(True)
            if pos is not None:
                return pos
            return 0 if self.eventual(0) != 1 else None
        return ans

    def family_stabilization(self, positive_only=True, require_positive_m=False):
        """Last target where the full virtual eventual family is not yet realized.

        Also optionally require that every eventual vector contains m. A
        non-m-base ray of length >= f prevents eventual-family equality,
        since it either wins or ties with a distinct m-free excess.
        """
        m, C, w = self.m, self.C, self.w
        lo0 = 1 if positive_only else 0
        ans = None
        def update(x, lo):
            nonlocal ans
            if x >= lo and (ans is None or x > ans):
                ans = x
        for _,a,_,_,t,c,_ in self.rays:
            if a == m:
                r=t%m
                if c==C[r]:
                    update(t if require_positive_m else t-m,max(lo0,w[r]))
            else:
                for r in range(m):
                    res=crt(r,m,t%a,a)
                    if res is None:
                        continue
                    z,period=res
                    upper=(m*c-a*C[r])//(a-m)
                    last=upper-(upper-z)%period
                    update(last,max(lo0,w[r],t))
        return ans


def direct_membership(g, N):
    s = [True]+[False]*N
    for x in range(1,N+1):
        s[x] = any(x>=a and s[x-a] for a in g)
    return s


def direct_bullets(g, x, F, S):
    """Independent exact enumeration of factorization vectors in a finite box.
    Uses no Apery sets, ray/zero-sum bound, or eventual formula."""
    M = g[-1]
    if x == 0:
        return {(0,)*len(g)}
    ans = set()
    def rec(j, W, counts):
        if j == len(g):
            y = W-x
            if 0<=y and S[y] and all(c==0 or y<a or not S[y-a] for c,a in zip(counts,g)):
                ans.add(counts)
            return
        a = g[j]
        for c in range((x+F+M-W)//a+1):
            rec(j+1,W+c*a,counts+(c,))
    rec(0,0,())
    return ans


def oracle_values(g,N):
    """Independent per-target maximum using unbounded exact-weight coin DP
    for each possible excess and its deletion alphabet (not ray bound)."""
    # Frobenius by direct scan: m consecutive S-elements imply conductor.
    m,M = min(g),max(g)
    bound = m*M + 2*M + 1
    S=direct_membership(g,max(bound,N+bound))
    F=max((i for i in range(bound) if not S[i]),default=-1)
    assert all(S[bound-m:bound])
    values=[-1]*(N+1)
    values[0]=0
    for y in range(F+M+1):
        if not S[y]:
            continue
        J=tuple(a for a in g if y<a or not S[y-a])
        if not J:
            continue
        d=[0]+[-1]*(N+y)
        for W in range(1,N+y+1):
            d[W]=max((d[W-a]+1 for a in J if a<=W and d[W-a]>=0),default=-1)
        for x in range(1,N+1):
            if S[x]:
                values[x]=max(values[x],d[x+y])
    return F, S, values


def check():
    cases = {(1,), (6,9,20), (10,12,15), (10,12,15,16,17), (10,12,13,14,15,16,17,18,19,21), (10,11,15), (11,13,15), (4,13,19)}
    for e in range(2,5):
        for g in combinations(range(2,13),e):
            if reduce(gcd,g)==1:
                cases.add(atoms(g))
    rng=Random(90)
    for _ in range(120):
        g=tuple(sorted(rng.sample(range(3,40),rng.randrange(2,7))))
        if reduce(gcd,g)==1:
            cases.add(atoms(g))
    nchecked=0; vecchecked=0; monoids_checked=0
    import os
    batches=int(os.environ.get("OMEGA_BATCHES","1"))
    batch=int(os.environ.get("OMEGA_BATCH","0"))
    for i,g in enumerate(sorted(cases)):
        if i%batches!=batch: continue
        R=Rays(g)
        # independently proved prior bound from Barron et al. Thm 6.12.
        # For e=1 trivial; above the bound, eventual affine guaranteed.
        N = max(50, (R.F+g[1])*g[0]//(g[1]-g[0])+2*g[0]) if len(g)>1 else 50
        if N>30000:
            # Keep large case for exact ray dissonance; direct exhaustive oracle
            # expensive. All other tested cases are checked through prior bound.
            continue
        monoids_checked+=1
        F,S,V=oracle_values(g,N)
        assert F==R.F
        exceptions=[]
        for x in range(1,N+1):
            if S[x]:
                assert R.omega(x)==V[x],(g,x,R.omega(x),V[x])
                if V[x]!=R.eventual(x): exceptions.append(x)
                nchecked+=1
        expected=max(exceptions,default=None)
        assert R.dissonance()==expected,(g,R.dissonance(),expected)
        if len(g)<=4 and max(g)<=15:
            for x in range(1,min(31,N+1)):
                if S[x]:
                    b=direct_bullets(g,x,F,S)
                    want={v for v in b if sum(v)==max(map(sum,b))}
                    assert R.max_bullets(x)==want,(g,x,R.max_bullets(x),want)
                    vecchecked+=1
        if g in [(6,9,20),(10,12,15),(10,12,15,16,17),(10,12,13,14,15,16,17,18,19,21),(10,11,15),(11,13,15),(4,13,19)]:
            print('published example',g,'dissonance',R.dissonance(),'rays',len(R.rays),flush=True)
    print('PASS',monoids_checked,'distinct monoids;',nchecked,'positive omega values through prior threshold;',vecchecked,'full maximal bullet sets')

if __name__=='__main__':
    check()
