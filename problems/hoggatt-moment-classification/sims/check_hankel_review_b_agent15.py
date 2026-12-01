"""Independent exact checks for Agent 15 Hoggatt Review B (SymPy required)."""
import sympy as s
from fractions import Fraction
from functools import lru_cache

D, T = s.symbols("d t")

@lru_cache(None)
def H(n, k):
    p = s.Integer(1)
    for i in range(1, k+1):
        for j in range(1, n-k+1):
            p *= (D+i+j-1)/s.Integer(i+j-1)
    return s.Poly(p,D).as_expr()

@lru_cache(None)
def A(n):
    return s.expand(sum(H(n,k) for k in range(n+1)))

P = (D**9+18*D**8+83*D**7-214*D**6-2605*D**5-5602*D**4
     -1235*D**3-3490*D**2-10068*D-1080)
expected = [s.Integer(2), (D-1)*(D+1),
            D**2*(D-1)**2*(D+1)**2*(3*D+2)/72,
            -D**4*(D-1)**3*(D+1)**3*(D+2)*P/74649600]
for m, e in enumerate(expected, 1):
    q=s.factor(s.Matrix(m,m,lambda i,j:A(i+j+1)).det(method="domain-ge"))
    assert s.expand(q-e)==0
    print(m,q)
assert all(c>0 for c in s.Poly(P.subs(D,T+5),T).all_coeffs())

@lru_cache(None)
def a(d,n):
    h=1
    total=1
    for k in range(n):
        p=Fraction(h)
        for j in range(d):
            p*=Fraction(n-k+j,k+j+1)
        assert p.denominator==1
        h=p.numerator
        total+=h
    return total

for d, e in [(3,[2,8,88,2832,202112,-115894592]),
             (4,[2,15,700,163385,-2220868988])]:
    ds=[s.Matrix(m,m,lambda i,j:a(d,i+j+1)).det()
        for m in range(1,len(e)+1)]
    assert ds==e
    print(d,ds)

@lru_cache(None)
def h(d,n,k):
    z=Fraction(1)
    for i in range(1,k+1):
        for j in range(1,n-k+1):
            z*=Fraction(d+i+j-1,i+j-1)
    return z

@lru_cache(None)
def c(d,n):
    return (2 if n%2 else 1)*h(d,n,n//2)

for d in [1,2,3,7,30,100,1000]:
    for n in range(1,31):
        lhs=c(d,n-1)*c(d,n+1)/c(d,n)**2
        rhs=Fraction(2*(d+n),d+n//2) if n%2==0 else Fraction(d+n,4*n)
        assert lhs==rhs
        assert Fraction(a(d,n),c(d,n))<=1+2*Fraction(n,d)
        for k in range(1,n//2+1):
            v=Fraction(1)
            for z in range(k,n-k+1):
                v*=Fraction(z,d+z)
            assert h(d,n,k-1)/h(d,n,k)==v
    for N in [5,9,15,25]:
        r=Fraction(N,d+N)
        K=(1+r)/(1-r)
        if 4*r>1:
            continue
        for i in range(1,N+1,2):
            for j in range(i+2,N+1,2):
                t=(j-i)//2
                m=(i+j)//2
                e=(t*t-(t%2))//4
                assert Fraction(a(d,m)**2,a(d,i)*a(d,j))<=K*K*(4*r)**(2*e)
print("exact rectangle ratios, central curvature, and entry bounds passed")

for n in range(19):
    p=s.Poly(A(n),D)
    l=n//2
    expected=l**3+2*l if n%2==0 else Fraction(l*(l+1)*(2*l+1),2)
    actual=p.nth(p.degree()-1)/p.LC() if p.degree() else 0
    assert actual==expected
print("first-order expansions passed")
