#!/usr/bin/env python3
"""Independent exact finite checks of Agent6's critical vertex-uncover proof.
Python standard library; no simulation used for the exact counts.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product, permutations, combinations
from math import factorial, prod, isclose, exp, sqrt, pi


def tree_from_prufer(n, p):
    g = [set() for _ in range(n)]
    deg = [1] * n
    for a in p: deg[a] += 1
    for a in p:
        v = next(i for i,d in enumerate(deg) if d == 1)
        g[v].add(a); g[a].add(v)
        deg[v] -= 1; deg[a] -= 1
    a,b = [i for i,d in enumerate(deg) if d==1]
    g[a].add(b); g[b].add(a)
    return g


def path(g, a, b):
    q = [(a, -1, (a,))]
    while q:
        v,p,pa = q.pop()
        if v == b: return pa
        q.extend((u,v,pa+(u,)) for u in g[v] if u != p)
    raise AssertionError('not connected')


def component(g, r, removed):
    if r in removed: return frozenset()
    seen={r}; stack=[r]
    while stack:
        v=stack.pop()
        for u in g[v]-removed-seen:
            seen.add(u); stack.append(u)
    return frozenset(seen)


def reduced(g,r):
    """Canonical length signature: split of marked labels per reduced edge."""
    used=set()
    for i in range(1,r):
        pa=path(g,0,i)
        used.update(tuple(sorted((a,b))) for a,b in zip(pa,pa[1:]))
    h=[set() for _ in g]
    for a,b in used: h[a].add(b); h[b].add(a)
    if any(len(h[i])!=1 for i in range(r)): return None
    if any(len(h[i]) not in (0,2,3) for i in range(r,len(g))): return None
    edge_splits=Counter()
    for a,b in used:
        seen={a}; stack=[a]
        while stack:
            v=stack.pop()
            for u in h[v]-seen:
                if (v==a and u==b) or (v==b and u==a): continue
                seen.add(u); stack.append(u)
        mask=sum(1<<i for i in range(r) if i in seen)
        edge_splits[min(mask,((1<<r)-1)^mask)]+=1
    assert len(edge_splits)==2*r-3
    return tuple(sorted(edge_splits.items()))


def double_fact(n): return prod(range(n,0,-2))


def check_reduced():
    cases=0; shapes=0; enumerated=0
    for n in range(2,8):
        counts=[Counter() for r in range(n+1)]
        for p in product(range(n),repeat=n-2):
            g=tree_from_prufer(n,p); enumerated+=1
            for r in range(2,min(n,4)+1):
                sig=reduced(g,r)
                if sig is not None: counts[r][sig]+=1
        for r in range(2,min(n,4)+1):
            groups=defaultdict(set)
            for sig,actual in counts[r].items():
                L=sum(l for _,l in sig)
                count=Fraction(factorial(n-r),factorial(n-L-1))*(L+1)*Fraction(n)**(n-L-2)
                assert actual==count,(n,r,sig,actual,count)
                groups[tuple(m for m,_ in sig)].add(tuple(l for _,l in sig))
                cases+=1
            k=2*r-3
            if k<=n-1:
                assert len(groups)==double_fact(2*r-5)
                # Number of positive k-tuples with sum at most n-1 = choose(n-1,k).
                from math import comb
                assert all(len(ls)==comb(n-1,k) for ls in groups.values())
                shapes+=len(groups)
    print('reduced signatures',cases,'binary shapes',shapes,'Pruefer trees enumerated',enumerated)


def formula(n, deadlines):
    z=Fraction(1)
    for j,d in enumerate(sorted(deadlines,reverse=True),1):
        z*=Fraction(max(0,n-j-d),n-j)
    return z


def check_deadlines():
    # Literal connectivity against all permutations of the nonroot labels.
    cases=orders=0
    for n in range(2,6):
        for p in product(range(n),repeat=n-2):
            g=tree_from_prufer(n,p)
            for a,b in combinations(range(n),2):
                if a==0: continue
                pa=set(path(g,0,a))-{0}; pb=set(path(g,0,b))-{0}
                actual=Counter()
                for order in permutations(range(1,n)):
                    ra=next(j for j,v in enumerate(order,1) if v in pa)
                    rb=next(j for j,v in enumerate(order,1) if v in pb)
                    # Joint survival at both integer deletion counts.
                    for d in range(ra):
                        for e in range(rb): actual[d,e]+=1
                    orders+=1
                for d,e in product(range(n),repeat=2):
                    ds=[max(d if v in pa else 0,e if v in pb else 0) for v in pa|pb]
                    assert Fraction(actual[d,e],factorial(n-1))==formula(n,ds),(n,pa,pb,d,e)
                    cases+=1
    print('exact multi-deadline cases',cases,'deletion permutations',orders)


def tree_signature(g, ss):
    return tuple((v,u) for v in sorted(ss) for u in sorted(g[v]&ss) if v<u)


def check_conditional_uniformity():
    # Fix deterministic deletion order 1,2,... (exchangeability). Condition
    # on the full sequence of observed root-component vertex sets through d.
    # The internal trees must occur with equal multiplicity for each history.
    cases=histories=0
    for n in range(2,8):
        counts=defaultdict(Counter)
        for p in product(range(n),repeat=n-2):
            g=tree_from_prufer(n,p); hist=[]
            for d in range(n):
                ss=component(g,0,set(range(1,d+1)))
                hist.append(ss)
                counts[tuple(hist)][tree_signature(g,ss)]+=1
        for hist,c in counts.items():
            m=len(hist[-1]); expected=m**(m-2) if m>=2 else 1
            assert len(c)==expected,(n,hist,len(c),expected)
            assert len(set(c.values()))==1,(n,hist,c)
            histories+=1; cases+=len(c)
    print('conditional histories',histories,'conditional internal trees',cases)


def check_integrals():
    # Exact shape-count normalization via gamma integral at odd integer powers.
    for r in range(2,50):
        k=2*r-3
        assert Fraction(double_fact(2*r-5)*2**(r-2)*factorial(r-2),factorial(k-1))==1
    # Numerical consistency of the already-known one-time tagged law and
    # the mixed-moment integral for m=1, using independent trapezoidal sums.
    # Bounds are diagnostic only; the mathematical proof is analytic.
    delta=0.0005
    for c in (0.0,0.1,0.5,1.0,2.0,5.0):
        ray=sum((j*delta)*exp(-(j*delta)**2/2-c*j*delta)*delta for j in range(1,24001))
        norm=sum(2/sqrt(2*pi)*exp(-(j*delta)**2/2)*((j*delta)**2/((j*delta)**2+c*c) if c else 1)*delta for j in range(1,24001))
        if c==0: norm+=delta/sqrt(2*pi)
        assert abs(ray-norm)<1e-6,(c,ray,norm)
    print('normalization 48 shapes counts, six independent single-time integral checks')


if __name__=='__main__':
    check_reduced(); check_deadlines(); check_conditional_uniformity(); check_integrals(); print('PASS')
