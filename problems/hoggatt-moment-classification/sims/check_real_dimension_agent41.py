"""Exact witnesses and low-degree limiting obstructions to continuous dimension.
No numerical roots are used. SymPy supplies exact rational Sturm counting.
"""
from fractions import Fraction as Q
import sympy as sp
x,d=sp.symbols('x d')

def H(k,l,dim):
    z=Q(1)
    for u in range(1,k+1):
        for v in range(1,l+1):
            z*=1+dim/Q(u+v-1)
    return z

def poly(n,k,p,q,dim):
    return sp.Poly(sum(sp.Rational(H(k+q*i,n-k-(q-p)*i,dim))*x**i
                       for i in range((n-k)//(q-p)+1)),x,domain=sp.QQ)

for n,k,p,q,dim,expected in [(8,0,1,2,Q(101,100),6),(20,1,1,2,Q(5,4),17)]:
    f=poly(n,k,p,q,dim)
    assert f.gcd(f.diff()).degree()==0
    count=f.count_roots(-sp.oo,0)
    assert count==expected
    assert all(c>0 for c in f.all_coeffs())
    st=f.sturm()
    signs0=[sp.sign(g.eval(0)) for g in st]
    signsm=[sp.sign(g.LC())*(-1)**g.degree() for g in st]
    def variations(s):
        s=[i for i in s if i]; return sum(a!=b for a,b in zip(s,s[1:]))
    assert variations(signsm)-variations(signs0)==count
    print(f'n={n}, k={k}, p={p}, q={q}, d={dim}: degree={f.degree()}, negative={count}, nonreal={f.degree()-count}')
    print('Sturm degrees:',[g.degree() for g in st]); print('signs at -inf, 0:',signsm,signs0)

J=1+3*x+6*x**2/(d+1)+12*x**3/((d+1)**2*(d+2))
D=108*(d-1)**2*(3*d**2+4*d-8)/((d+1)**4*(d+2)**2)
assert sp.factor(sp.discriminant(J,x)-D)==0
print('limiting cubic discriminant:',sp.factor(D))
