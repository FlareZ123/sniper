#!/usr/bin/env python3
"""Exact rational certificate for rank-(1,3) versus (2,2) as p -> 1+.

No numerical optimizer, transcendental floating evaluation, or external
packages are used. See rank-partition-trace-endpoint-agent7.md for proof
of the scalar reduction, interpolation bound, and tangent witness.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, product

SCALE = 1 << 80
T = Q(16)
K = Q(9, 10)        # 4 times the rank-one endpoint coefficient upper bound
RESERVE = Q(1, 1000)


def ceildiv(a, b):
    return -(-a // b)


@lru_cache(None)
def expneg_bounds(t):
    """Rational enclosure of exp(-t), 0 <= t <= 16."""
    assert 0 <= t <= T
    if not t:
        return Q(1), Q(1)
    a, d = t.numerator, t.denominator
    lo = hi = sl = sh = SCALE
    for k in range(1, 101):
        lo = lo * a // (d*k)
        hi = ceildiv(hi*a, d*k)
        sl += lo
        sh += hi
    # The positive remainder is bounded by the next term times a
    # geometric series; all subsequent term ratios are <= t/102.
    tail = Q(hi)*t/101/(1-t/102)
    sh += ceildiv(tail.numerator, tail.denominator)
    return Q(SCALE*SCALE//sh, SCALE), Q(ceildiv(SCALE*SCALE, sl), SCALE)


def solve(mat, rhs):
    """Exact Gaussian elimination, square nonsingular rational matrix."""
    n = len(rhs)
    a = [list(row)+[r] for row,r in zip(mat,rhs)]
    for i in range(n):
        k = next(j for j in range(i,n) if a[j][i])
        a[i],a[k] = a[k],a[i]
        v = a[i][i]
        a[i] = [u/v for u in a[i]]
        for j in range(n):
            if i != j and a[j][i]:
                v = a[j][i]
                a[j] = [u-v*w for u,w in zip(a[j],a[i])]
    return [row[-1] for row in a]


@lru_cache(None)
def vertex(t):
    """Upper bound F(t)-K(1+sum exp(-t_i)), exact rational."""
    xs = [expneg_bounds(z) for z in t]
    # M_lower is entrywise below M_actual. If rounded upper endpoints
    # coincide, combine their b variables and retain the largest linear
    # coefficient (this is exact for M_lower).
    uniq = {}
    for z,(_,x) in zip(t,xs):
        uniq[x] = max(z,uniq.get(x,Q(0)))
    x = list(uniq)
    l = [uniq[y] for y in x]
    n = len(x)
    m = [[Q(1,2)+1/(u+v) for v in x] for u in x]
    best = Q(0)
    # A maximizer's positive support satisfies M_SS b_S=l_S.
    # Cauchy Gram matrices at distinct positive x are positive definite.
    for k in range(1,n+1):
        for ix in combinations(range(n),k):
            b = solve([[m[i][j] for j in ix] for i in ix],[l[i] for i in ix])
            if min(b)>=0:
                best=max(best,sum(l[i]*v for i,v in zip(ix,b)))
    return best-K*(1+sum(lo for lo,_ in xs))


def box_error(lo,hi):
    """Coordinate secant interpolation error for a maximizing b."""
    n = len(lo)
    xl = [expneg_bounds(v)[0] for v in hi]
    xu = [expneg_bounds(v)[1] for v in lo]
    # Stationarity gives b_i <= 2*t_i*exp(-t_i) <= 2/e < 3/4.
    b = [min(Q(3,4),2*h*x) for h,x in zip(hi,xu)]
    err = []
    for i in range(n):
        c = b[i]**2/(2*xl[i])+K*xu[i]
        for j in range(n):
            if j != i and xu[i]>xl[j]:
                d=xl[i]+xl[j]
                # Upper bound on positive part of M_ij'' wrt t_i.
                u=min(1/d,xu[i]*(xu[i]-xl[j])/d**3)
                c+=2*b[i]*b[j]*u
        err.append(c*(hi[i]-lo[i])**2/8)
    return err


def compact_check(n):
    """Certify sorted [0,16]^n, n<=3, by dyadic subdivision."""
    stack=[((Q(0),T),)*n]
    boxes=leaves=skipped=0
    max_cert=None
    while stack:
        box=stack.pop(); boxes+=1
        assert boxes<=200_000, 'certificate budget exceeded'
        lo=[v[0] for v in box]; hi=[v[1] for v in box]
        # Tighten only using the ordering t_1 <= ... <= t_n.
        for i in range(1,n): lo[i]=max(lo[i],lo[i-1])
        for i in range(n-2,-1,-1): hi[i]=min(hi[i],hi[i+1])
        if any(a>b for a,b in zip(lo,hi)):
            skipped+=1; continue
        err=box_error(lo,hi)
        upper=max(vertex(tuple(sorted(z))) for z in product(*zip(lo,hi)))+sum(err)
        if upper<=-RESERVE:
            leaves+=1
            max_cert=upper if max_cert is None else max(max_cert,upper)
            continue
        i=max(range(n),key=lambda j:err[j]); mid=(lo[i]+hi[i])/2
        assert lo[i]<mid<hi[i], 'nonpositive subdivision width'
        base=list(zip(lo,hi)); left=base.copy();right=base.copy()
        left[i]=(lo[i],mid);right[i]=(mid,hi[i])
        stack.extend((tuple(left),tuple(right)))
    assert max_cert is not None and max_cert <= -RESERVE
    print(f'compact n={n}: PASS; boxes={boxes}, leaves={leaves}, skipped={skipped}',flush=True)


def mm(a,b):
    return [[sum(u*v for u,v in zip(row,col)) for col in zip(*b)] for row in a]


def tr(a):
    return sum(a[i][i] for i in range(len(a)))


def diag(d):
    return [[v if i==j else Q(0) for j in range(len(d))] for i,v in enumerate(d)]


def trans(a):
    return [list(z) for z in zip(*a)]


def sub(a,b):
    return [[u-v for u,v in zip(x,y)] for x,y in zip(a,b)]


def skew(upper):
    a=[[Q(0) for _ in range(4)] for _ in range(4)]
    for (i,j),v in zip(combinations(range(4),2),upper):
        a[i][j]=Q(v,10000); a[j][i]=-a[i][j]
    return a


def log_unit(x,n=60):
    """log x for 1<=x<=2 using positive atanh series."""
    assert 1<=x<=2
    y=(x-1)/(x+1); y2=y*y; term=y; s=Q(0)
    for k in range(n):
        s+=2*term/(2*k+1); term*=y2
    return s,s+2*term/((2*n+1)*(1-y2))


def log_bounds(x):
    if x<1:
        a,b=log_bounds(1/x); return -b,-a
    k=0
    while x>2: x/=2;k+=1
    a,b=log_unit(x);c,d=log_unit(Q(2))
    return a+k*c,b+k*d


def balanced_witness():
    s=[Q(2,37),Q(64,199),Q(13,308),Q(1)]
    d=diag(s); B=diag([v*v for v in s]); X=[[Q(1),Q(0)],[Q(0),Q(1)],[Q(85,87),Q(10,47)],[-Q(10,47),Q(85,87)]]
    gram=mm(trans(X),X)
    inv=trans([solve(gram,[Q(i==j) for i in range(2)]) for j in range(2)])
    P=mm(mm(X,inv),trans(X))
    assert mm(P,P)==P and P==trans(P) and tr(P)==2
    H=mm(mm(d,P),d); J=sub(B,H)
    K1=skew([-13954,1230,5033,12646,-6327,3960])
    K2=skew([-13953,-1230,-5032,-12648,6326,3960])
    c=Q(0); m=[Q(0)]*4
    for A,U in [(H,K1),(J,K2)]:
        c+=tr(mm(mm(U,U),A))/2
        ua=mm(U,A)
        for i in range(4): m[i]+=ua[i][i]
    lo=hi=c
    for v,z in zip(m,s):
        a,b=log_bounds(z*z)
        if v<0: a,b=b,a
        lo+=v*a;hi+=v*b
    lo/=tr(B);hi/=tr(B)
    assert Q(2255,10000)<lo<=hi<Q(2256,10000)
    print('balanced exact tangent coefficient > 0.2255: PASS',flush=True)


if __name__=='__main__':
    # Removing a tail variable drops positive cross terms. Its independent
    # quadratic maximum is <= 2*t^2*exp(-t), decreasing for t>=16.
    assert 3*2*T*T*expneg_bounds(T)[1]<RESERVE
    for n in (1,2,3):compact_check(n)
    balanced_witness()
    print('All exact rational endpoint comparison certificates PASS.',flush=True)
