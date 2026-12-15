#!/usr/bin/env python3
"""Exact local coefficient checks for shared-pole/critical-divisor removability.

All Taylor coefficients and pole orders are symbolic. The analytic continuation,
monodromy, valuation and global geometric arguments are in the manuscript.
"""
import sympy as sp

N=2
m,k,Q,Qp=sp.symbols('m k Q Qp')
q=sp.symbols('q',nonzero=True)
var={name:sp.symbols(name+'0:'+str(N+1)) for name in 'a at att b bt btt c ct ctt'.split()}
a,at,att,b,bt,btt,c,ct,ctt=(var[name] for name in 'a at att b bt btt c ct ctt'.split())

def zero(x):
    assert sp.cancel(x)==0,sp.factor(x)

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
    return [list(a),add(scale(X,q),shift(at)),X,
            add(scale(XX,q*q),scale(shift(XT),2*q),shift(att,2),scale(shift(X),Q)),
            add(scale(XX,q),shift(XT)),XX]

def expressions(k,n=None):
    if n is None:n=m
    g,gz,gy,gzz,gzy,gyy=jets(-m,a,at,att)
    h,hz,hy,hzz,hzy,hyy=jets(-n,b,bt,btt)
    e,ez,ey,ezz,ezy,eyy=jets(k,c,ct,ctt)
    S=add(scale(mul(gy,gy,ezz),4),scale(mul(gy,gzy,ez),4),scale(mul(gy,gzz,ey),4),mul(gyy,gzz,e),scale(mul(gzy,gzy,e),-1))
    T=add(scale(mul(hz,hz,eyy),4),scale(mul(hz,hzy,ey),4),scale(mul(hz,hyy,ez),4),mul(hzz,hyy,e),scale(mul(hzy,hzy,e),-1))
    K=add(scale(add(mul(e,gzz,hyy),mul(e,hzz,gyy),scale(mul(e,gzy,hzy),-2)),sp.Rational(1,4)),scale(mul(ezy,gy,hz),2),mul(ez,gyy,hz),mul(ez,hzy,gy),mul(ey,gzy,hz),mul(ey,hzz,gy))
    L=add(scale(mul(gy,hz,K),-4*q),mul(hz,hz,S),scale(mul(gy,gy,T),q*q))
    J=add(mul(e,ezz,eyy),scale(mul(e,ezy,ezy),-1),mul(ez,ez,eyy),mul(ey,ey,ezz),scale(mul(ez,ey,ezy),2))
    return S,T,K,L,J

def check_equal_poles():
    S,T,K,L,J=expressions(k)
    a0,a1,a2=a;b0,b1,b2=b;c0,c1,c2=c
    ct0,ct1,ct2=ct;ctt0,ctt1,ctt2=ctt
    d=at[0]/a0-bt[0]/b0
    sig=at[0]/a0+bt[0]/b0
    dp=att[0]/a0-(at[0]/a0)**2-btt[0]/b0+(bt[0]/b0)**2
    p=Q/q;pp=Qp/q-p*p;Z=d+p/2;Zp=dp+pp/2;sch=pp/2-p*p/4
    I=k*(k-2*m-3)
    zero(S[0]-4*a0*a0*c0*m*m*q*q*I)
    zero(T[0]-4*b0*b0*c0*m*m*q*q*I)
    zero(K[0]-2*a0*b0*c0*m*m*q*q*I)
    zero(L[0])
    zero(L[1]-8*a0*a0*b0*b0*c0*k*m**4*q**3*Z)
    zero(J[0]-4*c0**3*k**3*(k-1)*q*q)
    S,T,K,L,J=expressions(sp.Integer(0))
    U=Q*c0+8*c1*q*q+4*q*ct0
    zero(S[1]+a0*a0*m*m*(m+1)*U)
    zero(T[1]+b0*b0*m*m*(m+1)*U)
    zero(K[1]+a0*b0*m*m*(m+1)*U/2)
    c1expr=-(Q*c0+4*q*ct0)/(8*q*q)
    c1prime=sp.diff(c1expr,ct0)*ctt0+sp.diff(c1expr,c0)*ct0+sp.diff(c1expr,q)*Q+sp.diff(c1expr,Q)*Qp
    subs={c1:c1expr,ct1:c1prime}
    target=2*m*Z*ct0+(-(m+1)*Zp+(3*m+1)*sch+(3*m+1)*p*Z/2-Z*sig)*c0
    zero((b0*b0*S[2]-a0*a0*T[2]).subs(subs)+m*a0*a0*b0*b0*target)
    zero(L[2].subs(subs)-4*m**4*a0*a0*b0*b0*q*q*(ctt0-p*ct0/2-(Z*Z+p*p/4)*c0/4))
    print('Equal-order general polar-curve Taylor identities and determinant: PASS')


def check_simple_critical():
    a0,b0,c0,kap=sp.symbols('a b c kap')
    # g_y=x*a, h_z=x*b; x=y-f(z), q=-f'(z), leading jets:
    # g_yy=a, g_zy=q*a, g_zz=kap*q*q*a;
    # h_zz=q*b, h_zy=b, h_yy=kap*b/q.
    gz2=kap*q*q*a0;gy2=a0;gzy=q*a0
    hz2=q*b0;hy2=kap*b0/q;hzy=b0
    ez=c0*k*q;ey=c0*k;ezz=c0*k*(k-1)*q*q;eyy=c0*k*(k-1);ezy=c0*k*(k-1)*q
    S=4*a0*a0*ezz+4*a0*(gzy*ez+gz2*ey)+(gy2*gz2-gzy*gzy)*c0
    T=4*b0*b0*eyy+4*b0*(hzy*ey+hy2*ez)+(hz2*hy2-hzy*hzy)*c0
    K=c0*(gz2*hy2+hz2*gy2-2*gzy*hzy)/4+2*ezy*a0*b0+ez*(gy2*b0+hzy*a0)+ey*(gzy*b0+hz2*a0)
    J=c0*(ezz*eyy-ezy*ezy)+ez*ez*eyy+ey*ey*ezz+2*ez*ey*ezy
    I=4*k*k+4*kap*k+kap-1
    zero(S-a0*a0*c0*q*q*I)
    zero(T-b0*b0*c0*I)
    zero(K-c0*q*a0*b0*((kap*kap-1)/4+2*k*(k+1)))
    zero(K.subs(kap,(1-4*k*k)/(4*k+1))-12*c0*q*a0*b0*k*k*(k+1)*(3*k+1)/(4*k+1)**2)
    zero(J-4*c0**3*k**3*(k-1)*q*q)
    print('Shared simple critical leading indicial and determinant identities: PASS')


def check_nonshared_pole():
    S,T,K,L,J=expressions(sp.Integer(0),sp.Integer(0))
    a0,a1,a2=a;b0,b1,b2=b;c0,c1,c2=c
    ct0,ct1,ct2=ct
    U=Q*c0+8*c1*q*q+4*q*ct0
    zero(S[1]+a0*a0*m*m*(m+1)*U)
    zero(K[0]);zero(K[1])
    expr=K[2].subs(c1,-(Q*c0+4*q*ct0)/(8*q*q))
    zero(expr-a0*m*(m+1)*c0*(btt[0]-Q*bt[0]/q)/4)
    print('Nonshared pole regular conjugate-profile restriction: PASS')


if __name__=='__main__':
    check_equal_poles()
    check_simple_critical()
    check_nonshared_pole()
