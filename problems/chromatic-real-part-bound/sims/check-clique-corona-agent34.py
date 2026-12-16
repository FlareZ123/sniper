import sympy as s
x=s.symbols('x')
p=1+6*x+7*x*x+x**3
q=1+3*x+x*x
f=s.Poly(p**3+3*x*p*q*q+x*x*q**3,x)
assert tuple(reversed(f.all_coeffs()))==(1,21,166,642,1314,1437,805,213,25,1)
seq=s.sturm(f.as_expr(),x)
assert [s.degree(z,x) for z in seq]==list(range(9,-1,-1))
minus=[s.sign(s.Poly(z,x).LC())*(-1)**s.degree(z,x) for z in seq]
plus=[s.sign(s.Poly(z,x).LC()) for z in seq]
assert minus==[-1,1,-1,1,-1,-1,1,-1,1,-1]
assert plus==[1,1,1,1,1,-1,-1,-1,-1,-1]
def var(xs):return sum(a!=b for a,b in zip(xs,xs[1:]))
assert var(minus)-var(plus)==7
assert s.gcd(f,f.diff()).degree()==0
print('12-vertex block-graph clique corona: exactly seven real and two nonreal rank roots PASS')
