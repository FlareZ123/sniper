"""Exact scalar and two-port symbolic certificate for the odd-regular theorem.
Python 3; SymPy only for the symbolic Kirchhoff systems/polynomial identity.
No sampling, no floating-point comparisons in assertions.
"""
from fractions import Fraction as F
from math import factorial
import sympy as sp

D=1792; M=14; eps=F(1,100); alpha=F(1,16); G=F(61,250)

def log_unit(x,n=24):
    assert 1<=x<=2
    t=(x-1)/(x+1)
    return 2*sum((t**(2*i+1)/ (2*i+1) for i in range(n)),F(0))+2*t**(2*n+1)/((2*n+1)*(1-t*t))

def log_upper(x):
    x=F(x); a=0
    assert x>=1
    while x>2: x/=2; a+=1
    return a*log_unit(F(2))+log_unit(x)

def exp_upper(x,n=24):
    assert 0<=x<n+2
    return sum((x**i/factorial(i) for i in range(n+1)),F(0))+x**(n+1)/factorial(n+1)/(1-x/F(n+2))

def scalar():
    theta=(1-F(1,D))*(1-eps-F(M,D))
    sigma=1/(D*(1-eps));assert (M-1)*sigma<F(1,2)
    L=log_upper(1/(1-eps))+log_upper(1/theta)+(M-1)*(F(1,D)+sigma*sigma)
    good=(exp_upper(M*L)-1)/M+(1-theta)/2
    ell=1-alpha-F(M,D)
    medium=1/(ell*(M+1)); bad=sum((F(1,i) for i in range(1,M+1)),F(0))/(ell*eps*D)
    large=(8*(3+F(8,3)*(1+log_upper(F(3*D,16))))+16)/D
    low=2*(3+log_upper(F(D,2)))/D
    g=good+medium+large+low
    h=bad+F(3,alpha*D)+F(12,D)+low
    assert g<G and h<G
    bound=1-F(4,D);T=F(199,100)
    hi=1/(3*T)+(2+2*G+F(1,D))/3
    def mid(w):return (F(2,3)-F(2,3*D))/w+F(2,3*D)/(2-w)+(1+2*G+F(1,D))/3
    assert bound-hi>F(1,2000)
    assert all(bound-mid(w)>F(1,2000) for w in [F(4,3),T])
    assert 1-F(26,D)>F(49,50)
    assert F(7,9)/F(49,50)<bound-F(1,2000)
    assert F(1,3)-F(284,5*D)>F(1,4)
    assert 2<=F(1,100)*D*(D-2)
    print('g,h outward ceilings /100000:',(g*100000).__ceil__(),(h*100000).__ceil__())
    print('high, moderate margins /1000000 lower:',*((x*1000000).__floor__() for x in [bound-hi,bound-mid(F(4,3)),bound-mid(T)]))

def symbolic():
    d,g=sp.symbols('d g',positive=True)
    matrices=[sp.Matrix([[d-2+g,0,-(d-2)],[0,d-2+g,-(d-2)],[-1,-1,2+g]]),sp.Matrix([[d-1+g,-(d-2),-1],[-1,2+g,-1],[-1,-(d-2),d-1]]),sp.Matrix([[d-1+g,-2,-(d-3)],[-1,d-2+g,-(d-3)],[-1,-2,3+g]])]
    vectors=[[(d*g+d+g*g-2)/((d+g)*(d+g-2)),(d-2)/((d+g)*(d+g-2)),1/(d+g)],[(d*g+d-g)/((d-1)*(d+g)),d/((d-1)*(d+g)),1/(d-1)],[(g+1)/(d+g),1/(d+g),1/(d+g)]]
    dots=[]
    for mat,v,mul in zip(matrices,vectors,[[1,1,d-2],[1,d-2,0],[1,2,d-3]]):
        assert all(sp.cancel(x)==0 for x in mat*sp.Matrix(v)-g*sp.Matrix([1,0,0]))
        dots.append(sp.factor(sum(n*x.subs(g,1)*x.subs(g,(d-2)/(d-1)) for n,x in zip(mul,v))))
    JP=sp.factor(1/(d-1)+(d-1)*dots[0]); JO=sp.factor(2*dots[1]+(d-2)*dots[2]);
    assert sp.cancel(JP-(d**5+d**4-5*d**3+6*d**2-6*d+1)/(d*(d-1)*(d+1)*(d*d-2)))==0
    assert sp.cancel(JO-JP-1/(d*(d*d-2)))==0
    A=1-1/(3*d)+2*(d-2)/(d*(d-1)*(d+1)*(d*d-2))+(d-1)*(d-3)*(d-2)/(3*d*(d+2)*(d*d+d-3))
    c=((d-1)/d+(d-2)*A)/(d*d-3)
    ell=((d-1)/d-c)/(d-2)
    assert sp.cancel(c*(d+2)-ell-A)==0
    gap=sp.factor(c*(d+1)-(JO-1/d))
    num=(d-2)*(5*d**4-9*d**3-41*d*d+13*d+58)
    den=(d+1)*(d+2)*(d*d-3)*(d*d-2)*(d*d+d-3)
    assert sp.cancel(gap-num/den)==0
    x=sp.symbols('x')
    assert all(a>0 for a in sp.Poly(num.subs(d,x+5),x).all_coeffs())
    assert all(a>=0 for a in sp.Poly((4*d**3*num-den).subs(d,x+10),x).all_coeffs())
    print('two-port Kirchhoff systems, exact dual gap and positive shifted polynomials PASS')

if __name__=='__main__':scalar();symbolic()
