#!/usr/bin/env python3
"""Exact scalar checks and small breadth-first coupling/cycle witnesses."""
from fractions import Fraction as Q
from itertools import combinations, permutations
from functools import lru_cache
from math import factorial
import random


def exp_lo(x, m):
    return sum((x**j / factorial(j) for j in range(m + 1)), Q(0))


def exp_hi(x, m):
    return exp_lo(x, m) + x**(m+1)/factorial(m+1)/(1-x/Q(m+2))


def coefficients(R, ell):
    d = 2*ell*sum(max(0, R+1-max(a, ell-a)) for a in range(ell))
    m = ell*sum(max(0, R-max(a, ell-2-a)) for a in range(ell-1))
    c = 2*ell*(ell <= R)
    return d, m, c


def constants():
    R = 36
    eps = Q(1,300000000)
    omega = Q(56715,100000)
    ln2 = Q(693148,1000000)
    eta = Q(171,100000)
    assert omega*exp_lo(omega,12)>1
    assert exp_lo(ln2,12)>2
    assert eta*exp_lo(Q(51,8),32)>1
    assert exp_lo(Q(10),30)>10000
    ehi = exp_hi(Q(1),15)
    assert ehi<3
    p_upper = 1-1/ehi
    assert exp_lo(-Q(22933,50000),13)>p_upper
    K = sum(sum(coefficients(R,l)) for l in range(3,2*R+1))
    assert K == 1397056
    bound = ln2*(omega**2+eta+eps*K/2)+Q(1,15000)+10000*eps+Q(60,2**36)
    assert bound < Q(226,1000)
    assert Q(226,1000)*69 < Q(22933,100000)*68
    assert eps*68*67/2 < Q(1,12*68)
    print('exact rate bound',bound,'< 226/1000; K =',K)


def cycle_masses(X):
    n=len(X)
    result=[Q(0)]*(n+1)
    for l in range(3,n+1):
        for vs in combinations(range(n),l):
            v=vs[0]
            for path in permutations(vs[1:]):
                if path[0]>path[-1]: continue
                cycle=(v,)+path
                w=Q(1)
                for i in range(l): w*=X[cycle[i]][cycle[(i+1)%l]]
                result[l]+=w
    return result


def ideal_scores(X, root, R, suppressed=-1):
    """Independent ideal-tree enumeration, stopping at first repeated type.
    Counts duplicate probability, potential missing-type pair score, and
    actual-root-closure union-bound score (independent root arrow).
    """
    n=len(X)
    @lru_cache(None)
    def go(queue, seen, prior_mass):
        if not queue: return Q(0),Q(0),Q(0)
        v, parent, depth=queue[0]; rest=queue[1:]
        if depth>=R: return go(rest,seen,prior_mass)
        z=X[v][suppressed] if suppressed>=0 else Q(0)
        pair=z*prior_mass
        closure=X[v][root] if depth>=2 else Q(0)
        prior_mass+=z
        candidates=[j for j in range(n) if j not in (v,parent,suppressed) and X[v][j]]
        a,b,c=Q(0),pair,closure
        def choices(k, prob, children):
            nonlocal a,b,c
            if k==len(candidates):
                if any(seen>>j&1 for j in children):
                    a+=prob;return
                add=tuple((j,v,depth+1) for j in children)
                ns=seen|sum(1<<j for j in children)
                aa,bb,cc=go(rest+add,ns,prior_mass)
                a+=prob*aa;b+=prob*bb;c+=prob*cc
                return
            j=candidates[k];p=X[v][j]
            if p:choices(k+1,prob*p,children+(j,))
            if p<1:choices(k+1,prob*(1-p),children)
        choices(0,Q(1),())
        return a,b,c
    return go(((root,-1,0),),1<<root,Q(0))


