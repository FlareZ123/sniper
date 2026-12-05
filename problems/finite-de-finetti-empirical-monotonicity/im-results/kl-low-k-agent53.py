#!/usr/bin/env python3
"""Exact all-prefix arbitrary-alphabet KL monotonicity certificate at k=4.
Requires SymPy; no optimization, floating-point, or alphabet truncation premise.
See kl-low-k-agent53.md for support-local extension and log inequalities.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import factorial, prod
import sympy as s

k = 4
n, x = s.symbols('n x', real=True)
zero = s.S(0)

def fall(a, r):
    return prod(a-i for i in range(r))

@lru_cache(None)
def comps(k, c):
    if c == 1:
        return ((k,),)
    return tuple((a,)+b for a in range(k+1) for b in comps(k-a,c-1))

def supp(a):
    return tuple(i for i,v in enumerate(a) if v)

def typ(a):
    return tuple(sorted(v for v in a if v))

def key(i, j):
    return tuple(sorted((b,a) for a,b in zip(i,j) if b))

# Set partitions of the four labelled draw positions, grouped by block sizes.
def partitions(a=(0,), m=0):
    if len(a) == k:
        yield tuple(sorted(Counter(a).values()))
    else:
        for i in range(m+2):
            yield from partitions(a+(i,),max(m,i))
profiles = Counter(partitions())
assert sum(profiles.values()) == 15
reps = ((1,1,1,1),(1,1,2),(1,3),(2,2))

@lru_cache(None)
def T(a, offset):
    """Column of the nonconstant restricted collision operator at n+offset."""
    S=supp(a); m=n+offset; h=defaultdict(lambda:zero)
    for sizes,mult in profiles.items():
        r=len(sizes)
        coef=mult*fall(m,r)/(m**k*fall(k,r))
        for colors in product(S,repeat=r):
            y=[colors.count(i) for i in range(len(a))]
            z=[sum(b for b,c in zip(sizes,colors) if c==i) for i in range(len(a))]
            weight=prod(fall(ai,yi) for ai,yi in zip(a,y))
            if weight and max(z)<k:
                h[tuple(z)]+=coef*weight
    return {z:s.factor(v) for z,v in h.items() if v}

# Exact rational entries of B=A_n A_(n+1)^(-1)-I. Verify B below; do
# not assume these formulas. Equivariance identifies pair types by key(i,j).
h=6*n*n+n+1
u=(n+1)*(3*n**3-3*n**2+3*n+1)/(3*n**3*(3*n+1)*h)
v=-(n+1)*(4*n**3-2*n**2-5*n-1)/(2*n**3*(3*n+1)*h)
w=(n-1)*(n+1)**2*(7*n+2)/(2*n**3*(3*n+1)*h)
z=(n+1)*(9*n*n-3*n-4)/(3*n**3*h)
C={
 ((1,0),(1,1),(1,1),(1,2)):w,
 ((1,0),(1,0),(1,1),(1,3)):u,
 ((1,0),(1,0),(1,2),(1,2)):v,
 ((1,1),(1,2),(2,1)):2*w,
 ((1,1),(1,3),(2,0)):u,
 ((1,2),(1,2),(2,0)):v,
 ((1,0),(1,1),(2,3)):z,
 ((1,0),(1,2),(2,2)):-(n+1)*(n*n-6*n-3)/(2*n*n*(3*n+1)*h),
 ((1,0),(1,3),(2,1)):2*u,
 ((1,2),(3,2)):3*(n+1)*(n*n+n-1)/(2*n**3*h),
 ((1,3),(3,1)):3*u,
 ((2,1),(2,3)):2*z,
}
D={
 (1,1,1,1):(n-2)*(n-1)*(6*n*n+8*n+3)/(n**3*h),
 (1,1,2):(n-1)*(18*n**4+n**3-27*n*n-20*n-4)/(n**3*(3*n+1)*h),
 (1,3):(18*n**5-10*n**3-3*n*n+2*n+1)/(n**3*(3*n+1)*h),
 (2,2):(6*n**4-8*n**3-5*n*n+7*n+4)/(n**3*h),
}

@lru_cache(None)
def B(a):
    out={a:D[typ(a)]}
    for z in comps(k,len(a)):
        if z!=a and max(z)<k and set(supp(z))<=set(supp(a)):
            value=C.get(key(z,a),zero)
            if value:out[z]=value
    return out

# Verify A_n=(I+B)A_(n+1) by exact rational identities, all columns
# up to relabeling, including every lower-support output coordinate.
identities=0
for a in reps:
    lhs=defaultdict(lambda:zero,{a:s.S(1)})
    for i,t in T(a,0).items():lhs[i]-=t
    rhs=defaultdict(lambda:zero,{a:s.S(1)})
    for i,b in B(a).items():rhs[i]+=b
    for j,t in T(a,1).items():
        rhs[j]-=t
        for i,b in B(j).items():rhs[i]-=b*t
    for i in set(lhs)|set(rhs):
        assert s.cancel(lhs[i]-rhs[i])==0,(a,i)
        identities+=1
assert identities==49

# Incoming and outgoing exact support-local Schur/Young inequalities.
# q=T_(n+1) p. Row constraints on each possible source column suffice for
# arbitrary p by linearity; every source has <=4 colors.
out={}
for a in reps:
    out[typ(a)]=Counter(key(i,a) for i,b in B(a).items() if i!=a)
inc=[]
for a in reps:
    q=T(a,1)
    rows={i:defaultdict(lambda:zero) for i in q}
    for j,qj in q.items():
        for i,b in B(j).items():
            if i!=j:
                rows[i][key(i,j)]+=qj/q[i]
    for i,row in rows.items():
        inc.append((typ(i),{j:s.factor(t) for j,t in row.items()}))
assert len(inc)==49

# Improved diagonal on the all-distinct type, from -log(1-y)>=y+y^2/2.
a=fall(n,k)/n**k
b=fall(n+1,k)/(n+1)**k
D=dict(D)
D[(1,1,1,1)]+=(b-a)**2/(2*b*(1-b)**2)
keys=tuple(C)
eta_tail=dict(zip(keys,[s.Rational(3,4),5/(2*n),2/n,s.Rational(3,4),
                        5/(2*n),2/n,3/n,3/n,2/n,s.S(1),2/n,4/n]))
eta4=dict(zip(keys,[s.Rational(v,100) for v in [85,61,60,85,61,60,72,75,62,114,63,72]]))

def rho(m):
    eta=eta4 if m==4 else {j:v.subs(n,m) for j,v in eta_tail.items()}
    cc={j:abs(v.subs(n,m)) for j,v in C.items()}
    d={j:s.factor(v.subs(n,m)) for j,v in D.items()}
    assert all(v>0 for v in eta.values()) and all(v>0 for v in d.values())
    vals=[]
    for ti,row in inc:
        r=sum(cc[j]*eta[j]*v.subs(n,m) for j,v in row.items())
        t=sum(mult*cc[j]/eta[j] for j,mult in out[ti].items())
        vals.append(s.factor((r+t)/(2*d[ti])))
    return max(vals)

for m in (4,5,6):
    r=rho(m)
    assert r<1
    print('finite n=',m,'exact maximum=',r)

# Infinite tail: polynomial positivity after n=7+x. Every numerator and
# denominator has nonnegative coefficients and strictly positive constant.
def positive(expr):
    num,den=s.fraction(s.cancel(expr))
    p=s.Poly(num.subs(n,x+7),x);q=s.Poly(den.subs(n,x+7),x)
    if q.TC()<0:p=-p;q=-q
    return (p.TC()>0 and q.TC()>0 and all(v>=0 for v in p.all_coeffs())
            and all(v>=0 for v in q.all_coeffs()))
assert all(positive(v) for v in D.values())
assert all(positive(v) for v in eta_tail.values())
cc={}
for j,v in C.items():
    assert positive(v) or positive(-v)
    cc[j]=v if positive(v) else -v
for ti,row in inc:
    r=sum(cc[j]*eta_tail[j]*v for j,v in row.items())
    t=sum(mult*cc[j]/eta_tail[j] for j,mult in out[ti].items())
    assert positive(2*D[ti]-r-t),(ti,row)
print('PASS: 49 operator identities, 147 finite row inequalities, 49 infinite polynomial row inequalities')
