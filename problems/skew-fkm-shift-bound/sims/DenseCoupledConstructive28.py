"""Exact univariate polynomial certificates for the dense coupled 2/5 cap.
Requires SymPy; every operation is rational or integral, no numerical tests.
"""
from fractions import Fraction as Q
import sympy as S

def generic_kernel():
    a,b,c,e,p,q,z=S.symbols("a b c e p q z")
    M=S.Matrix([[1,p,p*c,z],[q,1,a,p*c],[q*e,b,1,p],[0,q*e,q,1]])
    target=1-a*b+2*p*q*(a*e+b*c-c*e-1)+p*p*q*q*(c*e-1)**2+z*q*q*(2*e-b-a*e*e)
    assert S.expand(M.det()-target)==0
    t,s,m,r=S.symbols("t s m r")
    a=(t-s)/(m+1);b=m/t;c=(t-2*s)/(2*m-r+2);e=(r-1)/(t+s)
    u=m*m-2*m*r+4*m+r*r-3*r+3
    v=3*m*m-m*r+5*m-r*r+2
    p0=m*m-2*m*r+3*m+r*r-4*r+3
    q1=2*m*m-2*m*r+4*m-r*r+1
    qb=u*t*t+v*t*s+2*m*(m+1)*s*s
    qd=p0*t*t+q1*t*s+m*(m+1)*s*s
    assert S.cancel(a*e+b*c-c*e-1+qb/((m+1)*(2*m-r+2)*t*(t+s)))==0
    assert S.cancel(2*e-b-a*e*e+qd/((m+1)*t*(t+s)**2))==0
    assert S.cancel(c*e-1+((2*m-2*r+3)*t+(2*m+r)*s)/((2*m-r+2)*(t+s)))==0
    print("generic determinant and rational kernels: exact")

def coefficients():
    n,w,x=S.symbols("n w x")
    m,r,A=5*n,2*n,11*n-1
    u=m*m-2*m*r+4*m+r*r-3*r+3;v=3*m*m-m*r+5*m-r*r+2
    p=m*m-2*m*r+3*m+r*r-4*r+3;q=2*m*m-2*m*r+4*m-r*r+1
    qb=u*A*A+v*A*(w-1)+2*m*(m+1)*(w-1)**2
    qd=p*A*A+q*A*(w-1)+m*(m+1)*(w-1)**2
    beta=2*m*m/((2*m-r)*(2*m-r+1)*(2*m-r+2))
    gamma=(m+1)*beta**2/4
    eps=m**3/((3*m-2*r)*(3*m-2*r+1)*(3*m-2*r+2)*(3*m-2*r+3))
    ell=(2*m-2*r+3)*A+(2*m+r)*(w-1)
    f=S.Poly(A*A*(A-m+m*w),w)
    g=S.Poly(-beta*A*(A+1-w)*qb,w)
    D=S.Poly(gamma*A*(A+1-w)**2*ell**2,w)
    I=S.Poly(-eps*(A+1-w)*(A+2-2*w)*(A+3-3*w)*qd,w)
    c1,c2=S.Rational(8,5),S.Rational(4,5)
    g0,g1,g2,g3=[g.nth(i) for i in range(4)]
    d0,d1,d2,d3,d4=[D.nth(i) for i in range(5)]
    i0,i1,i2,i3,i4,i5=[I.nth(i) for i in range(6)]
    C0=-g0-i0/(c1*A)
    exprs={
        "-g0":-g0,"-g1":-g1,"g2":g2,"g3":g3,
        "d0":d0,"d1":d1,"-d2":-d2,"-d3":-d3,"d4":d4,
        "-i0":-i0,"i1":i1,"i2":i2,"-i3":-i3,"-i4":-i4,"i5":i5,
        "C0":C0,"C0 upper":m*A**4-C0,
        "wF reserve":f.nth(1)-C0/(c2*A*A)+g1/(c1*A)-S.Rational(1,10)*m*A*A,
        "quadratic":g2+d2/(c1*A)-S.Rational(1,25)*m*A*A,
        "cubic":g3+(d3+i3)/(c1*A)-S.Rational(1,2)*m*A,
        "quartic":d4+i4-S.Rational(1,10)*m*A,
    }
    assert len(exprs)==21
    for name,y in exprs.items():
        num,den=S.fraction(S.cancel(y))
        nn=S.Poly(num.subs(n,x+200),x)
        dd=S.Poly(den.subs(n,x+200),x)
        assert all(z>=0 for z in nn.all_coeffs()),name
        assert all(z>=0 for z in dd.all_coeffs()),name
        assert nn.nth(0)>0 and dd.nth(0)>0,name
        print(name,"positive on n>=200; degrees",nn.degree(),dd.degree())

def constants():
    n=200;A=11*n-1
    assert 1+Q(6,7)+Q(18,343)-Q(3*n+1,A)>Q(49,30)
    assert (Q(49,30)**2-1-Q(3,4*n))/2-Q(3*9*5,4*A)>Q(4,5)
    assert Q(9,10)*Q(6,5)*Q(3,11)*Q(81,25)>Q(4,5)
    assert Q(3)*Q(5,6)**2>1
    assert 5*11**4*200**5<27**200
    assert Q(201,200)**5<27
    assert 3**1000>9000*1000**9
    assert Q(1001,1000)**9<3
    print("all root comparison and mass bases: exact")

if __name__=="__main__":
    generic_kernel()
    coefficients()
    constants()
    print("PASS unscaled repaired cap A=11n-1 for m=5n,r=2n,n>=200")
