"""Exact rational certificate and symbolic identities for MO 518328 extension."""
import itertools
from fractions import Fraction as Q
import sympy as sp

def det(A):
    n=len(A)
    return sum(((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))) * product(A[i][p[i]] for i in range(n)) for p in itertools.permutations(range(n)))
def product(xs):
    result=Q(1)
    for x in xs: result *= x
    return result

def coefficients(A):
    return [sum(det([[A[i][j] for j in S] for i in S]) for S in itertools.combinations(range(len(A)),k)) for k in range(1,len(A)+1)]

def B_of(r,e,g):
    return [[Q(1),r,-g,-g],[r,Q(1),-g*e,-g*e],[-g,-g,Q(1),r],[-g*r,-g*r,r,Q(1)]]

def delta(cs):
    a,b,c,d=cs
    return a*b*c-c*c-a*a*d
r,e,g=Q(3,4),Q(1,8),Q(999,1000)
B=B_of(r,e,g)
D=[512,1,64,8]
for k in range(1,5):
    minors=[det([[B[i][j] for j in S] for i in S]) for S in itertools.combinations(range(4),k)]
    assert min(minors)>0
    print('min principal minor of order',k,'=',min(minors))
for A in (B,[[D[i]*B[i][j] for j in range(4)] for i in range(4)]):
    cs=coefficients(A)
    print('characteristic coefficients:',*[str(c) for c in cs])
    print('Delta3:',delta(cs))
    assert min(cs)>0
assert delta(coefficients(B))>0
assert delta(coefficients([[D[i]*B[i][j] for j in range(4)] for i in range(4)]))<0
r,e,L,N,M,s=sp.symbols('r e L N M s',real=True)
a=1-r; h=r-e; A=1-r*r
B=sp.Matrix([[1,r,-1,-1],[r,1,-e,-e],[-1,-1,1,r],[-r,-r,r,1]])
C=B[1:,1:]-B[1:,0]*B[0,1:]
assert (C-sp.Matrix([[A,h,h],[-a,0,-a],[-r*a,0,a]])).applyfunc(sp.expand)==sp.zeros(3)
q=sp.Poly((s*sp.eye(3)+sp.diag(1,L,N)*C).det(),s)
b1,b2,b3=[sp.expand(x) for x in q.all_coeffs()[1:]]
assert sp.expand(b1-(A+a*N))==0
assert sp.expand(b2-(h*a*L+a*(A+r*h)*N))==0
assert sp.expand(b3-h*a*a*(1+r)*L*N)==0
expr=h*a*(A-r*a*N)*L+a*(A+r*h)*N*(A+a*N)
assert sp.expand(b1*b2-b3-expr)==0
p=sp.Poly((s*sp.eye(4)+sp.diag(M,1,L,N)*B).det(method='domain-ge'),s)
c1,c2,c3,c4=p.all_coeffs()[1:]
assert sp.expand(sp.Poly(c1*c2*c3-c3*c3-c1*c1*c4,M).coeff_monomial(M**3)-(b1*b2-b3))==0
print('symbolic cubic and leading quartic certificates passed')
