import sympy as s
from itertools import product
x=s.symbols('x', real=True); I=s.I; h=I/2

def poly(n,b,c):
    B=b+s.conjugate(b)+c+s.conjugate(c)
    S=b+s.conjugate(b); Z=b+s.conjugate(c)
    return s.Poly(s.expand(I**n/s.factorial(n)*sum(s.rf(-n,j)*s.rf(n+B-1,j)*s.rf(b+I*x,j)*s.rf(S+j,n-j)*s.rf(Z+j,n-j)/s.factorial(j) for j in range(n+1))),x)

def shifted(p,h): return p.as_expr().subs(x,x+h)

def pair(d,e,a,b):
    p=poly(d,1-s.conjugate(a),b); q=poly(e,a,1-s.conjugate(b))
    D=s.Poly(s.expand(I*((s.conjugate(b)-s.Rational(1,2)-I*x)*(a-s.Rational(1,2)+I*x)*shifted(p,h)*shifted(q,-h)-(b-s.Rational(1,2)+I*x)*(s.conjugate(a)-s.Rational(1,2)-I*x)*shifted(p,-h)*shifted(q,h))),x)
    delta=s.re(a-b); eta=s.im(a-b); C=e-d+2*delta
    assert s.expand(shifted(D,h)-shifted(D,-h)-I*(d+e+1)*C*p.as_expr()*q.as_expr())==0
    if C==0:
        assert D.degree()<=0
        assert D.is_zero == (eta==0 and delta.q==1)
    elif not p.is_zero and not q.is_zero:
        if p.degree()==d and q.degree()==e:
            assert D.degree()==p.degree()+q.degree()+1
    return p,q,D

if __name__=='__main__':
    count=0
    for d,e in product(range(5),repeat=2):
        for eta in [0,s.Rational(1,3)]:
            delta=s.Rational(d-e,2); a=5+delta+I*eta; b=s.Integer(5)
            pair(d,e,a,b); count+=1
    for d,e in [(0,1),(1,0),(2,3),(3,2),(4,1),(1,4),(1,1),(2,2),(4,4),(3,3)]:
        for delta in [s.Rational(-7,4),s.Rational(-1,4),s.Rational(1,4),s.Rational(7,4)]:
            pair(d,e,5+delta+I/3,s.Integer(5)); count+=1
    print('Exact identities and cross-energy cases:',count)