def exact_failure(X, root, R):
    """Enumerate the common-history mass under the sequential uniform coupling."""
    n=len(X)
    y=1-sum(X[root])
    total=Q(0)
    for arrow,pa in [(-1,y)]+[(j,X[root][j]) for j in range(n) if X[root][j]]:
        if not pa:continue
        @lru_cache(None)
        def process(queue, seen, ruled):
            if not queue:return Q(0)
            v,parent,depth=queue[0];rest=queue[1:]
            if depth>=R:return process(rest,seen,ruled)
            cand=[j for j in range(n) if j not in (v,parent) and X[v][j]]
            def row(k, seen2, ruled2, children):
                if k==len(cand):return process(rest+tuple((j,v,depth+1) for j in children),seen2,ruled2)
                j=cand[k];p=X[v][j]
                if j==root:actual=Q(arrow==v)
                elif seen2>>j&1:actual=Q(0)
                else:
                    remaining=1-ruled2[j]
                    assert remaining>0 and p<=remaining
                    actual=p/remaining
                # Either marginal success at a repeated type is a comparison failure.
                if seen2>>j&1:
                    bad=max(actual,p)
                    return bad+(1-bad)*row(k+1,seen2,ruled2,children)
                good_true=min(actual,p);good_false=1-max(actual,p)
                ans=abs(actual-p)
                if good_true:ans+=good_true*row(k+1,seen2|1<<j,ruled2,children+(j,))
                if good_false:
                    r=list(ruled2);r[j]+=p
                    ans+=good_false*row(k+1,seen2,tuple(r),children)
                return ans
            return row(0,seen,ruled,())
        total+=pa*process(((root,-1,0),),1<<root,(Q(0),)*n)
    return total


def cover_weight(X):
    n=len(X);y=[1-sum(row) for row in X]
    @lru_cache(None)
    def f(mask):
        if not mask:return Q(1)
        i=(mask&-mask).bit_length()-1
        v=y[i]*f(mask^(1<<i))
        for j in range(n):
            if j!=i and mask>>j&1 and X[i][j]:v+=X[i][j]*f(mask^(1<<i)^(1<<j))
        for c in range(n):
            if not mask>>c&1:continue
            leaves=[j for j in range(n) if j!=c and mask>>j&1 and X[c][j]]
            if c!=i and i not in leaves:continue
            for k in range(2,len(leaves)+1):
                for ss in combinations(leaves,k):
                    if c!=i and i not in ss:continue
                    w=Q(1);m=mask^(1<<c)
                    for j in ss:w*=X[c][j];m^=1<<j
                    v+=w*f(m)
        return v
    return f((1<<n)-1)


def diagnostics():
    rng=random.Random(20261203);cases=0
    for n in (3,4,5):
        for t in range(12 if n<5 else 4):
            X=[[Q(0)]*n for _ in range(n)]
            for i,j in combinations(range(n),2):
                x=Q(rng.randrange(5),12)
                x=min(x,Q(1,2),1-sum(X[i]),1-sum(X[j]))
                X[i][j]=X[j][i]=x
            X=tuple(map(tuple,X));C=cycle_masses(X)
            for R in (2,3,4):
                D=M=A=F=Q(0)
                for root in range(n):
                    d,_,a=ideal_scores(X,root,R);D+=d;A+=a
                    for j in range(n):
                        if j!=root:M+=ideal_scores(X,root,R,j)[1]
                    F+=exact_failure(X,root,R)
                b=[sum(C[l]*coefficients(R,l)[k] for l in range(3,min(n,2*R)+1)) for k in range(3)]
                assert D<=b[0] and M<=b[1] and A<=b[2],(n,R,D,M,A,b)
                assert F<=D+M+A<=sum(b),(n,R,F,D,M,A,b)
                cases+=1
    X=tuple(tuple(Q(1,3) if i!=j else Q(0) for j in range(4)) for i in range(4))
    B=tuple(tuple(X[i//2][j//2]/2 for j in range(8)) for i in range(8))
    assert cover_weight(X)==Q(13,27)
    assert cover_weight(B)==Q(1531,5832)>cover_weight(X)**2
    print('PASS',cases,'exact cycle/coupling tests; K4 balanced doubling obstruction')


if __name__=='__main__':constants();diagnostics()
