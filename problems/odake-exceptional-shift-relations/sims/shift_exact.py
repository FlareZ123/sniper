#!/usr/bin/env python3
"""Exact small-instance checks of the bounded-band connection construction.
Requires SymPy (tested 1.14). No quadrature or floating point.
"""
import argparse
from functools import lru_cache
import sympy as s

x, y, z = s.symbols('x y z')
Q = s.QQ
P = lambda f: s.Poly(f, x, domain=Q)


def poly_coeffs(f, n):
    return [f.nth(i) for i in range(n)]


def solve_band(ell, m, d, n, u, v, M, residual, C, w, Hden, Hnum, energies):
    """Use only old basis polynomials and target rational operator to solve.
    v is used solely for an independent direct-Casoratian comparison afterward.
    """
    a, b = max(0, n-d), n+m
    old = [u(j) for j in range(a, b+1)]
    qr = [q.div(M) for q in old]
    rr = [residual(q) for q, _ in qr]
    def project(f):
        rem = f.rem(C)
        for h in range(C.degree()-1,ell-1,-1):
            rem -= rem.nth(h)*w(h-ell)
        assert rem.is_zero or rem.degree()<ell
        return f-rem, rem
    projected = [project(q) for q, _ in qr]
    # all coefficients of Euclidean remainders and cleared eigen-residuals
    rd = max([0] + [int(r.degree()) for r in rr if r]) + 1
    cols = [poly_coeffs(r, m) + poly_coeffs(low,ell) + poly_coeffs(h, rd)
            for (_, r), (_, low), h in zip(qr, projected, rr)]
    B = s.Matrix(cols).T
    # The normalized kernel is solved from the exact Gram determinant.
    G = B[:, :-1].T * B[:, :-1]
    rhs = -B[:, :-1].T * B[:, -1]
    sol = G.inv(method='DM') * rhs if G.rows else s.zeros(0, 1)
    coeff = list(sol) + [s.S.One]
    assert B * s.Matrix(coeff) == s.zeros(B.rows, 1)
    F = sum((c * u for c, u in zip(coeff, old)), P(0))
    assert F == M * v(n), (ell, m, d, n)
    # The compact square determinant: m-ell divisibility rows, ell flag rows,
    # and min(n,d) spectral coefficient rows. Apply the spectral factors once
    # downward, collecting the next coefficient before each step.
    def spectral_rows(f):
        vals=[]
        for k in range(n,-1,-1):
            if k<min(n,d):
                den=s.prod(energies(k)-energies(i) for i in range(k+1,n+1))
                vals.append(f.nth(ell+k)/den)
            if k:
                h=Hnum(f)-energies(k)*Hden*f
                f,rem=h.div(Hden)
                assert rem.is_zero
        return list(reversed(vals))
    Bsquare=s.Matrix([poly_coeffs(r,m)[ell:]+poly_coeffs(low,ell)+spectral_rows(f)
                      for (_,r),(f,low) in zip(qr,projected)]).T
    assert Bsquare.rows==Bsquare.cols-1
    assert Bsquare* s.Matrix(coeff)==s.zeros(Bsquare.rows,1)
    assert Bsquare[:,:-1].det(method='domain-ge')!=0 or not Bsquare.rows
    # The same expression is the unique polynomial solution of the direct
    # downward monic expansion. This check is independent of the kernel solve.
    f = M * v(n)
    for c, u in zip(reversed(coeff), reversed(old)):
        assert f.nth(u.degree()) == c
        f -= c * u
    assert f.is_zero
    return len(old)


@lru_cache(None)
def lag_xi(d, alpha):
    return P(s.assoc_laguerre(d, alpha-1, -x)).monic()


@lru_cache(None)
def lag_pol(d, alpha, n):
    Xi = lag_xi(d, alpha)
    X1 = lag_xi(d, alpha+1)
    p = P(s.assoc_laguerre(n, alpha-1, x))
    return (X1*p - Xi*p.diff()).monic()


def lag_operator(d, alpha):
    # target parameter alpha; F = 2(A/Xi), A=Xi1 f'-Xi1' f.
    # B = -2*x*Xi/Xi1*(d/dx + (alpha+1-x)/x - Xi'/Xi).
    # H-E after clearing Xi*Xi1 has exactly the expression below.
    Xi, X1 = lag_xi(d, alpha), lag_xi(d, alpha+1)
    X, c1 = P(x), P(alpha+1-x)
    def R(f):
        A = X1*f.diff() - X1.diff()*f
        return -4*(X*Xi*A.diff() + c1*Xi*A - 2*X*Xi.diff()*A)
    return Xi*X1,R


def lag_checks(max_n):
    count=0
    for d, alpha in [(0,s.Rational(3,2)), (1,s.Integer(1)),
                     (2,s.Rational(5,2)), (3,s.Integer(3))]:
        U,V = lag_xi(d,alpha),lag_xi(d,alpha+1)
        H = lag_pol(d,alpha,0)*lag_pol(d,alpha+1,0)
        M = P(x)*U*U*H
        N = V*V*H
        target=alpha+1
        C=V*V*lag_pol(d,target,0)
        X1=lag_xi(d,target+1)
        w=lambda j:(X1*P(x**j)-V*P(x**j).diff()).monic()
        den,Hnum=lag_operator(d,target)
        E=lambda k:4*k
        for n in range(max_n+1):
            u=lambda j:lag_pol(d,alpha,j)
            v=lambda j:lag_pol(d,alpha+1,j)
            R=lambda f:Hnum(f)-E(n)*den*f
            assert R(v(n)).is_zero, (d,alpha,n)
            solve_band(d,M.degree(),N.degree(),n,u,v,M,R,C,w,den,Hnum,E)
            count+=1
        print('Laguerre d,alpha',d,alpha,'PASS',flush=True)
    return count


