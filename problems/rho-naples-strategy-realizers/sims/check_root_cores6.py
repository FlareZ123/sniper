#!/usr/bin/env python3
"""Exact diagnostics for A6 marked-root forest interpretation; Python stdlib only."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import comb, prod, factorial, exp
from fractions import Fraction


def cayley(d):
    return (d+1)**(d-1) if d else 1


def literal(n, b):
    counts = {0: 1}
    for i, t in enumerate(b):
        nxt = defaultdict(int)
        for occupied, num in counts.items():
            for a in range(n):
                order = list(range(a, max(-1, a-t-1), -1)) + list(range(a+1, n))
                for p in order:
                    if not (occupied >> p) & 1:
                        nxt[occupied | (1 << p)] += num
                        break
        counts = nxt
    return counts.get((1 << n)-1, 0)


def pool(n, rules):
    """Rule at label i is (defer allowed, factor(p,d))."""
    a = [1]
    for i, (defer, factor) in enumerate(rules, 1):
        z = [0]*(i+1)
        for j, v in enumerate(a):
            if not v:
                continue
            if defer:
                z[j+1] += v
            for d in range(j+1):
                z[j-d] += v*comb(j,d)*cayley(d)*factor(i-j,d)
        a = z
    return a[0]


def rules_for(n, b, marked=None, exact=False):
    marked = marked or {}
    result = []
    for i in range(1,n+1):
        if i in marked:
            t = marked[i]
            result.append((False, (lambda p,d,t=t: int(d==t)) if exact else (lambda p,d,t=t: int(d>=t))))
        else:
            u = b[i-1]
            result.append((True, lambda p,d,u=u: p+min(d,u)))
    return result


def coefficient(n, marked, b=None, exact=False):
    return pool(n, rules_for(n, b or [0]*n, marked, exact))


def mixed_literal(n, marked, b=None):
    roots = list(marked)
    ans = 0
    for bits in product([0,1],repeat=len(roots)):
        q = list(b or [0]*n)
        for i,bit in zip(roots,bits):
            q[i-1] = marked[i]-1+bit
        ans += (-1)**(len(roots)-sum(bits))*literal(n,q)
    return ans


def parent_census(n, marks):
    """Completely independent enumeration of literal rooted forests."""
    roots = {0,*marks}
    us = [v for v in range(1,n+1) if v not in roots]
    ans = Counter()
    for pars in product(*[[u for u in range(n+1) if u!=v] for v in us]):
        p = dict(zip(us,pars)); ds = Counter()
        for v in us:
            seen = set(); u = v; max_seen = v
            while u not in roots and u not in seen:
                seen.add(u); u = p[u]; max_seen = max(max_seen,u)
            if u not in roots:
                break
            if u and max_seen == u:
                ds[u] += 1
        else:
            ans[tuple(ds[r] for r in marks)] += 1
    return ans


def diagonal_minus_one(xs):
    # Product minus its derivative under a common shift.
    p,q=1,0
    for x in xs:
        p,q=p*x,q*x+p
    return p-q


def core_formula(n, marks, ds):
    """Exact core-set contraction; does not use pool recurrence."""
    sizes = [d+1 for d in ds]
    N=n+1
    def go(j,U):
        if j==len(marks):
            return diagonal_minus_one([N-sum(a for r,a in zip(marks,sizes) if r>v) for v in U])
        r,d = marks[j],ds[j]
        return cayley(d)*sum(go(j+1,U-set(S)) for S in combinations(sorted(v for v in U if v<r),d))
    return go(0,set(range(1,n+1))-set(marks))


def exact_slot_sweep(n, marks, ds):
    """Fixed-core sizes: O(n D) sweep, labelled slots, exact division."""
    sizes=dict(zip(marks,ds)); D=sum(ds); N=n+1
    if D>n-len(marks): return 0
    P=[1]+[0]*D; Q=[0]*(D+1); h=0
    for v in range(n,0,-1):
        if v in sizes:
            d=sizes[v]; h+=d+1
            P=([0]*d+P)[:D+1]; Q=([0]*d+Q)[:D+1]
        else:
            x=N-h
            R=[0]*(D+1); S=[0]*(D+1)
            for j in range(D+1):
                R[j]+=x*P[j]; S[j]+=x*Q[j]+P[j]
                if j:
                    R[j-1]+=j*P[j]; S[j-1]+=j*Q[j]
            P,Q=R,S
    count,rem=divmod((P[0]-Q[0])*prod(cayley(d) for d in ds),prod(factorial(d) for d in ds))
    assert rem==0
    return count


def marginal(n, marks, r, d):
    """Exact marginal count with all other marked roots unrestricted."""
    l=r-1-sum(s<r for s in marks); k=len(marks); N=n+1
    if not 0<=d<=l: return 0
    m=n-k-d; L=l-d; H=m-L
    return comb(l,d)*cayley(d)*diagonal_minus_one([N-d-1]*L+[N]*H)


def binary_weighted(n, forced, optional):
    """O(n(k+s)) binary allowance/mixed-difference sweep."""
    forced=set(forced); optional=set(optional)-forced; K=len(forced|optional); N=n+1
    P=[1]+[0]*K; Q=[0]*(K+1); hmax=0
    for v in range(n,0,-1):
        R=[0]*(K+1); S=[0]*(K+1)
        for h in range(hmax+1):
            if v not in forced:
                R[h]+=(N-h)*P[h]; S[h]+=(N-h)*Q[h]+P[h]
            if v in forced or v in optional:
                R[h]+=P[h]; S[h]+=Q[h]
                R[h+1]-=P[h]; S[h+1]-=Q[h]
        if v in forced or v in optional: hmax+=1
        P,Q=R,S
    return sum(P)-sum(Q)


def binary(n, marks):
    return binary_weighted(n, marks, [])


def one_core(n,r,d):
    if not 0<=d<r:
        return 0
    N=n+1; L=r-1-d; H=n-r
    return comb(r-1,d)*cayley(d)*diagonal_minus_one([n-d]*L+[N]*H)


def borel(a, alpha):
    return exp(-alpha*a)*(alpha*a)**(a-1)/factorial(a)


def limit_mass(ds, alphas, k):
    return (k+1-len(ds)+sum((1-alpha)*(d+1) for d,alpha in zip(ds,alphas)))/(k+1)*prod(borel(d+1,alpha) for d,alpha in zip(ds,alphas))


def main():
    grid=0; diffs=0; forest_roots=0; core_vectors=0; binary_cases=0; one_cases=0
    for n in range(1,7):
        grid_values={}
        for b in product(*(range(i) for i in range(1,n+1))):
            f=literal(n,b); grid_values[b]=f
            assert f==coefficient(n,{},b), (n,b,f,coefficient(n,{},b))
            grid+=1
        for b in product(*([0,1] if i>1 else [0] for i in range(1,n+1))):
            optional=[i for i,t in enumerate(b,1) if t]
            assert grid_values[b]==binary_weighted(n,[],optional)
            binary_cases+=1
        for ts in grid_values:
            m={i:t for i,t in enumerate(ts,1) if t}
            if not m: continue
            # Exact Mobius coefficient at zero unmarked baseline.
            keys=list(m); delta=0
            for bits in product([0,1],repeat=len(m)):
                b=[0]*n
                for i,x in zip(keys,bits): b[i-1]=m[i]-1+x
                delta+=(-1)**(len(m)-sum(bits))*grid_values[tuple(b)]
            assert delta==coefficient(n,m), (n,m,delta,coefficient(n,m))
            diffs+=1
        for k in range(n+1):
            for M in combinations(range(1,n+1),k):
                c=parent_census(n,M); forest_roots+=1
                total=(k+1)*(n+1)**(n-k-1) if k<n else 1
                assert sum(c.values())==total
                assert coefficient(n,dict.fromkeys(M,0))==total
                for ds in product(*(range(r) for r in M)):
                    val=c[ds]
                    assert val==core_formula(n,M,ds)==exact_slot_sweep(n,M,ds)==coefficient(n,dict(zip(M,ds)),exact=True),(n,M,ds,val)
                    core_vectors+=1
                for j,r in enumerate(M):
                    for d in range(r):
                        assert marginal(n,M,r,d)==sum(v for ds,v in c.items() if ds[j]==d)
                expected=sum(v for ds,v in c.items() if all(ds))
                assert expected==binary(n,M)==coefficient(n,dict.fromkeys(M,1)),(n,M,expected)
                binary_cases+=1
        for r in range(1,n+1):
            for d in range(r):
                assert one_core(n,r,d)==coefficient(n,{r:d},exact=True)
                one_cases+=1
    # Nonzero unmarked allowances, using deterministic literal differences.
    from random import Random
    rng=Random(620261207)
    for _ in range(120):
        n=rng.randrange(2,8); b=[rng.randrange(i) for i in range(1,n+1)]
        M=rng.sample(range(2,n+1),rng.randrange(1,min(3,n-1)+1)); m={i:rng.randrange(1,i) for i in M}
        assert mixed_literal(n,m,b)==coefficient(n,m,b),(n,m,b)
        diffs+=1
        bb=[int(t>0) for t in b]; bm=dict.fromkeys(M,1); opt=[i for i,t in enumerate(bb,1) if t and i not in bm]
        assert mixed_literal(n,bm,bb)==binary_weighted(n,M,opt)
        binary_cases+=1
    # Independent larger one-core simplification / binary comparison.
    for n in range(7,22):
        for r in range(1,n+1):
            for d in {0,r//2,r-1}:
                assert one_core(n,r,d)==coefficient(n,{r:d},exact=True)
                one_cases+=1
        for _ in range(12):
            M=sorted(rng.sample(range(1,n+1),rng.randrange(n+1)))
            assert binary(n,M)==coefficient(n,dict.fromkeys(M,1)); binary_cases+=1
    # Illustrate, not prove, asymptotic mass: exact counts and explicit limit.
    alphas=[0.35,0.8]; ds=[1,2]
    for n in [30,60,120]:
        M=[round(n*a) for a in alphas]
        v=coefficient(n,dict(zip(M,ds)),exact=True)
        assert v==exact_slot_sweep(n,M,ds)
        exact=Fraction(v,3*(n+1)**(n-3))
        print('asymptotic',n,float(exact),limit_mass(ds,alphas,2))
    print('PASS',grid,'literal grid',diffs,'mixed differences',forest_roots,'root sets',core_vectors,'core vectors',binary_cases,'binary cases',one_cases,'one-core cases')

if __name__=='__main__': main()
