"""Exact residue-ray characterization of numerical-monoid omega dissonance.

No omega-value sweep is used by solve(). The test oracle intentionally uses a
separate literal coin-membership and maximum-length dynamic program.
"""
from dataclasses import dataclass
from heapq import heappop, heappush
from math import gcd
from functools import reduce
from random import Random


def apery(gens, a):
    ds = [None] * a
    ds[0] = 0
    heap = [(0, 0)]
    while heap:
        d, r = heappop(heap)
        if ds[r] != d:
            continue
        for g in gens:
            s, z = (r + g) % a, d + g
            if ds[s] is None or z < ds[s]:
                ds[s] = z
                heappush(heap, (z, s))
    assert all(v is not None for v in ds)
    return ds


def ceildiv(x, y):
    return -((-x) // y)


@dataclass(frozen=True)
class Ray:
    a: int
    y: int
    v: int
    ell: int

    @property
    def start(self):
        return self.v - self.y

    def at(self, x):
        diff = x - self.start
        return None if diff < 0 or diff % self.a else self.ell + diff // self.a


def max_lengths(gens, bound):
    best = [-1] * (bound + 1)
    best[0] = 0
    for v in range(1, bound + 1):
        for g in gens:
            if g <= v and best[v-g] >= 0:
                best[v] = max(best[v], best[v-g]+1)
    return best


def ray_table(gens):
    n, G = gens[0], gens[-1]
    aps = {g: apery(gens, g) for g in gens}
    membership = lambda x: x >= aps[n][x % n]
    assert all(not membership(g-h) for i, g in enumerate(gens) for h in gens[:i])
    # Ap(S;g) = {y in S: y-g not in S}; collect the finite allowed sets.
    allowed = {}
    for g, ap in aps.items():
        for y in ap:
            allowed.setdefault(y, []).append(g)
    rays = []
    cache = {}
    for y, H in sorted(allowed.items()):
        a, *others = sorted(H)
        key = tuple([a] + others)
        if key not in cache:
            # Include every reachable v up to the reduced-length bound.
            # Taking even longer non-minimum factorizations at the same v
            # is harmless: these too give actual bullets.
            cap = (a-1) * (max(others) if others else 0)
            cache[key] = [(v, l) for v, l in enumerate(max_lengths(others, cap)) if l >= 0]
        for v, l in cache[key]:
            rays.append(Ray(a, y, v, l))
    return aps[n], rays


def solve(gens):
    """Returns exact last discrepancy (None if absent), f intercepts, rays, and detail."""
    gens = tuple(sorted(set(gens)))
    assert min(gens)>0 and reduce(gcd, gens) == 1
    n = gens[0]
    ap, rays = ray_table(gens)
    h = [None] * n
    start = [None] * n
    for ray in rays:
        if ray.a != n:
            continue
        r = ray.start % n
        value = ray.ell - (ray.start-r)//n
        if h[r] is None or value > h[r]:
            h[r], start[r] = value, ray.start
        elif value == h[r]:
            start[r] = min(start[r], ray.start)
    assert all(x is not None for x in h)
    positive = None
    equal = [set() for _ in range(n)]
    for ray in rays:
        if ray.a == n:
            continue
        a, T, l = ray.a, ray.start, ray.ell
        D = a-n
        g = gcd(a,n)
        period = n//g
        inv = pow(a//g, -1, period) if period>1 else 0
        for r in range(n):
            if (r-T)%g:
                continue
            c0 = ((r-T)//g*inv)%period
            lower = max(0, ceildiv(ap[r]-T,a))
            C = n*l - T + r - n*h[r]
            # Strict overshoot iff D*c<C. Congruence c=c0 mod period.
            upper = (C-1)//D
            c = c0 + period*((upper-c0)//period)
            if c>=lower:
                x = T+a*c
                positive = x if positive is None else max(positive,x)
            # Any larger-step ray can equal f at at most one x.
            if C%D==0:
                c = C//D
                if c>=lower and c%period==c0:
                    equal[r].add(T+a*c)
    missing = None
    for r in range(n):
        x = start[r]-n
        # All earlier members in this residue have no optimal n-ray.
        # Skip only exact equalities from larger minimum generators.
        while x>=ap[r] and x in equal[r]:
            x-=n
        if x>=ap[r]:
            missing = x if missing is None else max(missing,x)
    candidates = [x for x in (positive, missing) if x is not None]
    return max(candidates) if candidates else None, h, rays, (positive, missing, start)


def ray_omega(rays,x):
    return max(v for ray in rays if (v:=ray.at(x)) is not None)


def literal_oracle(gens, max_x):
    """No Apéry or ray code: membership and exact length DP over all allowed y."""
    a,G = gens[0],gens[-1]
    # Find conductor by a consecutive run of a members.
    mem=[True]
    run=1
    while run<a:
        x=len(mem)
        yes=any(x>=g and mem[x-g] for g in gens)
        mem.append(yes)
        run=run+1 if yes else 0
    F=len(mem)-a-1
    cap=F+G
    while len(mem)<=max(max_x,cap):
        x=len(mem)
        mem.append(any(x>=g and mem[x-g] for g in gens))
    out=[-1]*(max_x+1)
    for y in range(cap+1):
        if not mem[y]:
            continue
        H=[g for g in gens if y<g or not mem[y-g]]
        if not H:
            continue
        lengths=max_lengths(H,max_x+y)
        for x in range(max_x+1):
            if mem[x]:
                out[x]=max(out[x],lengths[x+y])
    return out, F


def minimal(gens):
    G=[]
    for g in sorted(set(gens)):
        if not G or max_lengths(G,g)[g]<0:
            G.append(g)
    return G


def run_tests():
    samples=[[1],[6,9,20],[10,12,15],[10,12,15,16,17],[10,11,15],[11,13,15],
             [10,12,13,14,15,16,17,18,19,21],[4,13,19]]
    rng=Random(76)
    for _ in range(100):
        a=rng.randrange(2,13)
        raw=[a]+[rng.randrange(a+1,36) for _ in range(rng.randrange(1,7))]
        if reduce(gcd,raw)==1:
            samples.append(minimal(raw))
    for n in range(2,11):
        for d in range(1,6):
            if gcd(n,d)==1:
                for k in range(1,n):
                    samples.append([n+j*d for j in range(k+1)])
    checks=0
    for gens in samples:
        ans,h,rays,detail=solve(gens)
        a=gens[0]
        ap=apery(gens,a)
        F=max(ap)-a
        # Independent literature bound: eventual behavior above N0.
        upper=0 if a==1 else (a*(F+gens[1]))//(gens[1]-a)
        end=max(upper+2*a, max(ap)+2*a, 0)
        omega,F2=literal_oracle(gens,end)
        assert F2==F,(gens,F,F2)
        ray_values=[-1]*(end+1)
        for ray in rays:
            c=max(0,ceildiv(-ray.start,ray.a))
            for x in range(ray.start+c*ray.a,end+1,ray.a):
                ray_values[x]=max(ray_values[x],ray.ell+c)
                c+=1
        bad=[]
        for x,o in enumerate(omega):
            if o<0:
                continue
            f=x//a+h[x%a]
            assert o==ray_values[x],(gens,x,o,ray_values[x])
            if o!=f: bad.append(x)
            checks+=1
        assert ans==(max(bad) if bad else None),(gens,ans,bad[-10:])
        if len(gens)==2:
            d=gens[1]-a
            assert ans==a*(a*((a-2)//d)+a-1),(gens,ans)
        elif len(gens)>2 and len(set(gens[j+1]-gens[j] for j in range(len(gens)-1)))==1:
            k=len(gens)-1
            q=ceildiv(a-1,k)
            r=a-1-(q-1)*k
            assert ans==(a*(a-q) if r==1 else 0),(gens,ans)
    for gens in samples[:8]:
        ans,h,_,detail=solve(gens)
        print(gens, 'last=',ans,'positive/missing=',detail[:2], 'intercepts=',h)
    print('PASS',len(samples),'monoids;',checks,'literal target checks')

if __name__=='__main__':
    run_tests()
