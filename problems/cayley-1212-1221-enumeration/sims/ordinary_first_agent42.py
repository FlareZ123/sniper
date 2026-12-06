#!/usr/bin/env python3
"""Exact first-coefficient arithmetic for 1^a 2^h 1^b. Stdlib only."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from math import comb
import sys


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


@lru_cache(None)
def w(q, t):
    return C(2*t+q-1, t-1)


@lru_cache(None)
def uv(t, h):
    """u_i, sum_{r<=i} v_r, i=1,...,h-1."""
    u = tuple(w(-i, t) for i in range(1, h))
    v = []
    z = 0
    for i in range(1, h):
        z += w(i, t)
        v.append(z)
    return u, tuple(v)


def T(a, b, h):
    u, v = uv(a, h)
    U, V = uv(b, h)
    return sum(x*Y+y*X for x, y, X, Y in zip(u, v, U, V))


def H(a, b, h):
    return comb(2*(a+b), a+b) - T(a, b, h)


def limit(a, h):
    u, v = uv(a, h)
    # sum 2^(r-1) = 2^i-1; sum v_r times 2^(-i-1)
    return sum(Fraction(u[i-1]*(2**i-1))+Fraction(v[i-1], 2**(i+1))
               for i in range(1, h)) / 4**a


def trim(p):
    while len(p)>1 and p[-1]==0:
        p.pop()
    return p


def mul_linear(p, m, c):
    out = [0]*(len(p)+1)
    for i, x in enumerate(p):
        out[i] += c*x
        out[i+1] += m*x
    return trim(out)


def add_scaled(p, q, scale):
    if len(p)<len(q): p.extend([0]*(len(q)-len(p)))
    for i,x in enumerate(q): p[i]+=scale*x
    return p


def eval_poly(p, s):
    x=0
    for c in reversed(p): x=x*s+c
    return x


def shift(p, s):
    # coefficients in x of P(s+x), Horner with linear multiplication
    out=[p[-1]]
    for c in reversed(p[:-1]):
        out=mul_linear(out,1,s)
        out[0]+=c
    return trim(out)


def sign(x):
    return (x>0)-(x<0)


def variation(p):
    signs=[sign(c) for c in p if c]
    return sum(a!=b for a,b in zip(signs,signs[1:]))


def common_den(a,h):
    """All possible poles: half integers and negative integers."""
    k=h//2
    return Counter({(2,-2*j-1):1 for j in range(a+k)}) + Counter({(1,j):1 for j in range(1,h-1)})


def normalized_ratio(a,q,h):
    """Integer numerator for (2^(a+k+1) D_a(s))*w_q(s-a)/C(2s,s).

    Valid for s-a>=max(1,-q), where the literal factorials are defined.
    """
    fac=Counter(); exp=a+h//2+1
    def linear(m,c,power):
        nonlocal exp
        if m==2 and c%2==0:
            exp+=power
            m=1; c//=2
        fac[(m,c)]+=power
    for j in range(a+1): linear(1,-j,1)
    if a-q>=0:
        for j in range(a-q): linear(1,-j,1)
    else:
        for j in range(1,q-a+1): linear(1,j,-1)
    if 2*a-q+1>=0:
        for j in range(2*a-q+1): linear(2,-j,-1)
    else:
        for j in range(1,q-2*a): linear(2,j,1)
    fac.update(common_den(a,h))
    assert exp>=0 and all(v>=0 for v in fac.values()), (a,q,h,exp,fac)
    p=[2**exp]
    for (m,c),power in sorted(fac.items()):
        for _ in range(power): p=mul_linear(p,m,c)
    return p


@lru_cache(None)
def numerator(a,h):
    """N_a(s) = 2^(a+k+1) D_a(s) T(a,s-a,h)/C(2s,s)."""
    u,v=uv(a,h)
    # transpose the first sum over i,r to use each q only once
    p=[0]
    for i in range(1,h):
        p=add_scaled(p,normalized_ratio(a,-i,h),v[i-1])
        p=add_scaled(p,normalized_ratio(a,i,h),sum(u[i-1:]))
    return trim(p)


def numerator_difference(a,c,h):
    """P_{a,c} has sign T(a,s-a,h)-T(c,s-c,h) on s>=c+h-1."""
    assert a<c
    p=list(numerator(a,h))
    for j in range(a+h//2,c+h//2): p=mul_linear(p,2,-2*j-1)
    p=[x*2**(c-a) for x in p]
    return trim(add_scaled(p,numerator(c,h),-1))


def tail_one_sign(p,start):
    """Find integer S>=start with all shifted coefficients of strict tail sign.

    A nonzero polynomial always has such a shift. This is an exact certificate,
    not a numerical root bound. Return S and shift count.
    """
    assert p!=[0]
    sg=sign(p[-1])
    x=start; step=1; count=0
    while True:
        q=shift(p,x);count+=1
        if sign(q[0])==sg and all(c*sg>=0 for c in q): return x,count
        x+=step;step*=2


def integer_zeros(p,start):
    """List all integer roots >=start using Descartes plus exact evaluation.

    First handle a root exactly at start. Descartes on P(start+x) proves
    absence if variation zero, and at most one if variation one. In the latter
    case binary search across opposite endpoint signs isolates the only root.
    For multiple variations find a one-sign tail and exhaust its finite prefix.
    """
    assert p!=[0]
    roots=[]; q=shift(p,start)
    if q[0]==0:
        roots.append(start); start+=1; q=shift(p,start)
    if q[0]==0: # rare consecutive exact roots: general recursion
        more,meta=integer_zeros(p,start);return roots+more,meta
    v=variation(q)
    if v==0:return roots,(0,start,0)
    if v==1:
        lo=start; sg=sign(q[0]);assert sg!=sign(p[-1])
        hi=lo+1; step=1
        while sign(eval_poly(p,hi))==sg:
            lo=hi;step*=2;hi+=step
        while hi-lo>1:
            mid=(lo+hi)//2
            z=sign(eval_poly(p,mid))
            if z==sg:lo=mid
            else:hi=mid
        if eval_poly(p,hi)==0:roots.append(hi)
        return roots,(1,hi,0)
    end,calls=tail_one_sign(p,start)
    roots.extend(s for s in range(start,end) if eval_poly(p,s)==0)
    return roots,(v,end,calls)


def audit_formula(h,A):
    for a in range(1,A+1):
        for s in (a+h-1, max(2*a,a+h-1)+1, max(2*a,a+h-1)+17):
            D=2**(a+h//2+1)
            for (m,c),ex in common_den(a,h).items(): D*=(m*s+c)**ex
            assert eval_poly(numerator(a,h),s)*comb(2*s,s)==D*T(a,s-a,h),(a,s,h)
    return 3*A


def certify(h,M=None,verbose=False):
    if M is None:M=h*(h+1)
    edge=list(range(1,M))
    lim=min(limit(a,h) for a in edge)
    A=M
    while limit(A,h)>=lim:A+=1
    audit=audit_formula(h,A)
    # Obtain rigorous eventual ordering of every edge with the bulk anchor A.
    thresholds=[]; shift_calls=0
    for a in edge:
        p=numerator_difference(a,A,h)
        assert p[-1]>0
        end,calls=tail_one_sign(p,max(2*A,A+h-1))
        thresholds.append(end);shift_calls+=calls
    # For all s >= S_a, T(a,s-a)>T(A,s-A)>=T(c,s-c) if c>=A.
    collisions=[]; pairs=0;direct=0;desc=[0,0,0];furthest=0
    for a,end in zip(edge,thresholds):
        # all pairs against c<=A, forever (direct prefix + polynomial roots)
        for c in range(a+1,A+1):
            smin=max(2*c,h+1)
            start=max(smin,c+h-1)
            for s in range(smin,start):
                direct+=1
                if T(a,s-a,h)==T(c,s-c,h):collisions.append((s,a,c))
            p=numerator_difference(a,c,h);assert p!=[0]
            roots,meta=integer_zeros(p,start)
            pairs+=1; desc[min(meta[0],2)]+=1;furthest=max(furthest,meta[1])
            for s in roots:
                assert T(a,s-a,h)==T(c,s-c,h)
                collisions.append((s,a,c))
        # c>A but s<S_a: finite exact checks. Monotonicity removes bulk/bulk.
        for s in range(max(2*(A+1),h+1),end):
            val=T(a,s-a,h)
            for c in range(A+1,s//2+1):
                direct+=1
                if T(c,s-c,h)==val:collisions.append((s,a,c))
    result={'h':h,'M':M,'A':A,'max_tail':max(thresholds),'pairs':pairs,'direct':direct,
            'formula_audits':audit,'desc0_1_many':desc,'max_root_search':furthest,
            'tail_shifts':shift_calls,'collisions':collisions}
    print(result,flush=True)
    return result

if __name__=='__main__':
    for h in map(int,sys.argv[1:] or ['3']):
        certify(h)
