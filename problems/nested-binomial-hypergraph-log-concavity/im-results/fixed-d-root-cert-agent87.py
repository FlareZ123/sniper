"""Exact finite checks for fixed-d eventual roots (not an asymptotic proof)."""
from math import comb, gcd, sin, pi
import sympy as sp

def transport():
    b,N=sp.symbols('b N')
    for k in range(3,9):
        q=k*b/(1-b)
        v=-(k-1)*(1+b)/(2*(1-b))
        L,H=sp.S.One,sp.S.One
        for _ in range(k):
            L=sp.cancel(b*sp.diff(L,b)+(N*q+v)*L)
            H=sp.cancel(b*sp.diff(H,b)+(N*(q+k)+v)*H)
        num,den=sp.fraction(sp.cancel(L-b**k*H))
        assert not den.has(N)
        assert den.subs(b,0)!=0
        P=sp.Poly(num,N)
        assert P.degree()<=k-2
        for (p,),c in P.terms():
            assert sp.rem(c,b**p,b)==0
        print(f'transport k={k}: principal and subprincipal cancel; residual divisible by b^p for every N^p',flush=True)

def exact_h(t,d):
    M=t*d; E=t*(d-1)
    B=[comb(comb(t+n,t),d) for n in range(M+1)]
    C=[(-1)**j*comb(M+1,j) for j in range(M+1)]
    a=[sum(C[j]*B[n-j] for j in range(n+1)) for n in range(M+1)]
    assert a[E+1:]==[0]*t and a[:E+1]==a[:E+1][::-1]
    assert a[0]==0 and a[1]>0 and a[E-1]>0 and a[E]==0
    return a[:E]

def exact_sign(a,p,q):
    g=gcd(p,q);p//=g;q//=g
    v=a[-1];scale=1
    for c in reversed(a[:-1]):
        scale*=q
        v=v*p+c*scale
    return (v>0)-(v<0)

def phase_cert(t,d):
    E=t*(d-1); a=exact_h(t,d)
    den=10**8; theta=pi/d
    prev=0
    for j in range(1,E//2+1):
        beta=(j*pi+(d-1)*theta/2)/(d*t+1)
        n=den if j==E//2 else round(den*sin(beta)/sin(theta+beta))
        assert prev<n<=den
        s=exact_sign(a,-n**d,den**d)
        assert s==(-1)**j,(t,d,j,n,s)
        prev=n
    print(f'finite exact certificate t={t}, d={d}: {E//2} rational sign nodes, {E-1} distinct real nonpositive roots (by reciprocity and IVT)',flush=True)

if __name__=='__main__':
    transport()
    for d in range(3,7):
        for t in (32,64,96):
            phase_cert(t,d)
