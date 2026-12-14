"""Exact certificates and regression for Dowling truncation rates.
The symbolic certificate proves three rational inequalities on the whole
positive orthant; the separate recurrence checks are finite corroboration.
Requires SymPy for the certificate; no numerical approximations.
"""
from fractions import Fraction as Q
from math import comb, factorial
from functools import lru_cache


def symbolic_certificate():
    import sympy as s
    b, g, t = s.symbols('b g t')
    a = b + g
    lam = (a-2+t)/(a-1)
    w = (b+t)/(b+1)
    wp = (b+1+t)/(b+2)
    A = lam*((a-1+t)/a+t+b*(1-t)/a)
    B = b*(b+t)*(g-3)*(t-1)/((b+1)*(b+2)*(a-1))
    C = (lam*t*(1-b)/a+(b*(1-t)+t)*(1-lam)
         +(lam+t)*(w-t)-2*w*(wp+t/(b+2)-t))
    P = A+B
    J = (a+b+t)*A-(a+b-2+t)
    R = ((a+b+t)*(A*t*(2/(b+2)-(g-2)/(a-1))
                   +P*b*t/(b+t)+C)
         +(a+b)*b**2*(g-3)/((a-1)*(b+1)*(b+2))
         +t*J*((g-3)/(a-2)+b*(g-3)/((a-1)*(b+2))))
    B0,G0,z=s.symbols('B0 G0 z', nonnegative=True)
    sub={b:B0+1,g:G0+3,t:z/(1+z)}
    for name, expr, count in [('P',P,35),('J',J,39),('R',R,195)]:
        n,d=s.fraction(s.factor(expr.subs(sub)))
        pn=s.Poly(n,B0,G0,z); pd=s.Poly(d,B0,G0,z)
        assert len(pn.terms())==count
        assert min(pn.coeffs())>0 and min(pd.coeffs())>0
        assert pd.eval({B0:0,G0:0,z:0})>0
        print(name,'positive numerator terms',count,'minimum',min(pn.coeffs()),flush=True)
    # Independently expand the harmonic expression giving A, B and C.
    X,Y=s.symbols('X Y')
    K=X*((a-1+t)/a+t+b*(1-t)/a)+t*(1-b)/a
    T=w*(1+Y)-t; Tp=wp*(1+Y+t/(b+1+t))-t
    expression=(lam*K+(b+t)*(1-lam)+(lam+t)*T
                +(1-lam)*((b+t)*Y-b*t)-2*w*Tp)
    assert s.cancel(expression-A*X-B*Y-C)==0


@lru_cache(None)
def block(s,extended):
    r=s if extended else s-1
    return tuple(factorial(s-1)*Q(s,2)**min(i,r-i)/factorial(min(i,r-i))
                 for i in range(r+1))


def mul(f,g):
    out=[Q(0)]*(len(f)+len(g)-1)
    for i,x in enumerate(f):
        for j,y in enumerate(g):out[i+j]+=x*y
    return tuple(out)


@lru_cache(None)
def flats(n,h):
    if n==0:return ((Q(1),),)
    out=[[Q(0)]*(n+1) for _ in range(n+1)]
    for s in range(1,n+1):
        w=comb(n-1,s-1)*h**(s-1)
        for k,g in enumerate(flats(n-s,h)):
            for i,v in enumerate(mul(block(s,True),g)):out[k][i]+=w*v
            for i,v in enumerate(mul(block(s,False),g)):out[k+1][i]+=w*v
    return tuple(tuple(g[:n-k+1]) for k,g in enumerate(out))


def lower(n,r,h):
    d=n-r; ff=flats(n,h)
    return tuple(sum((-1)**(k-d-1)*(ff[k][i] if i<len(ff[k]) else 0)
                     for k in range(d+1,n+1)) for i in range(r//2+1))


def regression(N=24):
    upper=first=lc=0
    for h in (Q(1),Q(2),Q(7),Q(100),Q(3,2)):
        for n in range(2,N+1):
            for r in range(1,n):
                y=lower(n,r,h)
                for i in range(1,len(y)):
                    assert 2*i*y[i]<(n+1)*y[i-1]
                    upper+=1
                    if r==n-1:
                        assert 2*i*y[i]>r*y[i-1]
                        first+=1
                if r==n-1:
                    full=y+y[:(r-1)//2+1][::-1]
                    for i in range(1,r):
                        assert full[i]**2>full[i-1]*full[i+1]
                        lc+=1
    print('strict upper',upper,'first-truncation lower',first,'strict LC',lc,flush=True)


if __name__=='__main__':
    symbolic_certificate()
    regression()
