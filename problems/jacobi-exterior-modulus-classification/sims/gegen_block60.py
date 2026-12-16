"""Exact symbolic certificates for unbounded-degree Conjecture 11.4 blocks."""
import sympy as s
k,r,t = s.symbols('k r t')
a=3+2*t
L=k+a-1

def poly_positive(expr,v,shift):
    p=s.Poly(s.expand(expr.subs(v,v+shift)),v,t)
    assert all(c>=0 for c in p.coeffs()), (v,shift,expr)
    return len(p.terms())

def A(n,j):
    return (2**j*s.prod(n-i for i in range(2*j))/s.factorial(j)
          *s.prod(a+n+i for i in range(2*j))
          /(s.prod(a+1+2*i for i in range(2*j))*s.prod(a+1+2*i for i in range(j))))

def Q(m,den):
    return s.cancel(den*sum((k+1)**2*L**2*A(k,j)*A(k,m-j)
                  -k*k*(L+1)**2*A(k-1,j)*A(k+1,m-j) for j in range(m+1)))

def low_quadratic():
    den=(a+1)**4*(a+3)**2*(a+5)*(a+7)
    P=[s.Poly(s.expand((Q(m,den)*k**(4*(2-m))).subs(k,k+9)),k,t) for m in range(3)]
    checked=negative=0
    for mon in set().union(*(set(p.monoms()) for p in P)):
        x,y,z=[p.coeff_monomial(mon) for p in P]
        assert x>=0 and z>=0
        if y<0:
            assert 2*x*z>=y*y,(mon,x,y,z)
            negative+=1
        checked+=1
    print('low: k>=9, half of u^2 coefficient suffices;',checked,'monomials;',negative,'discriminant tests')

def prodspan(x,n):
    return s.prod(x+i for i in range(n)) if n>=0 else 1/s.prod(x+i for i in range(n,0))

def ratio(e,d):
    if e-2*d<0:return s.S(0)
    F=s.Integer(4)**e*s.Integer(2)**d*prodspan(2*r+1,e)/prodspan(r+1,d)/s.factorial(e-2*d)
    F*=prodspan(a+2*r,e)*prodspan(a+4*r,e+2*d)
    F/=s.Integer(2)**(3*d)*prodspan((a+1)/2+2*r,2*d)*prodspan((a+1)/2+r,d)
    return s.factor(F)

def convolution(e1,e2,m):
    return sum(ratio(e1,d)*ratio(e2,m-d) for d in range(m-e2//2,e1//2+1))

def top(e,m):
    return s.factor((2*r+e+1)**2*convolution(e,e,m)-(2*r+e)**2*convolution(e-1,e+1,m))

def check_tail(expr,shift):
    n,d=s.fraction(s.factor(expr))
    scalar,fs=s.factor_list(d,r,t)
    assert scalar>0
    for f,mul in fs:
        p=s.Poly(f,r,t)
        assert p.total_degree()==1 and p.coeff_monomial(r)==4 and p.coeff_monomial(t)==2,(f,mul)
        shift_i=(p.coeff_monomial(1)-3)/2
        assert shift_i.is_integer and shift_i<=-1 and shift+shift_i>=0 and mul<=2,(f,mul,shift)
    return poly_positive(n,r,shift)

def high_pairs():
    for e,shift,first in [(0,4,-4),(1,3,-2)]:
        Qs={m:top(e,m) for m in range(first,e+1)}
        for m in range(first,e,2):
            c1=check_tail(Qs[m],shift)
            c2=check_tail(Qs[m]+Qs[m+1],shift)
            print('tail: parity',e,'r>=',shift,'offset pair',m,m+1,'numerator monomials',c1,c2)
        if e==0:print('tail: even highest coefficient',check_tail(Qs[0],shift))

if __name__=='__main__':
    low_quadratic()
    high_pairs()
