#!/usr/bin/env python3
"""Exact polynomial diagnostic for the repeated-block resonance exclusion.
Needs sympy. Analytic remainder and lattice extraction are in the written proof.
"""
from fractions import Fraction as Q
from math import comb
from sympy import Poly, symbols, QQ

N=4; E,H=symbols('e H')
def P(x=0): return Poly(x,E,H,domain=QQ)
zero=P(); one=P(1); e=P(E); h=P(H)
def smul(a,b,n=N):
    return [sum((a[i]*b[k-i] for i in range(k+1) if i<len(a) and k-i<len(b)),zero) for k in range(n+1)]
def sinv(a):
    assert a[0]==one
    out=[one]
    for k in range(1,len(a)): out.append(-sum((a[i]*out[k-i] for i in range(1,k+1)),zero))
    return out

def log_jet(l):
    # Taylor coefficients of F_l at y0=1/3, divided by its value.
    sig=(-1)**(l+1); z=Q(sig,2**l)
    a=[Q(comb(l,k),2**k)*(Q(3,2)**k+z*(-3)**k)/(1+z) if k<=l else Q(0) for k in range(2*N+1)]
    assert a[0]==1
    b=[Q(0)]
    for k in range(1,2*N+1):
        b.append(a[k]-sum((i*b[i]*a[k-i] for i in range(1,k)),Q(0))/k)
    return b

def log_j(tail):
    K=Q(0); J=Q(0); ell=[Q(0)]*(2*N+1)
    for l in tail:
        sig=(-1)**(l+1); z=Q(sig,2**l)
        K+=Q(l*(2**(l-1)-sig),2**l+sig)
        J+=Q(3*l*l,4)*z*((3*l+1)*z-3*l+1)/(1+z)**3
        ll=log_jet(l)
        ell=[x+y for x,y in zip(ell,ll)]
    assert ell[1]==Q(3,2)*K
    return K,J,ell

def powers(j,n):
    if n==0:return j
    if n==1:return j*(j+1)*Q(1,2)
    if n==2:return j*(j+1)*(2*j+1)*Q(1,6)
    if n==3:return (j*(j+1))**2*Q(1,4)
    if n==4:return j*(j+1)*(2*j+1)*(3*j*j+3*j-1)*Q(1,30)
    raise ValueError(n)

def ratio_binom(j,a):
    logs=[zero]
    for k in range(1,N+1):
        second=sum((comb(k,s)*(-1)**s*(a+1)**(k-s)*powers(j,s) for s in range(k+1)),zero)*Q(1,2**k)
        logs.append((powers(j,k)-second)*Q((-1)**(k+1),k))
    out=[one]
    for k in range(1,N+1): out.append(sum((i*logs[i]*out[k-i] for i in range(1,k+1)),zero)*Q(1,k))
    return out

def p_series(j,a,w):
    moments=[[one]+[zero]*N]
    for i in range(2*N):
        inv=[(-(a+2+i))**k*Q(1,3**(k+1)) for k in range(N+1)]
        moments.append(smul(moments[-1],smul([one,j+1+i],inv)))
    out=[zero]*(N+1)
    for k in range(2*N+1):
        for r in range(N+1):
            v=sum((moments[i][r]*comb(k,i)*Q(2,3)**(k-i)*(-2)**i for i in range(k+1)),zero)
            if r==0 and k>0: assert v==zero
            out[r]+=v*w[k]
    assert out[0]==one
    return out

def coeff_H(p,k): return P(sum(c*E**i for (i,j),c in p.terms() if j==k))
def deg_e(p): return p.degree(E)
def lead_e(p): return p.coeff_monomial(E**p.degree(E))

def test(base,tau):
    K0,J0,L0=log_j(base); K0+=2; J0+=12
    for k in range(1,2*N+1): L0[k]+=Q((-1)**(k+1)*3**k,k)
    k,jt,Lt=log_j(tau); z=jt/(2*k); m=(h-e-1-2*K0)*Q(1,2*k)
    logw=[P(L0[i])+m*Lt[i] for i in range(2*N+1)]
    w=[one]
    for k_ in range(1,2*N+1):w.append(sum((i*logw[i]*w[k_-i] for i in range(1,k_+1)),zero)*Q(1,k_))
    a=e+4; p0inv=sinv(p_series(zero,a,w)); rr={}
    for jj in (P(1),P(2),e,e+3):
        rr[str(jj.as_expr())]=smul(smul(p_series(jj,a,w),p0inv),ratio_binom(jj,a))
        assert rr[str(jj.as_expr())][1]==jj*(3*jj-5-2*h)*Q(1,4)
    g=[-Q(2,3)*(rr['1'][k_]+rr['2'][k_]) for k_ in range(1,N+1)] # H*g
    f=[(8*rr['e'][k_]+rr['e + 3'][k_])*Q(1,9) for k_ in range(N+1)]
    K=(h-e-1)*Q(1,2); ell2=2*logw[2]
    cinf=-e*e*Q(1,4)+(K+Q(3,4))*e-K*Q(2,3)+ell2*Q(8,27)-2+z
    S=P(J0)-z*(e+1+2*K0)
    assert g[0]==h and g[1]-cinf*g[0]-h*f[1]==S
    A2=g[2]-cinf*g[1]-h*f[2]
    A3=g[3]-cinf*g[2]-h*f[3]
    aa=coeff_H(A2,3); b=coeff_H(A2,2); pp=coeff_H(A3,4); q=coeff_H(A3,3)
    d0=coeff_H(g[2],0)
    assert deg_e(aa)==2 and lead_e(aa)==Q(-1,8)
    assert deg_e(b)==3 and lead_e(b)==Q(3,8)
    assert deg_e(pp)==3 and lead_e(pp)==Q(1,48)
    assert deg_e(q)==4 and lead_e(q)==Q(-3,32)
    assert deg_e(d0)<=2
    if z==0: assert deg_e(d0)<=1
    R=aa*aa*d0-aa*S*q+S*pp*b
    if S!=zero:
        assert deg_e(R)==6+deg_e(S)
        assert lead_e(R)==-lead_e(S)/256
    print('base',base,'block',tau,'z',z,'degree d0',deg_e(d0),'degree R',deg_e(R),'leading R',lead_e(R) if R!=zero else 0,flush=True)

if __name__=='__main__':
    for base,tau in [([], [3]),([], [5]),([], [7]),([], [2,3,3,3]),([4,5],[2,3,3,3]),([3,5],[7,9]),([2],[2,4])]:test(base,tau)
    print('PASS 7 exact repeated-block polynomial resonance checks')
