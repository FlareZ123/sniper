#!/usr/bin/env python3
"""Exact scalar certificate for the two-variable near-triple obstruction.

The finite pair census checks two coefficients of the polynomial residual
R(e,T(e)), NOT collision instances. No floating arithmetic is used.
The optional --symbolic check reconstructs the Gaussian coefficient identities
from first principles (requires SymPy). The finite census uses stdlib only.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import factorial, prod
from itertools import combinations
import argparse


def trim(p):
    p = list(p)
    while p and not p[-1]: p.pop()
    return p


def add(*ps):
    out = [F(0)] * max(map(len, ps), default=0)
    for p in ps:
        for i, x in enumerate(p): out[i] += x
    return trim(out)


def scale(p, x):
    return trim([a * x for a in p])


def mul(p, q):
    if not p or not q: return []
    out = [F(0)] * (len(p)+len(q)-1)
    for i, x in enumerate(p):
        for j, y in enumerate(q): out[i+j] += x*y
    return trim(out)


def divmod_poly(p, q):
    p = trim(p); q = trim(q)
    if not q: raise ZeroDivisionError
    out = [F(0)] * max(0, len(p)-len(q)+1)
    while len(p) >= len(q):
        k = len(p)-len(q); a = p[-1]/q[-1]; out[k] = a
        for i, x in enumerate(q): p[k+i] -= a*x
        p = trim(p)
    return trim(out), p


def gcd_poly(p, q):
    while q: p, q = q, divmod_poly(p, q)[1]
    return scale(p, F(1)/p[-1]) if p else []


def nth(p, k): return p[k] if k < len(p) else F(0)


@lru_cache(None)
def kj(l):
    sig = (-1)**(l+1); z = F(sig, 2**l)
    k = F(l*(2**(l-1)-sig), 2**l+sig)
    j = F(3*l*l,4)*z*((3*l+1)*z-3*l+1)/(1+z)**3
    return k, j


@lru_cache(None)
def jets(l):
    # Derivatives of log(x^l+sigma*(1-x)^l) at x=2/3.
    # l=2 gives the leading y factor, 2x-1, as well.
    sig = (-1)**(l+1)
    c = [F(1)]
    for k in range(1,6):
        c.append(F(3**k * prod(range(l-k+1,l+1)),factorial(k))
                 * F(2**(l-k)+sig*(-1)**k,2**l+sig) if k <= l else F(0))
    log = [F(0)]
    for k in range(1,6):
        log.append(c[k]-sum((j*log[j]*c[k-j] for j in range(1,k)),F(0))/k)
    return tuple(log[k]*factorial(k) for k in range(1,6))


def affine_jets(l, m, base=()):
    k1,j1=kj(l); k2,j2=kj(m); det=k1*j2-k2*j1
    assert det != 0, (l,m)
    b0, bS, u, v = {},{},{},{}
    for i in (2,4,5):
        y = jets(2)[i-1]; x = (-1)**(i-1)*factorial(i-1)*F(3,2)**i
        q1,q2=jets(l)[i-1],jets(m)[i-1]
        b0[i]=(j2*q1-j1*q2)/(2*det)
        bS[i]=(-k2*q1+k1*q2)/det
        u[i]=x-b0[i]
        v[i]=y+4*x-5*b0[i]-12*bS[i]
        for z in base:
            kz,jz=kj(z)
            v[i] += jets(z)[i-1]-2*kz*b0[i]-jz*bS[i]
    return b0,bS,u,v


def residual_coeffs(aff, r):
    """Return A,B,C of R=A(e)S^2+B(e)S+C(e), at exact r."""
    b0,bS,u,v=aff
    a,a4,a5=(b0[i]+r*bS[i] for i in (2,4,5))
    d,d4,d5=(bS[i] for i in (2,4,5))
    u,u4,u5=(u[i] for i in (2,4,5))
    v,v4,v5=(v[i] for i in (2,4,5))
    alpha=[r/6-F(1,12),F(1,8),-F(1,8)]
    beta0=[-a/9+2*a4/729-2*r/3+F(1,6), F(1),-F(5,8),F(3,8)]
    p=add(scale(beta0,F(1,18)),scale(alpha,4*a/27-F(11,18)))
    qbar=2*a/81-d/162+d4/6561-F(5,36)
    q0=[-4*a*a/243+8*a*a4/19683-8*a*r/81+5*a/54-7*a4/2187+a5/6561+r*r/2+2*r*v/81-11*r/36-v/54+v4/6561-F(2,9),
        4*a/27+2*r*u/81+3*r/8-u/54+u4/6561+v/54-F(47,48),
        -5*a/54-3*r/8+u/54-v/54-F(5,96),
        a/18-u/54,-F(3,32)]
    delta1=[-10*d4/2187+d5/2187+4*v/27-F(13,6),4*u/27]
    delta0=[(-10*v4+v5)/2187-F(2,3),(-10*u4+u5)/2187]
    aa=mul(alpha,alpha)
    A=add(scale(p,F(1,6)),scale(alpha,-qbar))
    B=add(mul(aa,delta1),scale(mul(alpha,q0),-1),mul(p,beta0))
    C=mul(aa,delta0)
    assert len(A)==4 and A[-1]==F(1,288)
    assert len(B)==7 and B[-1]==-F(1,256)
    assert len(C)<=6
    return A,B,C


def polynomial_residual(aff, r):
    A,B,C=residual_coeffs(aff,r)
    T,rem=divmod_poly(scale(B,-1),A)
    assert len(T)==4 and T[-1]==F(9,8)
    residual=add(C,scale(mul(T,rem),-1))
    assert len(residual)<=6
    return residual


def top_two(aff):
    """The two coefficients are of degree at most two in r (see proof)."""
    r0,r1,rm=(polynomial_residual(aff,F(r)) for r in (0,1,-1))
    out=[]
    for k in (5,4):
        a,b,c=(nth(p,k) for p in (r0,r1,rm))
        out.append(trim([a,(b-c)/2,(b+c)/2-a]))
    return out


def pair_check(l,m,base=()):
    aff=affine_jets(l,m,base)
    f,g=top_two(aff)
    return gcd_poly(f,g)==[F(1)]


def symbolic():
    import sympy as s
    # Local Gaussian integral in z=L^(-1/2), t=(x-x0)/z.
    # phi0=2 log x+log(1-x), u=log(1-x)-log x; b_k arbitrary derivatives.
    t,j,H,e,S,r=s.symbols('t j H e S r')
    b=s.symbols('b1:9'); x=s.Rational(2,3)
    phi=lambda k: factorial(k-1)*(2*(-1)**(k-1)/x**k-1/(1-x)**k)
    tilt=lambda k: factorial(k-1)*(-1/(1-x)**k-(-1)**(k-1)/x**k)
    phase=[0]+[phi(k+2)*t**(k+2)/factorial(k+2)+b[k-1]*t**k/factorial(k) for k in range(1,9)]
    ex=[s.Integer(1)]
    for n in range(1,9):
        ex.append(s.expand(sum(k*phase[k]*ex[n-k] for k in range(1,n+1))/n))
    def moment(k): return 0 if k%2 else s.factorial2(k-1)*s.Rational(2,27)**(k//2)
    I=[s.Integer(1)]+[s.expand(sum(c*moment(m[0]) for m,c in s.Poly(ex[2*n],t).terms())) for n in range(1,5)]
    log=[0]
    for n in range(1,5):
        log.append(s.expand(I[n]-sum((k*log[k]*I[n-k] for k in range(1,n)),s.Integer(0))/n))
    shift={b[k-1]:b[k-1]+j*tilt(k) for k in range(1,9)}
    lam=[0]+[s.expand((log[n].subs(shift,simultaneous=True)-log[n]).subs(b[0],3*(H+3)/2)) for n in range(1,5)]
    Rj=[s.Integer(1)]
    for n in range(1,5):
        Rj.append(s.expand(sum(k*lam[k]*Rj[n-k] for k in range(1,n+1))/n))
    G=[H]+[s.expand(-s.Rational(2,3)*(Rj[i+1].subs(j,1)+Rj[i+1].subs(j,2))) for i in range(1,4)]
    FF=[1]+[s.expand((8*Rj[i].subs(j,e)+Rj[i].subs(j,e+3))/9) for i in range(1,4)]
    a,d,u,v=s.symbols('a d u v')
    a4,d4,u4,v4=s.symbols('a4 d4 u4 v4')
    a5,d5,u5,v5=s.symbols('a5 d5 u5 v5')
    b2=a*H+d*S+u*e+v
    b3=3*b2+s.Rational(81,2)*(S+1)+s.Rational(81,2)*(r+s.Rational(1,3))*H
    sub={b[1]:b2,b[2]:b3,b[3]:a4*H+d4*S+u4*e+v4,b[4]:a5*H+d5*S+u5*e+v5}
    for k in (6,7,8):
        ak,dk,uk,vk=s.symbols(f'a{k} d{k} u{k} v{k}')
        sub[b[k-1]]=ak*H+dk*S+uk*e+vk
    G=[s.expand(g.subs(sub,simultaneous=True)) for g in G]
    FF=[1]+[s.expand(f.subs(sub,simultaneous=True)) for f in FF[1:]]
    c=s.cancel((G[1]-S)/H-FF[1])
    A2=s.expand(G[2]/H-c*G[1]/H-FF[2]); A3=s.expand(G[3]/H-c*G[2]/H-FF[3])
    alpha=s.expand(A2.coeff(H,2)); beta=s.expand(A2.coeff(H,1))
    p=s.expand(A3.coeff(H,3)); q=s.expand(A3.coeff(H,2)); d0=s.expand(G[2].subs(H,0))
    # Compare every coefficient to the compact formula, including q0.
    al=-e**2/8+e/8+r/6-s.Rational(1,12)
    bt=3*e**3/8-5*e**2/8+e-a/9+2*a4/729-2*r/3+s.Rational(1,6)
    pp=bt/18+al*(4*a/27-s.Rational(11,18))
    qb=2*a/81-d/162+d4/6561-s.Rational(5,36)
    q0=(-4*a*a/243+8*a*a4/19683-8*a*r/81+5*a/54-7*a4/2187+a5/6561
        +r*r/2+2*r*v/81-11*r/36-v/54+v4/6561-s.Rational(2,9)
        +e*(4*a/27+2*r*u/81+3*r/8-u/54+u4/6561+v/54-s.Rational(47,48))
        +e**2*(-5*a/54-3*r/8+u/54-v/54-s.Rational(5,96))
        +e**3*(a/18-u/54)-3*e**4/32)
    dd=4*d*S*S/27+S*((-10*d4+d5)/2187+4*(u*e+v)/27-s.Rational(13,6)) + ((-10*u4+u5)*e-10*v4+v5)/2187-s.Rational(2,3)
    expected=[(alpha,al),(beta,bt+S/6),(p,pp),(q,q0+S*(4*d*al/27+qb)),(d0,dd)]
    assert all(s.expand(a-b)==0 for a,b in expected)
    assert s.expand(c-(2*b2/27+H*(e/2-s.Rational(1,3))-3*e*e/4+3*e/4-1+r))==0
    # Confirm the complete coefficient formulas, not merely sampled jets.
    RR=s.Poly(s.expand(alpha**2*d0-alpha*S*q+S*p*beta),S)
    assert RR.degree()==2
    a2,b2_,c2=RR.all_coeffs()
    assert s.expand(a2-(p/6-alpha*qb))==0
    assert s.Poly(a2,e).LC()==s.Rational(1,288) and s.degree(a2,e)==3
    assert s.Poly(b2_,e).LC()==-s.Rational(1,256) and s.degree(b2_,e)==6
    assert s.degree(c2,e)<=5
    # General rational r-dependence: H slope changes by S slope*r.
    a0,a40,a50=s.symbols('a0 a40 a50')
    rsub={a:a0+d*r,a4:a40+d4*r,a5:a50+d5*r}
    aa,bb,cc=[s.Poly(s.expand(x.subs(rsub,simultaneous=True)),e) for x in (a2,b2_,c2)]
    assert s.degree(aa.as_expr(),r)==0
    T,rem=s.div(-bb,aa)
    # C-T*rem, not C+T*rem.
    res=s.Poly(s.expand(cc.as_expr()-T.as_expr()*rem.as_expr()),e)
    assert res.degree()<=5
    assert all(s.degree(res.nth(k),r)<=2 for k in (4,5))
    print('PASS general exact Gaussian coefficient identities and r-degree bound')


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--max-length',type=int,default=32)
    ap.add_argument('--symbolic',action='store_true'); ap.add_argument('--base',type=int,nargs='*',default=[])
    args=ap.parse_args()
    if args.symbolic: symbolic()
    failures=[]; count=0
    for l,m in combinations(range(2,args.max_length+1),2):
        count+=1
        if not pair_check(l,m,args.base): failures.append((l,m))
    print(f'pairs={count} base={args.base} top-two coprime={count-len(failures)} exceptions={failures}')
    if failures: raise SystemExit(1)

if __name__=='__main__': main()