@lru_cache(None)
def mp_poly(a,n):
    # MP(phi=pi/2), monic. Recurrence: p_(n+1)=x*p_n - n(n+2a-1)/4*p_(n-1).
    if n==0: return P(1)
    if n==1: return P(x)
    return P(x)*mp_poly(a,n-1) - s.Rational(n-1,4)*(n+2*a-2)*mp_poly(a,n-2)


@lru_cache(None)
def mp_xi(a,d):
    return mp_poly(1-a,d)


def half(f, sign):
    return f.as_expr().subs(x,x+sign*s.I/2).expand()


@lru_cache(None)
def mp_q(a,d,n):
    # 1-step type-I Casoratian, r1=-i*(a-1/2-i*x), r2=i*(a-1/2+i*x),
    # from Odake 1907.12218 eqs (4.13),(4.15); scalar omitted.
    xi,p=mp_xi(a,d),mp_poly(a,n)
    return P(s.expand(half(xi,1)*(a-s.Rational(1,2)+s.I*x)*half(p,-1)
                         +half(xi,-1)*(a-s.Rational(1,2)-s.I*x)*half(p,1))).monic()


def mp_T(a,d):
    f=mp_xi(a,d)
    return P(s.expand(half(f,1)*half(f,-1)))


def mp_operator(a,d):
    # shifted Hamiltonian, source (3.42)/(4.19); V(x)=a-1/2+i*x for M=1.
    xi,X1=mp_xi(a,d),mp_xi(a+s.Rational(1,2),d)
    xp,xm=half(xi,1),half(xi,-1)
    X1e=X1.as_expr()
    V=a-s.Rational(1,2)+s.I*x
    Vc=a-s.Rational(1,2)-s.I*x
    den=xp*xm*X1e
    def R(f):
        f=f.as_expr()
        term1=V*xp*xp*(X1e*f.subs(x,x-s.I)-X1e.subs(x,x-s.I)*f)
        term2=Vc*xm*xm*(X1e*f.subs(x,x+s.I)-X1e.subs(x,x+s.I)*f)
        return P(s.expand(term1+term2))
    return P(s.expand(den)),R


def mp_checks(max_n):
    count=0
    for a,d in [(s.Integer(3),2),(s.Integer(5),4)]:
        U,V=mp_T(a,d),mp_T(a+1,d)
        H=mp_q(a,d,0)*mp_q(a+1,d,0)
        M=P(x*x+(a-s.Rational(1,2))**2)*U*H
        N=V*H
        C=V*mp_q(a+1,d,0)
        def w(j):
            A=a+1
            xi=mp_xi(A,d); p=P(x**j)
            return P(s.expand(half(xi,1)*(A-s.Rational(1,2)+s.I*x)*half(p,-1)
                              +half(xi,-1)*(A-s.Rational(1,2)-s.I*x)*half(p,1))).monic()
        den,Hnum=mp_operator(a+1,d)
        E=lambda k:2*k
        for n in range(max_n+1):
            u=lambda j:mp_q(a,d,j)
            v=lambda j:mp_q(a+1,d,j)
            R=lambda f:Hnum(f)-E(n)*den*f
            assert R(v(n)).is_zero,(a,d,n)
            solve_band(d,M.degree(),N.degree(),n,u,v,M,R,C,w,den,Hnum,E)
            count+=1
        print('Meixner-Pollaczek a,d',a,d,'PASS',flush=True)
    return count


def conductor_checks():
    count=0
    for S,P0 in [(2*x,x*x+s.Rational(1,4)),
                 (2*x-s.Rational(1,2),(x+s.Rational(1,4))**2),
                 (s.Rational(5,2)*x,x*x+s.Rational(9,16)),
                 (s.Rational(13,6)*x,x*x+s.Rational(25,144))]:
        D=y*y-S*y+P0
        assert s.expand(D-D.xreplace({x:y,y:x}))==0
        # Repeated Xi roots, including branch point x=0 for W and x=+/-1 for AW.
        for Xi in [1,x,x*x,(x-1)**2,(x+1)**3,x**2*(x-1)**2,
                   (x-2)*(x+3)**2,(x*x+1)**2]:
            T=s.resultant(Xi,D,x)
            for f in [1,y,y*y+3,y**3-2*y+1,y**5+3*y**2]:
                rem=s.Poly(T*f,y).rem(s.Poly(D,y)).as_expr()
                r1=s.expand(rem).coeff(y,1)
                assert s.rem(r1,Xi,x)==0, (S,P0,Xi,f)
                count+=1
    print('Quadratic divided-difference conductor PASS',count,flush=True)
    return count


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--max-n',type=int,default=5)
    p.add_argument('--skip-mp',action='store_true')
    args=p.parse_args()
    n=conductor_checks()+lag_checks(args.max_n)
    if not args.skip_mp:
        n+=mp_checks(args.max_n)
    print('ALL EXACT CHECKS PASS',n)
