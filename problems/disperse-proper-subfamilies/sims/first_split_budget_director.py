"""Exact finite diagnostics for Director's binary first-split budget theorem."""
from functools import lru_cache
from itertools import combinations, product
from math import comb
from random import Random

# A tree is None (one leaf) or (left,right,tuple of crossing colours).
def vertices(t):
    if t is None:
        return ['']
    return ['0'+x for x in vertices(t[0])] + ['1'+x for x in vertices(t[1])]


def colour(t, xs):
    while True:
        p = sum(x[0]=='0' for x in xs)
        if 0 < p < len(xs):
            return t[2][p-1]
        t = t[0 if p else 1]
        xs = [x[1:] for x in xs]


def cograph(vs, edge):
    return not any(sorted(sum(edge(u,v) for v in q if v!=u) for u in q)
                   == [1,1,2,2] for q in combinations(vs,4))


def brute(t,k):
    vs = vertices(t); h = [0,0]
    for r in range(len(vs)+1):
        for w in combinations(vs,r):
            cs = {colour(t,s) for s in combinations(w,k)}
            for c in (0,1):
                if cs <= {c}:
                    h[c] = r
    for a in combinations(vs,k-2):
        assert cograph([v for v in vs if v not in a],
                        lambda u,v: colour(t,a+(u,v)))
    return (len(vs),*h)


def merge(L,R,f,k):
    nL,*HL=L; nR,*HR=R; h=[]
    for c in (0,1):
        best=max(HL[c],HR[c],min(nL+nR,k-1))
        for l in range(1,k):
            for r in range(l,k):
                if any(f[p-1]!=c for p in range(l,r+1)):
                    continue
                a=min(HL[c],r) if r<k-1 else HL[c]
                b=min(HR[c],k-l) if l>1 else HR[c]
                best=max(best,a+b)
        h.append(best)
    return nL+nR,*h


def dp(t,k):
    return (1,1,1) if t is None else merge(dp(t[0],k),dp(t[1],k),t[2],k)


@lru_cache(None)
def all3(n):
    if n==1: return (None,)
    return tuple((L,R,f) for s in range(1,n) for L in all3(s)
                 for R in all3(n-s) for f in product((0,1),repeat=2))


def random_tree(n,k,rng):
    if n==1: return None
    a=rng.randrange(1,n)
    return (random_tree(a,k,rng),random_tree(n-a,k,rng),
            tuple(rng.randrange(2) for _ in range(k-1)))


def transition_counts(f,k):
    return {p*f[p-2]+(k+1-p)*f[p-1] for p in range(2,k)} - {0,k+1}


def rule(k,e):
    d0,d1=k-e,e-1
    threshold=tuple(int(p>d0) for p in range(1,k))
    outer=int(d1<d0); d=min(d0,d1); D=max(d0,d1)
    if d==D: return threshold,None,outer,d,D
    double=tuple(outer if p<=d or p>=k-d else 1-outer for p in range(1,k))
    return threshold,double,outer,d,D


def budget(k,e):
    f,g,outer,d,D=rule(k,e)
    B=2*(k-1); base=(k-1,k-1,k-1)
    @lru_cache(None)
    def T(t,u):
        if t==0: return base
        if u==0:
            if g is None: return base
            z=T(t-1,0); return merge(z,z,g,k)
        X,Y=T(t-1,u),T(t,u-1)
        # threshold adds colour 0 in right child, colour 1 in left child
        return merge(X,Y,f,k) if outer==1 else merge(Y,X,f,k)
    for t in range(13):
        for u in range(13):
            n,*h=T(t,u)
            assert h[outer]<=B+d*t and h[1-outer]<=B+D*u
            if g is None:
                assert n==(k-1)*comb(t+u,t)
            elif t>=u:
                assert 2*n >= (k-1)*2**(t+u)
    if g is not None:
        z=base
        for m in range(1,21):
            z=merge(z,z,g,k)
            assert z[1+outer]==k-1+d*m
            assert z[2-outer]==2*D
    return 169


def main():
    small=0
    for n in range(1,6):
        for t in all3(n):
            z=dp(t,3); assert z==brute(t,3)
            _,a,b=z; assert n<=comb(a+b-2,a-1)
            small+=1
    rng=Random(20261203); random=0
    for k in range(4,9):
        for _ in range(80):
            t=random_tree(rng.randrange(k,min(10,k+3)+1),k,rng)
            assert dp(t,k)==brute(t,k); random+=1
    words=budgets=alternating=0
    for k in range(3,13):
        for e in range(2,k):
            f,g,outer,d,D=rule(k,e)
            for w in product((0,1),repeat=k-1):
                if transition_counts(w,k)<={e}:
                    allowed={(0,)*(k-1),(1,)*(k-1),f,tuple(reversed(f))}
                    if g is not None: allowed.add(g)
                    assert w in allowed
                words+=1
            budgets+=budget(k,e)
        if k>=4:
            z=(1,1,1)
            for m in range(1,41):
                c=m%2
                f=tuple(c if p in (1,k-1) else 1-c for p in range(1,k))
                z=merge(z,z,f,k)
                assert max(z[1:])<=2*(k-2)+(m+1)//2
                alternating+=1
    print(f'PASS: {small} exhaustive ternary trees; {random} seeded higher-uniformity trees; '
          f'{words} rule/count classifications; {budgets} exact budget states; '
          f'{alternating} alternating-depth checks')

if __name__=='__main__': main()
