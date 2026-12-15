#!/usr/bin/env python3
"""Exact formal Taylor checks for the all-degree constant-defect round-pole proof.

No numerical sampling or bound on the denominator degree is used.  SymPy
checks polynomial identities in independent symbolic Taylor coefficients.
The continuation, geometric interpretation, and rational-function argument
are proved in the accompanying manuscript, not by this script.
"""
import sympy as sp


def zero(expr):
    assert sp.cancel(expr) == 0, sp.factor(expr)


def check_mixed_hessian():
    e, ez, ey, ezz, ezy, eyy = sp.symbols("e ez ey ezz ezy eyy")
    gy, gzz, gzy, gyy, hz, hzz, hzy, hyy = sp.symbols(
        "gy gzz gzy gyy hz hzz hzy hyy"
    )
    q, tau = sp.symbols("q tau", nonzero=True)
    E = sp.Matrix([[ezz,ezy,-sp.I*ez],[ezy,eyy,sp.I*ey],[-sp.I*ez,sp.I*ey,e]])
    F = sp.Matrix([
        [(q*gzz+hzz/q)/2,(q*gzy+hzy/q)/2,-sp.I*hz/q],
        [(q*gzy+hzy/q)/2,(q*gyy+hyy/q)/2,sp.I*q*gy],
        [-sp.I*hz/q,sp.I*q*gy,0],
    ])
    S = 4*gy**2*ezz+4*gy*(gzy*ez+gzz*ey)+(gyy*gzz-gzy**2)*e
    T = 4*hz**2*eyy+4*hz*(hzy*ey+hyy*ez)+(hzz*hyy-hzy**2)*e
    K = (e*(gzz*hyy+hzz*gyy-2*gzy*hzy)/4+2*ezy*gy*hz
         +ez*(gyy*hz+hzy*gy)+ey*(gzy*hz+hzz*gy))
    coefficient = sp.expand((E+tau*F).det()).coeff(tau,2)
    zero(coefficient-q**2*S/4-T/(4*q**2)-K)
    zero(E.det()-(e*(ezz*eyy-ezy**2)+ez**2*eyy+ey**2*ezz+2*ez*ey*ezy))
    print("Mixed-Hessian Fourier coefficients: PASS")


def check_residue():
    r, l = sp.symbols("r l")
    A = sp.Matrix([[0,0,1,0],[0,1,0,1],[0,r,1+r,0],
                   [0,r*(r-1),r*(r-1),2+r]])
    zero(A.charpoly(l).as_expr()-l*(l-1)*(l-2)*(l-2*r-1))
    print("Round-pole four-jet residue characteristic polynomial: PASS")


# Truncated coefficient arithmetic.  At the evaluation point t=z=1,
# x=R, y=x-1.  A Taylor coefficient indexed i is accompanied by its
# independent t derivatives at t=1.  For f=x^k a(x,t), normalize the first
# derivatives by x^(1-k) and the second derivatives by x^(2-k).
N=2
m,k=sp.symbols("m k")
var={name:sp.symbols(name+"0:"+str(N+1)) for name in
     "a at att b bt btt c ct ctt".split()}
a,at,att,b,bt,btt,c,ct,ctt=(var[name] for name in
                          "a at att b bt btt c ct ctt".split())

def add(*ps):
    return [sp.expand(sum(p[i] for p in ps)) for i in range(N+1)]

def mul(*ps):
    r=[sp.Integer(1)]+[sp.Integer(0)]*N
    for p in ps:
        r=[sp.expand(sum(r[j]*p[i-j] for j in range(i+1))) for i in range(N+1)]
    return r

def scale(p,c):
    return [c*pi for pi in p]

def shift(p,k=1):
    return [sp.Integer(0)]*k+list(p[:N+1-k])

def jets(k,a,at,att):
    X=[(k+i)*ai for i,ai in enumerate(a)]
    XX=[(k+i)*(k+i-1)*ai for i,ai in enumerate(a)]
    XT=[(k+i)*ai for i,ai in enumerate(at)]
    y=[-1,1,0]
    return [list(a),add(mul(y,X),shift(at)),X,
            add(mul(y,y,XX),scale(shift(mul(y,XT)),2),shift(att,2)),
            add(mul(y,XX),shift(X),shift(XT)),XX]

def expressions(k):
    g,gz,gy,gzz,gzy,gyy=jets(-m,a,at,att)
    h,hz,hy,hzz,hzy,hyy=jets(-m,b,bt,btt)
    e,ez,ey,ezz,ezy,eyy=jets(k,c,ct,ctt)
    S=add(scale(mul(gy,gy,ezz),4),scale(mul(gy,gzy,ez),4),
          scale(mul(gy,gzz,ey),4),mul(gyy,gzz,e),scale(mul(gzy,gzy,e),-1))
    T=add(scale(mul(hz,hz,eyy),4),scale(mul(hz,hzy,ey),4),
          scale(mul(hz,hyy,ez),4),mul(hzz,hyy,e),scale(mul(hzy,hzy,e),-1))
    K=add(scale(add(mul(e,gzz,hyy),mul(e,hzz,gyy),scale(mul(e,gzy,hzy),-2)),sp.Rational(1,4)),
          scale(mul(ezy,gy,hz),2),mul(ez,gyy,hz),mul(ez,hzy,gy),
          mul(ey,gzy,hz),mul(ey,hzz,gy))
    L=add(scale(mul(gy,hz,K),4),mul(hz,hz,S),mul(gy,gy,T))
    return S,T,K,L

def check_coefficients():
    S,T,K,L=expressions(k)
    a0,a1,a2=a; b0,b1,b2=b; c0,c1,c2=c
    at0,at1,at2=at; bt0,bt1,bt2=bt
    ct0,ct1,ct2=ct; ctt0,ctt1,ctt2=ctt
    D=at0/a0-bt0/b0
    Dp=att[0]/a0-(at0/a0)**2-btt[0]/b0+(bt0/b0)**2
    Sigma=at0/a0+bt0/b0
    I=k*(k-2*m-3)
    zero(S[0]-4*a0**2*c0*m**2*I)
    zero(T[0]-4*b0**2*c0*m**2*I)
    zero(K[0]-2*a0*b0*c0*m**2*I)
    zero(L[0])
    zero(L[1]-8*a0*b0*c0*k*m**4*(a0*b0+a0*bt0-at0*b0))
    print("Scalar indicial roots and high-order branch obstruction: PASS")
    S,T,K,L=expressions(sp.Integer(0))
    U=c0+4*c1-2*ct0
    zero(S[1]+2*a0**2*m**2*(m+1)*U)
    zero(T[1]+2*b0**2*m**2*(m+1)*U)
    zero(K[1]+a0*b0*m**2*(m+1)*U)
    # c1(t)=(2*t*c0'(t)-c0(t))/4; differentiate at t=1.
    sub={c1:(2*ct0-c0)/4,ct1:(ct0+2*ctt0)/4}
    diff=(b0**2*S[2]-a0**2*T[2]).subs(sub)
    zero(diff-m*a0**2*b0**2*(2*m*(1-D)*ct0+((m+1)*(Dp+D)+(D-1)*Sigma)*c0))
    zero(L[2].subs(sub)-m**4*a0**2*b0**2*(4*ctt0+4*ct0-((D-1)**2+1)*c0))
    print("Low-order branch first-order and Euler equations: PASS")

if __name__ == '__main__':
    check_mixed_hessian()
    check_residue()
    check_coefficients()
