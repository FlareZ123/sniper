"""Independent exact check of the PSL(2) shear construction in Elsholtz Q9.8.
Uses integer/rational polynomials (SymPy), not finite-field sampling.
For each normalized signed collision, a rational Bezout identity gives
C*F**d in the integer ideal of its four entries. Check every prime of C
separately by modular gcd. Thus no field or extension degree is missed.
"""
from itertools import product
from math import lcm
import sympy as sp

x = sp.Symbol('x')
F = x*(x*x+1)*(x*x+2)*(x*x+3)
A = sp.Matrix([[0,-1],[1,-1]])
B = sp.Matrix([[x,-x*x-x-1],[1,-x-1]])
I = sp.eye(2)
As = [I,A,A*A]
Bs = [I,B,(B*B).applyfunc(sp.expand)]
Xs = [I] + [(Bs[i]*As[j]).applyfunc(sp.expand)
            for i,j in product((1,2),repeat=2)]
assert A.det() == 1 and sp.expand(B.det()) == 1
assert A**3 == I and (B**3).applyfunc(sp.expand) == I
basis = sp.Matrix.hstack(*(sp.Matrix(list(C)) for C in (I,A,B,A*B)))
assert sp.expand(basis.det()+x*x*(x*x+3)) == 0

bad_primes = set()
checks = 0
max_c = 0
for i,j,r,s,sign in product(range(5),range(5),range(3),range(3),(1,-1)):
    if i > j or (i == j and r == s == 0):
        continue
    ps = [sp.Poly(p,x,domain=sp.QQ) for p in Xs[i]-sign*As[r]*Xs[j]*Bs[s]]
    g = sp.Poly(0,x,domain=sp.QQ)
    bs = []
    for p in ps:
        if p.is_zero:
            bs.append(sp.Poly(0,x,domain=sp.QQ))
        elif g.is_zero:
            g = p.monic()
            bs.append(sp.Poly(1/p.LC(),x,domain=sp.QQ))
        else:
            u,v,newg = sp.gcdex(g,p)
            bs = [u*b for b in bs]+[v]
            g = newg
    assert not g.is_zero
    assert sum((b*p for b,p in zip(bs,ps)),sp.Poly(0,x,domain=sp.QQ)) == g
    # Every root of g must be a root of F. Repeated factors harmless.
    d = max(1,g.degree())
    q,rem = divmod(sp.Poly(F**d,x,domain=sp.QQ),g)
    assert rem.is_zero
    bs = [b*q for b in bs]
    C = lcm(*(int(c.q) for b in bs for c in b.all_coeffs()))
    assert sum((C*b*p for b,p in zip(bs,ps)),sp.Poly(0,x,domain=sp.QQ)) == sp.Poly(C*F**d,x,domain=sp.QQ)
    max_c = max(max_c,C)
    for prime in sp.factorint(C):
        prime=int(prime)
        bad_primes.add(prime)
        gm = sp.Poly(0,x,modulus=prime)
        for p in ps:
            gm = sp.gcd(gm,sp.Poly(p.as_expr(),x,modulus=prime))
        assert not gm.is_zero
        assert sp.rem(sp.Poly(F**max(1,gm.degree()),x,modulus=prime),gm).is_zero
    checks += 1
assert checks == 260
# Independent literal matrices in characteristic 3, dimension 3.
C = sp.Matrix([[1,1,0],[0,1,1],[0,0,1]])
D = sp.Matrix([[1,0,0],[1,1,0],[0,1,1]])
reps=[sp.eye(3)]+[D**i*C**j for i,j in product((1,2),repeat=2)]
words={tuple(int(a)%3 for a in C**r*X*D**s) for X,r,s in product(reps,range(3),range(3))}
assert len(words)==45
print(f'PSL(2): {checks} exact normalized signed polynomial collisions excluded; max C={max_c}; bad primes={sorted(bad_primes)}')
print('PSL(3,3): 45 distinct literal products')
