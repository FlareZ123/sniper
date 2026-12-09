import sympy as s
from fractions import Fraction as Q
q,r,x,a,b=s.symbols('q r x a b')
qi=lambda n:sum(q**j for j in range(n))
F=lambda n,i:q**i*x+qi(i)*a+q**i*qi(n-i)*b
P=lambda n:x*s.prod(F(n,i) for i in range(1,n)) if n else s.Integer(1)
for n in range(3,9):
    g=[F(n,i) for i in range(1,n)]; K=g[0]*g[-1];H=(g[0]+b*q**n)*(q*g[-1]+a)
    t=qi(n-2); z=q**(n-2); c=a*b*q*z*t; Ap=H-q*K
    for p in (K-c-a*b*q*(z*z+z*t+t*t),Ap-q*c-a*b*q**2*z*z, (Ap-q*c)*(K-c)-q*c*c):
        d=s.Poly(p.subs(q,1+r),x,a,b,r)
        assert min(d.coeffs())>=0
    if n<=5:
        d=s.Poly((P(n+1)*P(n-1)-q*P(n)**2).subs(q,1+r),x,a,b,r)
        assert min(d.coeffs())>=0
    print('n',n,'curvature checks pass',flush=True)
assert Q(4,5)<Q(81,100)
assert Q(9,10)+Q(1,12)<1
print('all-order row sum bound:',Q(9,10)+Q(1,12))
