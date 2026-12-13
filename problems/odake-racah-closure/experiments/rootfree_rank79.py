"""Exact support for the root-free (q-)Racah recurrence proof.
No symbolic-root approximation: q-adic valuations at q=2, all Gaussian
binomial minors and predicted Newton slopes; finite rational rank witness.
The generic proof uses LGV and the coefficientwise degeneration, not these
finite tests.
"""
from fractions import Fraction as F
from itertools import combinations
from math import prod
import multiindex_jets79 as m


def valuation(x, p=2):
    assert x
    def v(n):
        n=abs(n); z=0
        while n%p==0: n//=p; z+=1
        return z
    return v(x.numerator)-v(x.denominator)


def gaussian(v,k,q):
    if k>v: return F(0)
    return prod(((1-q**(v-i))/(1-q**(i+1)) for i in range(k)),start=F(1))


def check_newton(D,q=F(2)):
    M=len(D); K=M*(M-1)//2; ell=sum(D)-K
    a=[v-i for i,v in enumerate(D)]
    heights=[sum(x>=t for x in a) for t in range(1,max(a)+1)]
    slopes=[2*(t-1)+M-h for t,h in enumerate(heights,1) for _ in range(h)]
    assert len(slopes)==ell and all(y==x or y>=x+2 for x,y in zip(slopes,slopes[1:]))
    coeff=[F(0)]*(ell+1); count=0
    for ks in combinations(range(max(D)+1),M):
        G=m.det([[gaussian(v,k,q) for k in ks] for v in D])
        if any(k>v for k,v in zip(ks,D)):
            assert not G
            continue
        b=[k-i for i,k in enumerate(ks)]
        expected=sum(max(0,a[i]-b[j]) for i in range(M) for j in range(i+1,M))
        assert G and valuation(G)==expected, (D,ks,G,expected)
        V=m.det([[q**(-j*k) for k in ks] for j in range(M)])
        assert valuation(V)==-sum(j*k for j,k in enumerate(ks))
        term=G*V*q**sum(k*(k-1) for k in ks)
        val=valuation(term)
        base=-K+sum(a[i] for i in range(M) for j in range(i+1,M))
        delta=sum(2*(t-1)+M-heights[t-1] for bj in b for t in range(1,bj+1))
        assert val==base+delta
        coeff[sum(b)]+=term; count+=1
    vals=[valuation(c) for c in coeff]
    assert [y-x for x,y in zip(vals,vals[1:])]==slopes, (D,vals,slopes)
    print('Newton',D,'ell',ell,'minors',count,'slopes',slopes,'PASS',flush=True)
    return count


def limit_poly(D,q,theta):
    """Normalized z^-K determinant of limiting virtual polynomials."""
    M=len(D); K=M*(M-1)//2; ell=sum(D)-K
    def poch(t,k):return prod((1-t*q**i for i in range(k)),start=F(1))
    def c(v,k):
        if k>v:return F(0)
        if theta is None:return gaussian(v,k,q)*q**(k*(k-1))
        return poch(q**-v,k)*poch(theta*q**v,k)/poch(q,k)/theta**k
    coeff=[F(0)]*(ell+1)
    for ks in combinations(range(max(D)+1),M):
        if any(k>v for k,v in zip(ks,D)):continue
        coeff[sum(ks)-K]+=m.det([[c(v,k) for k in ks] for v in D])*m.det([[q**(-j*k) for k in ks] for j in range(M)])
    return [x/coeff[0] for x in coeff]


def degree(p):return len(m.trim(p[:]))-1

def remainder(a,b):
    a=m.trim(a[:]); b=m.trim(b[:]); assert any(b)
    while any(a) and len(a)>=len(b):
        r=a[-1]/b[-1]; s=len(a)-len(b)
        for i,v in enumerate(b):a[s+i]-=r*v
        a=m.trim(a)
    return a

def gcd(a,b):
    while any(b):a,b=b,remainder(a,b)
    return [v/a[-1] for v in a]


