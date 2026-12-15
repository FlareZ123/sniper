"""Exact certificate for the d=7,m=54 shift-cap and derivative separation.
Depends on terminal_phase81.py; sympy==1.14.0. No floating-point decisions.
"""
from fractions import Fraction
from math import comb, factorial, prod
import sympy as sp
from terminal_phase81 import cleared, u


def primitive_polynomial(d,m):
    p,_=cleared(d,m)
    den,integer=p.clear_denoms()
    content,P=integer.set_domain(sp.ZZ).primitive()
    assert den>0 and content>0 and P.degree()==4*d+6
    return P,Fraction(int(content),int(den))


def mult(d,m,h):
    # G0^4/R = (m!)^-4 product_(h=1)^m (u+h)^mult(h)
    return 4-(3 if h<=d else 1 if h<=2*d else 0)-(3 if h==m else 2 if h==m-1 else 1 if h==m-2 else 0)


def endpoint(d,m,c,P):
    """Integer coefficient vector, up to the positive rational scale in main."""
    C=m+c;D=4*d+6;N=4*m
    assert P.degree()==D
    assert sum(mult(d,m,h) for h in range(1,m+1))+D==N
    ps=P.shift(c)
    a=[int(ps.nth(i))*C**i for i in range(D+1)]
    # (1-w)^D P(c+C*w/(1-w))
    b=[sum(a[i]*(-1)**(j-i)*comb(D-i,j-i) for i in range(j+1)) for j in range(D+1)]
    for h in range(1,m+1):
        for _ in range(mult(d,m,h)):
            b=[(c+h)*(b[i] if i<len(b) else 0)+(m-h)*(b[i-1] if i else 0) for i in range(len(b)+1)]
    assert len(b)==N+1
    return b


def literal_homogeneous(d,m,C,w):
    """Independent 24-permutation normalized homogeneous determinant."""
    from itertools import permutations
    q=(2*d,d,d,0);s=w-1
    M=[[Fraction(prod(C+h*s for h in range(i-j,m+q[i]-q[j])),factorial(m+q[i]-q[j]-i+j)) for j in range(4)] for i in range(4)]
    return factorial(4*m)*sum((-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))*prod(M[i][p[i]] for i in range(4)) for p in permutations(range(4)))


def derivative_minorant(d,m,P):
    """Lower polynomial for (m+u)P'/P-D + sum mult(h)(m-h)/(u+h).
    On P>0,u>=0 multiply by positive P*den to clear denominators.
    Group h's only to make the lower certificate smaller; all weights >=0.
    """
    D=4*d+6;x=sp.Poly(u+m,u,domain=sp.ZZ)
    den=sp.Poly(1,u,domain=sp.ZZ);num=sp.Poly(0,u,domain=sp.ZZ)
    i=1
    while i<=m:
        j=min(m,i+i//20)
        S=sum(mult(d,m,h)*(m-h) for h in range(i,j+1))
        if S:
            f=sp.Poly(u+j,u,domain=sp.ZZ)
            num=num*f+S*den;den*=f
        i=j+1
    return (x*P.diff()-D*P)*den+P*num


def nonnegative_halfline(P,strict=False):
    """Eight exact half-unit Mobius intervals [0,4], then Taylor tail."""
    n=P.degree();count=0
    for j in range(8):
        a=sp.Rational(j,2);c=list(reversed(P.set_domain(sp.QQ).shift(a).all_coeffs()))
        b=[sum(c[i]*sp.Rational(1,2)**i*comb(n-i,l-i) for i in range(l+1)) for l in range(n+1)]
        assert min(b)>=0 and max(b)>0
        if strict and j>0:assert b[0]>0
        if strict:assert b[-1]>0
        count+=len(b)
    tail=P.shift(4).all_coeffs()
    assert min(tail)>=0 and max(tail)>0
    if strict:assert tail[-1]>0
    return count+len(tail)


def main():
    d,m=7,54;N=4*m
    P,scale=primitive_polynomial(d,m)
    assert P.eval(0)==0 and P.diff().eval(0)>0
    count=nonnegative_halfline(P,True)
    D=derivative_minorant(d,m,P)
    assert D.degree()==67
    count+=nonnegative_halfline(D)
    assert count==927
    scale*=Fraction(factorial(N),factorial(m)**4)
    for c in (0,1):
        b=endpoint(d,m,c,P);C=m+c
        for w in (Fraction(0),Fraction(1,5),Fraction(1,2),Fraction(1),Fraction(2)):
            val=scale*sum(v*w**j for j,v in enumerate(b))
            assert val==literal_homogeneous(d,m,C,w)
        if c==0:
            assert [j for j,v in enumerate(b) if v<0]==[7]
            assert b[0]==0 and b[1]>0 and b[-1]==0
        else:
            assert b[-1]==0
            f=[scale*v/C**N for v in b]
            assert all(v>=N*(C-1) for v in f[:-1])
            smallest=min(f[:-1])
            assert int(smallest)==17113748128020513692716482303901
    print('927 exact nonnegative coefficients prove root positivity and the derivative gate on all u>0 at cap 54.')
    print('Ten independent literal homogeneous determinant evaluations; unique negative endpoint index at cap 54: 7.')
    print('Cap 55: all 216 non-top endpoint reserves >=11664, top=0; original unscaled integer conductor applies.')
    print('Exact least real and integer cap: 55.')


if __name__=='__main__':main()
