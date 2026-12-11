"""Exact polynomial large-d exclusion for rational-leading affine-center candidates."""
import sympy as S
from math import gcd,isqrt
from fractions import Fraction as F
from affine_lattice5 import coeff,Q

def poly_bound(P,d,minimum=2049):
    p=S.Poly(P,d,domain=S.QQ)
    if p.is_zero:raise AssertionError('zero polynomial')
    sign=1 if p.LC()>0 else -1
    p*=sign
    # For exact positivity of all coefficients after shift: evaluate Taylor coefficients at M.
    coeffs=p.all_coeffs()
    M=minimum
    while True:
        q=p.shift(M)
        if all(x>=0 for x in q.all_coeffs()) and q.TC()>0:return M,sign
        M*=2

def rational_cut(c,h,e,flip,verbose=False):
    n,al,be,ga,kl=coeff(c,h,e,flip);assert Q.n==1
    d,U=S.symbols('d U');j=(h*d+e)/c
    A=2*d*d-2*d+1;L=4*d-3;T=A-L;R=(3*d-1)*(2*d-2*j-1);W=T*R
    X=A-j*L;Y=A+(d-j)*L;T0=T*X*Y;base=j*(d-j)*L*L
    egrid=-3*j*j-4*j-flip*(8*j+4)
    Z=S.Rational(al.a.numerator,al.a.denominator)*d+S.Rational(be.a.numerator,be.a.denominator)
    k=S.Poly(base+A*(egrid+d*Z),d,domain=S.QQ)
    v,r=S.div(S.Poly(T0-L*k.as_expr(),d,domain=S.QQ),S.Poly(A,d,domain=S.QQ));assert r.is_zero
    k=k.as_expr();v=v.as_expr()
    W=S.expand(W)
    D=W-k if flip else k
    PN=W*d*d*U+v if flip else W*d*d*U-v
    UN=PN-d*d*U*D if flip else d*d*U*D
    B2=-2*d*j-d+2*j;B1=-2*d*d+2*d*j+3*d+2*j-2;B0=4*d-4*j-2
    C3=-j*(d-j);C2=d*j+d-j*j-2*j;C1=-d+2*j+1
    # Work in bivariate polynomial ring with rationals to avoid expression blowup.
    p=lambda x:S.Poly(x,d,U,domain=S.QQ)
    pn=p(PN);un=p(UN);den=p(D)
    P=(p(A)*pn-p(L)*den)*un**2+(p(B2)*pn**2+p(B1)*pn*den+p(B0)*den**2)*un + p(C3)*pn**3+p(C2)*pn**2*den+p(C1)*pn*den**2-den**3
    deg=P.degree(d)
    top=S.Poly(sum(cf*U**j for (i,j),cf in P.terms() if i==deg),U)
    assert top.degree()==3 and top.nth(1)==top.nth(0)==0,(c,h,e,flip,top)
    assert top.nth(3)!=0
    rr=-top.nth(2)/top.nth(3)
    # root equals predicted -K lambda/gamma; check this exactly.
    assert rr==S.Rational((-kl.a/ga.a).numerator,(-kl.a/ga.a).denominator),(rr,-kl.a/ga.a)
    assert rr<=0 or rr.q!=1,(c,h,e,flip,rr)
    M=max(1,int(S.ceiling(rr)))
    cutoff=2049
    for u in range(1,M):
        B,sg=poly_bound(P.as_expr().subs(U,u),d)
        cutoff=max(cutoff,B)
    pshift=S.Poly(P.as_expr().subs(U,U+M),U)
    a=1 if top.LC()>0 else -1
    for C in pshift.all_coeffs():
        B,sg=poly_bound(C,d)
        assert sg==a
        cutoff=max(cutoff,B)
    if verbose:print('symbolic',c,h,e,flip,'degree',deg,'Ulimit',rr,'shift',M,'d_cut',cutoff,flush=True)
    return cutoff

if __name__=='__main__':
    import sys
    print(rational_cut(*map(int,sys.argv[1:]),verbose=True))
