#!/usr/bin/env python3
"""Exact rational diagnostics for the analytic finite-rank interpolation.

No numerical root test is used as a proof.  The unbounded identity and the
local analytic argument are proved in the accompanying manuscript.
"""
from fractions import Fraction as R


def poch(Q, n):
    z = R(1)
    for i in range(1, n+1):
        z *= 1-Q**i
    return z


def cs(Q, E, n):
    # C_j = [x^j] 1/((x;Q)_inf (-x/E;Q)_inf).
    a = 1/E
    ps = [poch(Q, j) for j in range(n+1)]
    return [sum(((-a)**l / (ps[l]*ps[j-l]) for l in range(j+1)), R(0))
            for j in range(n+1)]


def mul(a,b,cap):
    out = [R(0)]*min(cap+1,len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b[:max(0,cap+1-i)]):
            out[i+j] += x*y
    return out


def phi_exact(Q,E,D,u):
    delta=Q**(D-1)
    C=cs(Q,E,D)
    s=u*delta/E
    out=R(0)
    prod=R(1)
    for j in range(D+1):
        cj=sum(((-1)**l*Q**(l*(l-1)//2)*s**l*C[j-l]/poch(Q,l)
                for l in range(j+1)), R(0))
        out+=(-E*u)**j*prod*cj
        prod*=Q**j-Q*delta
    assert prod==0
    return out


def p_eval(q,E,D,z):
    if D==0:
        return R(1)
    a,b=R(1),1+(E-1)*z+z*z
    for i in range(2,D+1):
        a,b=b,(1+(E-1)*q**(i-1)*z+z*z)*b+(q**(i-1)-1)*(1+E*q**(i-2))*z*z*a
    return b


def f_coeffs(Q,E,N):
    C=cs(Q,E,N)
    return [(-E)**j*Q**(j*(j-1)//2)*C[j] for j in range(N+1)]


def phi_series(Q,E,N,K):
    # [u^n delta^k] via literal interpolation, independent of shifted-F formula.
    C=cs(Q,E,N)
    g=[[R(0)]*(N+1) for _ in range(K+1)]
    prod=[R(1)]
    for j in range(N+1):
        for l in range(min(j,K,N-j)+1):
            v=(-E)**j*(-1)**l*Q**(l*(l-1)//2)*C[j-l]/(E**l*poch(Q,l))
            for r,p in enumerate(prod[:K-l+1]):
                g[r+l][j+l]+=p*v
        prod=mul(prod,[Q**j,-Q],K)
    return g


def shift_formula(Q,E,N,K):
    # General coefficient [delta^n] as a finite combination of shifted F.
    F=f_coeffs(Q,E,N)
    G=[[R(0)]*(N+1) for _ in range(K+1)]
    p=[R(1)]
    for r in range(K+1):
        for l in range(K-r+1):
            pref=(-1)**r*Q**(r*(r-1)//2+2*r+l*(l-1))/(poch(Q,r)*poch(Q,l))
            for k,pk in enumerate(p):
                for n in range(2*l,N+1):
                    G[r+l][n]+=pref*pk*Q**(-k*l+(l-k)*(n-2*l))*F[n-2*l]
        p=mul(p,[-Q**(-r),R(1)],K)
    return G


def low_orders(Q,E,N):
    F=f_coeffs(Q,E,N)
    get=lambda n:F[n] if n>=0 else R(0)
    A=E-1
    d=(1-Q)*(1-Q*Q)
    g1=[(A*Q*get(n-1)+(1-E*Q)*Q**(n-2)*get(n-2))/(1-Q) for n in range(N+1)]
    g2=[(Q**5*Q**(-2*n)-(Q**5+Q**4)*Q**(-n)+Q**4)*get(n)/d
         +(-Q+Q**2*Q**(n-2))*get(n-2)/(1-Q)**2
         +Q**2*Q**(2*(n-4))*get(n-4)/d for n in range(N+1)]
    return [F,g1,g2]


def main():
    exact=coeff=low=res=0
    for q in map(R,[2,3,4,5,7]):
        Q=1/q
        for E in [R(2),R(3),R(5),R(7,2),q]:
            for D in range(1,11):
                for u in map(R,[-3,-1,0,1,2,7]):
                    assert phi_exact(Q,E,D,u)==p_eval(q,E,D,-Q**(D-1)*u)
                    exact+=1
            N,K=16,6
            G=phi_series(Q,E,N,K)
            assert G==shift_formula(Q,E,N,K)
            coeff+=(N+1)*(K+1)
            assert G[:3]==low_orders(Q,E,N)
            low+=3*(N+1)
            F=G[0]
            f=lambda n:F[n] if n>=0 else R(0)
            A=E-1; d=(1-Q)*(1-Q*Q)
            for n in range(N+1):
                v=(Q*A*(Q*E-1/E)*f(n-2)+(Q*Q-A*Q**3-Q/E)*Q**(n-2)*f(n-2)
                   +A*(Q/E-E*Q*Q)*Q**(n-3)*f(n-3))/d
                assert v==G[2][n]
            low+=N+1
            if E==q:
                for n in range(N+1):
                    assert G[1][n]==f(n-1)
                    assert G[2][n]==f(n-2)/(1+Q)-(Q**2*Q**(n-2)*f(n-2)
                      +(1-Q)*Q**(n-3)*f(n-3))/(1-Q*Q)
                res+=2*(N+1)
    print(f"PASS {exact} finite interpolation, {coeff} general Taylor, {low} low-order, {res} resonance identities")

if __name__=='__main__':
    main()
