import sympy as s
from math import comb
x,a,z=s.symbols('x a z')
N=5
def g(i): return 4*a if i==1 else 3*i*a
F=[s.Integer(1)]; row=[s.Integer(1)]+[s.Integer(0)]*N
for t in range(1,6):
    nxt=[0]*(N+1)
    for i,b in enumerate(row):
        if b==0:continue
        for h in range(i+1):
            v=b*comb(i,h)*z**(i-h)
            for j in range(h,-1,-1):
                nxt[j+1]+=v
                if j:v*=g(j)
    row=[s.expand(v) for v in nxt]
    F.append(s.expand(sum(row[k]*x**k for k in range(N+1))))
D=s.Poly(s.expand(s.det(s.Matrix([[F[i+j] for j in (1,2,3)] for i in (0,1,2)]))),x)
assert D.degree()==7
assert s.expand(D.coeff_monomial(x**7)+a*(3*a+z))==0
print('PASS degree 7; x^7 coefficient',s.factor(D.coeff_monomial(x**7)))
