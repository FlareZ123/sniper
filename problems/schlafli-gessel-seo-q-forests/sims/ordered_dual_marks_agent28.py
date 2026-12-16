#!/usr/bin/env python3
"""Exact diagnostics for ordered rank-one/rank-two dual-mark positivity.

All polynomial coefficients are integers in unshifted q.  The analytic
proof does not rely on any bound used here.
"""
from functools import lru_cache
from itertools import combinations, permutations
from math import comb
from fractions import Fraction

ZERO, ONE = (), (1,)

def norm(a):
    a = list(a)
    while a and not a[-1]:
        a.pop()
    return tuple(a)

def add(a,b,sgn=1):
    c = [0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i] += x
    for i,x in enumerate(b): c[i] += sgn*x
    return norm(c)

def shift(a,n):
    assert n >= 0
    return (0,)*n+a if a else ZERO

def mul(a,b):
    if not a or not b: return ZERO
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): c[i+j] += x*y
    return norm(c)

def prod(xs):
    v=ONE
    for x in xs: v=mul(v,x)
    return v

def evalp(a,q):
    v=0
    for x in reversed(a):v=v*q+x
    return v

def tay(a):
    # q=1+r, exact Taylor coefficients by the binomial theorem.
    return tuple(sum(a[i]*comb(i,j) for i in range(j,len(a))) for j in range(len(a)))

@lru_cache(None)
def G(n,k):
    if k<0 or k>n or n<0:return ZERO
    if n==0:return ONE
    return add(shift(G(n-1,k),k),G(n-1,k-1))

def qi(n):return (1,)*n if n>0 else ZERO

@lru_cache(None)
def D(n):return prod(qi(2*i) for i in range(1,n+1))

@lru_cache(None)
def Hbar(u,k):
    d=u-k
    if d<0 or u<2*d:return ZERO
    return shift(mul(G(u,2*d),prod(qi(2*i-1) for i in range(1,d+1))),d*d)

@lru_cache(None)
def DHbar(l,t,k):
    if t<0:return ZERO
    if l==0:return Hbar(t,k)
    a=shift(DHbar(l-1,t,k),t)
    if t:a=add(a,shift(mul(qi(t),DHbar(l-1,t-1,k)),t-1))
    return a

@lru_cache(None)
def Rbar(u,n,l):
    if u<l:return ZERO
    return mul(G(u,l),DHbar(l,u-l,n-l))

def det(U,J):
    # J=(total rank, mark); each nonzero term has the same r-valuation.
    ans=ZERO
    for p in permutations(range(len(J))):
        inv=sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
        term=prod(Rbar(u,*J[k]) for u,k in zip(U,p))
        ans=add(ans,term,(-1)**inv)
    return ans

def nonneg(p):return all(x>=0 for x in p)

# 1. Shifted Gaussian determinant, including the boundary N=M.
count=0
for N in range(0,13):
    for M in range(N,16):
        for j in range(N+1):
            for k in range(j+1,N+2):
                p=add(mul(G(N,j),G(M,k-1)),mul(G(N,k),G(M,j-1)),-1)
                assert nonneg(p),(N,M,j,k,p)
                count+=1
print('shifted Gaussian inequalities:',count)

# 2. Compare the ordered bridge bracket before/after reciprocity.
count=0
for n in range(1,8):
    for m in range(n+1,10):
        for a,b in [(1,2),(2,2)]:
            if n<a:continue
            N,M=n-a,m-b
            for j in range(b-1,n-1):
                for k in range(j+1,n):
                    P=mul(G(N,j-a+1),G(M,k-b+1))
                    Q=mul(G(N,k-a+1),G(M,j-b+1))
                    d=(k-j)*(m-n+b-a)
                    # Here polynomial variable is q^2; use reciprocity.
                    R=add(P,shift(Q,d),-1)
                    assert nonneg(R),(n,m,a,b,j,k,R)
                    count+=1
print('ordered bridge brackets:',count)

# 3. Direct independent D^l H recurrence, including interleaved unmarked
# ranks and actual connected bridge blocks. Weighted signs are checked in q.
count=0
for n,m,a,b in [(1,2,1,2),(2,3,1,2),(3,4,1,2),(3,5,1,2),
                 (2,3,2,2),(3,4,2,2),(3,5,2,2),(4,5,1,2)]:
    N,M=n-a,m-b
    for S in [(),(n,), (m,), (n,m), (n+1,m) if n+1<m else (m,),
              (0,n,m+1) if n>0 else (m+1,)]:
        J=tuple(sorted(set((t,0) for t in S)|{(n,a),(m,b)}))
        low=[t for t,l in J]
        for U in combinations(range(min(low),2*max(low)+1),len(J)):
            if any(not t<=u<=2*t for u,t in zip(U,low)):continue
            z=mul(mul(det(U,J),D(N)),D(M))
            assert nonneg(z),(U,J,z)
            count+=1
print('direct weighted determinant checks:',count)

# 4. Sparse residual: exact q=1+r positivity after reusing only one
# unmarked high-rank weight. The omitted positive row factors and r powers
# do not affect these signs.
count=0
for n,m,a,b,t in [(2,3,1,2,3),(3,4,1,2,4),(3,5,1,2,5),
                  (3,4,2,2,4),(4,5,1,2,5)]:
    N,M=n-a,m-b
    J=tuple(sorted(((n,a),(m,b),(t,0))))
    rows=[U for U in combinations(range(n,2*t+1),3)
          if all(s<=u<=2*s for u,(s,l) in zip(U,J))]
    ds=[det(U,J) for U in rows]
    base=prod((D(N),D(M),D(t)))
    e=5+N*(N-1)+M*(M-1)+t*(t-1) if a==1 else 8+N*(N-1)+M*(M-1)+t*(t-1)
    base=shift(base,e)
    for i,x in enumerate(ds):
        for y in ds[i:]:
            z=mul(mul(base,x),y)
            assert nonneg(tay(z)),(n,m,a,b,t,rows[i])
            count+=1
print('sparse residual Taylor checks:',count)
