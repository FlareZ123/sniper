"""Exact diagnostics for shallow branch reconstruction (no dependencies)."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb
import random


def sides(p, groups):
    n = len(p); full = (1 << n) - 1
    small = [(1 << i, x) for i, x in enumerate(p)]
    small += [(sum(1 << i for i in B), w) for B, w in groups]
    return small + [(full ^ B, w) for B, w in small]


def sum_inside(S, E):
    return sum(w for T, w in E if T & ~S == 0)


def diagonal(E, a, k):
    return sum(w * sum_inside(S, E)**k for S, w in E if S.bit_count() == a)


def omission_moment(p, groups, a, h, r=0, baseline=False):
    # C(n,a) times E[D_1^r D_a^h], directly from uniform a-subsets.
    E = sides(p, [(B, w) for B, w in groups if not baseline or len(B) < a])
    n = len(p); total = F(0)
    for B in combinations(range(n), a):
        S = sum(1 << i for i in B)
        total += F(sum(p[i]**r for i in B), a) * sum_inside(S, E)**h
    return total


def delta(p, groups, a, h, r=0):
    return omission_moment(p, groups, a, h, r) - omission_moment(p, groups, a, h, r, True)


def moments_of_measure(C, maxk):
    return [sum(v*x**k for x, v in C.items()) for k in range(maxk+1)]


def lagrange(x, support):
    # Coefficients in increasing degree; 1 at x and 0 elsewhere.
    c = [F(1)]
    for y in support:
        if y == x: continue
        d = [F(0)] * (len(c)+1)
        for k, v in enumerate(c):
            d[k] -= y*v/(x-y)
            d[k+1] += v/(x-y)
        c = d
    return c


def recover_atoms(support, mom):
    return {x:sum(v*mom[k] for k,v in enumerate(lagrange(x,support))) for x in support}


def peel(mu, nu, eta, profiles):
    mu, nu, eta = dict(mu), dict(nu), dict(eta)
    profiles = {x:list(row) for x,row in profiles.items()}
    out = []
    while any(mu.values()) or any(nu.values()):
        cand = [x for x in mu.keys() | nu.keys()
                if (mu.get(x,0)>0 and nu.get(x,0)==0 and eta[x]==-1)
                or (nu.get(x,0)>0 and mu.get(x,0)==0 and eta[x]==1)]
        if not cand: return out, False
        x = min(cand)
        if eta[x] == -1:
            s, w = x, mu[x]; t = s+w; pr = [-v for v in profiles[x]]
        else:
            t, w = x, nu[x]; s = t-w; pr = list(profiles[x])
        assert w > 0 and mu.get(s,0)>=w and nu.get(t,0)>=w
        out.append((s,w,tuple(pr)))
        mu[s] -= w; nu[t] -= w; eta[s] += 1; eta[t] -= 1
        for k,v in enumerate(pr):
            profiles[s][k] += v; profiles[t][k] -= v
    assert not any(eta.values()) and not any(v for p in profiles.values() for v in p)
    return out, True


def forest(edges):
    parent = {}
    def root(x):
        parent.setdefault(x,x)
        while parent[x] != x: x = parent[x]
        return x
    for s,t in edges:
        x,y = root(s),root(t)
        if x == y: return False
        parent[x] = y
    return True


def check(p, groups):
    n=len(p); E=sides(p,groups); M=sum(p)+sum(w for _,w in groups)
    classes=sorted({len(B) for B,w in groups}); checks=0; forests=0
    for a in classes:
        G=[(B,w) for B,w in groups if len(B)==a]
        L=sum(w for B,w in G); Q=sum(w*w for B,w in G)
        U=diagonal(E,a,2); V1=diagonal(E,n-a,1); V2=diagonal(E,n-a,2)
        A=V2-2*M*V1+M*M*L
        D=delta(p,groups,a,3)
        C=3*U+3*A-2*D
        assert C==sum(w**3 for B,w in G)
        assert (Q*Q==L*C)==(len({w for B,w in G})==1)
        mu=Counter(); nu=Counter(); edges=[]; want=[]
        for B,w in G:
            s=sum(p[i] for i in B); t=s+w
            mu[s]+=w; nu[t]+=w; edges.append((s,t))
            want.append((s,w,tuple(F(sum(p[i]**r for i in B),a) for r in range(a+1))))
        # Direct diagonal profiles determine the weighted endpoint moments.
        for k in range(2*len(G)):
            assert diagonal(E,a,k)==sum(w*x**k for x,w in nu.items())
            assert diagonal(E,n-a,k)==sum(w*(M-x)**k for x,w in mu.items())
        support=sorted(mu.keys()|nu.keys())
        if forest(edges):
            # Exact signed-prefix moments from direct omission averages.
            profiles={x:[] for x in support}
            for r in range(a+1):
                mm=[F(0)]+[delta(p,groups,a,h,r) for h in range(1,len(support))]
                for x,v in recover_atoms(support,mm).items(): profiles[x].append(v)
            eta={x:row[0] for x,row in profiles.items()}
            out,ok=peel(mu,nu,eta,profiles)
            assert ok and sorted(out)==sorted(want)
            forests+=1
        # When weights are equal, conditional total shift recovers moments
        # of every prefix polynomial. Here use exact pendant characteristic
        # polynomial evaluations, including powers, via direct permutations.
        if len({w for _,w in G})==1:
            w=G[0][1]
            for z in (-2,0,9):
                expected=sum(prod(z-p[i] for i in B) for B,_ in G)
                # E[prod(z-X_j)|B] where X_j are the prefix increments.
                # Verify the triangular shift extraction by direct expansion.
                direct=0
                for B,_ in G:
                    for order in permutations(B):
                        prefix=prod(z-p[i] for i in order[:-1]); s=sum(p[i] for i in B)
                        # Shift of a quadratic recovers the first total moment,
                        # shift of a linear term recovers constant moment.
                        f=F((s+w)**2-s*s-w*w,2*w)-sum(p[i] for i in order[:-1])
                        direct+=prefix*(z-f)/factorial(a)
                assert direct==expected
        checks+=1
    return checks, forests


def prod(xs):
    t=1
    for x in xs:
        t*=x
    return t


def factorial(n):
    return prod(range(1,n+1))


def special_cherry(p, groups):
    n=len(p); E=sides(p,groups); M=sum(p)+sum(w for B,w in groups)
    assert all(len(B)==2 for B,w in groups)
    assert len(groups)*2==n
    starts=[sum(p[i] for i in B) for B,w in groups]
    assert len(set(starts))==len(starts)
    # Profile u_1=...=u_r=1, u_(r+1)=...=u_(r+k+1)=n-2.
    # Enumerate first repeated singleton and subsequent side; last k sides
    # can be any contained sides. Directly test the complement-incidence identity.
    for r in (1,2):
        P=sum(x**r for x in p)
        mm=[]
        for k in range(len(groups)):
            direct=0
            for i,x in enumerate(p):
                for T,w in E:
                    U=T|(1<<i)
                    if U.bit_count()==n-2:
                        direct+=x**r*w*sum_inside(U,E)**k
            v=diagonal(E,n-2,k)
            mm.append(P*v-direct)
        support=sorted(M-s for s in starts)
        atoms=recover_atoms(support,mm)
        assert atoms=={M-s:w*sum(p[i]**r for i in B)
                       for (B,w),s in zip(groups,starts)}


if __name__=='__main__':
    rng=random.Random(20261203); checks=forests=0
    # Multiple sizes, arbitrary free pendants, repeated and unequal weights,
    # overlapping endpoint supports, and a literal three-edge cycle.
    fixtures=[([1,2,1,3,2,2,4,1], [((0,1),2),((2,3),3),((4,5),2)]),
              ([1,1,2,2,1,2,1,1], [((0,1),1),((2,3),2),((4,5),1)]),
              ([1,1,1,2,2,2,4], [((0,1),2),((2,3),1),((4,5),1)]),
              ([1,1,1,2,1,1,3,2,2], [((0,1),1),((2,3),2),((4,5),3)]),
              ([1,2,1,2,3,3,4,1,2,2], [((0,1),2),((2,3),2),((4,5,6),4)])]
    for _ in range(72):
        sizes=rng.choice([(2,2,2),(2,3),(2,2,3),(3,3),(2,2,2,2),(3,4)])
        n=max(sum(sizes),2*max(sizes)+1)+rng.randrange(2)
        p=[rng.randrange(1,6) for _ in range(n)]; off=0; gs=[]
        common={a:rng.randrange(1,7) for a in sizes}
        use_common=rng.randrange(2)
        for a in sizes:
            gs.append((tuple(range(off,off+a)),common[a] if use_common else rng.randrange(1,7)));off+=a
        fixtures.append((p,gs))
    for p,g in fixtures:
        c,f=check(p,g); checks+=c; forests+=f
    for q in range(3,9):
        p=[i+1 for i in range(2*q)]; g=[((2*i,2*i+1),i+2) for i in range(q)]
        special_cherry(p,g)
    print(f'PASS {checks} exact class/weight tests; {forests} forest reconstructions; 6 saturated cherry complement tests')
