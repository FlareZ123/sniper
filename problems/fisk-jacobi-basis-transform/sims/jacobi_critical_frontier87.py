#!/usr/bin/env python3
"""Exact rational certificate for a continuum of finite-degree factorial Jacobi obstructions.
No external libraries. Parameters a=(500+61*x)/600, b=(636+117*y)/600.
The region is the union of five contiguous segments listed in FRONTIER,
with 53/50<=b<=the piecewise-linear upper boundary.
U=-107/100, V=-1980/100, N=10000. See accompanying proof.
"""
from fractions import Fraction as F
from math import factorial, comb
from collections import defaultdict
from time import monotonic

N=10000
J,K=14,32
D,H=600,100
U,V=-107,-1980
L=J+K
S=(N*D*H)**L*factorial(L)**4


def rising_polynomial(base,step,start,end):
    p=[1]
    for i in range(start,end):
        q=[0]*(len(p)+1)
        for k,c in enumerate(p):
            q[k]+=c*(base+D*i)
            q[k+1]+=step*c
        p=q
    return p


def jets():
    """Integer coefficient dictionaries for S times the four rectangular jets."""
    out=[defaultdict(int) for _ in range(4)]
    fall=[1]
    for n in range(1,L+1):
        fall.append(fall[-1]*(N-n+1))
    fact=[factorial(i) for i in range(L+1)]
    for j in range(J+1):
        for k in range(K+1):
            n=j+k
            p=rising_polynomial(500,61,j,n)
            q=rising_polynomial(636,117,k,n)
            w=fall[n]*(N*D*H)**(L-n)*(fact[L]//fact[n])**2*(fact[L]//fact[j])*(fact[L]//fact[k])
            scalars=[]
            for i,h in [(0,0),(1,0),(0,1),(1,1)]:
                scalars.append(0 if i>j or h>k else w*(j if i else 1)*(k if h else 1)*H**(i+h)*U**(j-i)*V**(k-h))
            for r,c in enumerate(p):
                for t,d in enumerate(q):
                    for z,w1 in zip(out,scalars):
                        z[r,t]+=c*d*w1
    return [dict(z) for z in out]


def rayleigh(P,PU,PV,PUV):
    R=defaultdict(int)
    for A,B,sign in [(PU,PV,1),(P,PUV,-1)]:
        for (i,j),a in A.items():
            for (k,l),b in B.items():
                R[i+k,j+l]+=sign*a*b
    return dict(R)


def bernstein2(P):
    """Power to Bernstein on [0,1]^2. All entries scaled by d! e!."""
    d=max(i for i,j in P); e=max(j for i,j in P)
    A=[[P.get((i,j),0) for j in range(e+1)] for i in range(d+1)]
    C=[[comb(i,k)*factorial(k)*factorial(d-k) for k in range(i+1)] for i in range(d+1)]
    B=[[sum(C[i][k]*A[k][j] for k in range(i+1)) for j in range(e+1)] for i in range(d+1)]
    C=[[comb(j,k)*factorial(k)*factorial(e-k) for k in range(j+1)] for j in range(e+1)]
    M=[sum(C[j][k]*B[i][k] for k in range(j+1)) for i in range(d+1) for j in range(e+1)]
    return min(M),max(M),factorial(d)*factorial(e)


FRONTIER = [(F(5,6), F(251,200)), (F(17,20), F(243,200)),
            (F(7,8), F(581,500)), (F(9,10), F(1119,1000)),
            (F(23,25), F(2179,2000)), (F(187,200), F(107,100))]


def affine_numerators(c0,c1,d):
    """Powers of c0+(c1-c0)*t, with common denominator to degree d."""
    from math import lcm
    q=lcm(c0.denominator,c1.denominator)
    a=int(c0*q);b=int((c1-c0)*q)
    return [[comb(i,k)*a**(i-k)*b**k*q**(d-i) for k in range(i+1)]
            for i in range(d+1)],q**d


def line(P,A,B):
    """Exact polynomial on the segment from parameter point A to B."""
    d=max(i for i,j in P); e=max(j for i,j in P)
    x=lambda a:(600*a-500)/61
    y=lambda b:(600*b-636)/117
    u,du=affine_numerators(x(A[0]),x(B[0]),d)
    v,dv=affine_numerators(y(A[1]),y(B[1]),e)
    # First substitute x and sum coefficients grouped by y degree.
    R=[[0]*(d+1) for _ in range(e+1)]
    for (i,j),c in P.items():
        for k,r in enumerate(u[i]): R[j][k]+=c*r
    out=[0]*(d+e+1)
    for j in range(e+1):
        for k,r in enumerate(R[j]):
            for l,t in enumerate(v[j]):out[k+l]+=r*t
    return out,du*dv


def bernstein1(P):
    d=len(P)-1
    B=[sum(P[k]*comb(i,k)*factorial(k)*factorial(d-k) for k in range(i+1)) for i in range(d+1)]
    return min(B),max(B),factorial(d)


def tail(t,L):
    # g_{n+1}/g_n=t*(n+2)^3/(n+1)^5, decreasing for n>=0.
    assert 2*t*(L+3)**3 < (L+2)**5
    g=lambda n:F((n+1)**3)*t**n/factorial(n)**2
    R=2*g(L+1)
    return R,sum(g(n) for n in range(L+1))+R


def certify():
    start=monotonic()
    # Each absolute jet coefficient is bounded by the product of majorants,
    # including the mixed derivative because |U|,|V|>1.
    r,s=tail(F(11,10),J);t,u=tail(F(20),K)
    assert r*u+s*t<F(1,10**14)
    A=jets()
    for i,P in enumerate(A):
        mn,mx,scale=bernstein2(P)
        assert -S*scale<mn<=mx<S*scale
        print('jet',i,'bounds',float(F(mn,S*scale)),float(F(mx,S*scale)),flush=True)
    R=rayleigh(*A)
    Ry={(i,j-1):j*c for (i,j),c in R.items() if j>0}
    mn,mx,scale=bernstein2(Ry)
    print('Rayleigh y derivative bounds',float(F(mn,S*S*scale)),float(F(mx,S*S*scale)),flush=True)
    assert mn>0
    for A0,B0 in zip(FRONTIER,FRONTIER[1:]):
        P,scale0=line(R,A0,B0);mn,mx,scale1=bernstein1(P)
        scale=S*S*scale0*scale1
        print('Rayleigh upper edge',A0,B0,'bounds',float(F(mn,scale)),float(F(mx,scale)),flush=True)
        assert mx*10**7 < -scale
    # Product error: two products, each <= 2 eps+eps^2; <5 eps.
    eps=F(1,10**14)
    assert 4*eps+2*eps**2<F(1,10**7)
    print('PASS: full closed parameter strip; degree',N,'; elapsed',round(monotonic()-start,3),'seconds')

if __name__=='__main__':certify()