def check_limit(D,q,theta):
    P=limit_poly(D,q,theta)
    R=[c*q**-i for i,c in enumerate(P)]
    assert degree(P)==sum(D)-len(D)*(len(D)-1)//2
    assert gcd(P,R)==[F(1)],(D,q,theta)
    print('Limit gcd',D,'q',q,'theta',theta,'PASS',flush=True)


def rank(M):
    A=[list(r) for r in M]; r=0
    for j in range(len(A[0])):
        k=next((k for k in range(r,len(A)) if A[k][j]),None)
        if k is None:continue
        A[r],A[k]=A[k],A[r];v=A[r][j]
        for k in range(r+1,len(A)):
            t=A[k][j]/v
            for i in range(j,len(A[k])):A[k][i]-=t*A[r][i]
        r+=1
        if r==len(A):break
    return r


def check_finite_rank(D,q=F(1,2),theta=F(137)):
    """At exact rational physical parameters, sample the rational operator at
    2*ell+1 nonlattice w values; full column rank proves no nonzero low-degree
    p with H p a low-degree polynomial for this parameter (not a generic proof).
    """
    m.Q=q;M=len(D);ell=sum(D)-M*(M-1)//2;a=q**(-2*ell-2)
    eps=q**(sum(D)+8); b=q*eps**2/(a*theta);params=(a,b,eps,eps);shift=tuple(q*t for t in params)
    assert 0<a*b<eps*q**(max(D)+1)<eps<1
    def eta(w,d):return (1/w-1)*(1-d*w)
    def virt(v,w,p):
        a,b,c,d=p; a,b=d*q/a,d*q/b;h=a*b*c/d/q
        return sum((m.poch(q**-v,k)*m.poch(h*q**v,k)*m.poch(1/w,k)*m.poch(d*w,k)*q**k/(m.poch(a,k)*m.poch(b,k)*m.poch(c,k)*m.poch(q,k)) for k in range(v+1)),start=F(0))
    from functools import lru_cache
    @lru_cache(None)
    def raw(w,p):
        d=p[3]; phi=prod(((eta(w*q**j,d)-eta(w*q**i,d))/eta(q**(j-i),d) for i in range(M) for j in range(i+1,M)),start=F(1))
        return m.det([[virt(v,w*q**j,p) for v in D] for j in range(M)])/phi
    def Xi(w,p):return raw(w,p)/raw(F(1),p)
    def pot(w):
        c=d=eps*q**M;h=a*b*c/d/q
        B=-(1-a*w)*(1-b*w)*(1-c*w)*(1-d*w)/((1-d*w*w)*(1-d*q*w*w))
        C=-h*(1-d*w/a)*(1-d*w/b)*(1-d*w/c)*(1-w)/((1-d*w*w/q)*(1-d*w*w))
        return B,C
    rows=[]
    for j in range(1,2*ell+2):
        z=F(j,3);w=q*eps/(a*z);scale=q*eps/a;d=eps*q**M
        s=scale*eta(w,d);sp=scale*eta(q*w,d);sm=scale*eta(w/q,d)
        B,C=pot(w); p=B*Xi(w,params)/Xi(q*w,params);r=C*Xi(q*w,params)/Xi(w,params)
        diag=p*Xi(q*w,shift)/Xi(w,shift)+r*Xi(w/q,shift)/Xi(w,shift)
        rows.append([diag*s**k-p*sp**k-r*sm**k for k in range(ell)]+[-s**k for k in range(ell)])
    assert rank(rows)==2*ell,(D,theta)
    print('Physical low-degree span rank',D,'ell',ell,'rank',2*ell,'PASS',flush=True)

if __name__=='__main__':
    count=0; families=0
    for M in range(1,5):
        for D in combinations(range(1,8),M):
            count+=check_newton(D);families+=1
    print('Total',families,'families',count,'Gaussian minors PASS',flush=True)
    for D in [(1,),(2,),(1,3),(2,4),(1,2,3),(3,4,5),(1,3,7),(1,4,5,7)]:
        check_limit(D,F(1,2),None)
        check_limit(D,F(1,2),F(137))
    for D in [(1,),(2,),(1,3),(2,4),(1,2,3),(3,4,5),(1,3,7)]:
        check_finite_rank(D)
