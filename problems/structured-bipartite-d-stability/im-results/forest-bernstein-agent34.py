"""Exact coefficient certificate for the 2-by-2 L-incidence theorem.
Python 3 + SymPy. No floating-point operations or numerical root isolation.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb
import sympy as s
r,x,y,z,X,Y,Z=s.symbols('r x y z X Y Z')
h=1-r*r
B=s.Matrix([[1,r,1,1],[r,1,z/x,0],[x,x,1,r],[y,0,r,1]])
m={S:s.cancel(B.extract(S,S).det()) for k in range(2,5)
   for S in combinations(range(4),k)}
m4=m[(0,1,2,3)]
P=lambda *args:tuple(sorted(args))
fs={}
for i in [0,1]:
    j,k,l=[v for v in range(4) if v!=i]
    f=m[P(i,j)]*m[P(i,k,l)]+m[P(i,k)]*m[P(i,j,l)]+m[P(i,l)]*m[P(i,j,k)]-m4
    fs['A'+str(i)]=s.cancel(x*f)
for i,j in [(0,1),(0,2),(0,3),(1,3)]:
    k,l=[v for v in range(4) if v not in (i,j)]
    f=(m[P(i,j)]*sum(m[S] for S in m if len(S)==3)
       +m[P(i,j,k)]*(m[P(i,l)]+m[P(j,l)])
       +m[P(i,j,l)]*(m[P(i,k)]+m[P(j,k)])
       -2*m[P(i,j,k)]*m[P(i,j,l)]-2*m4)
    fs['C'+str(i)+str(j)]=s.cancel(x*f)
d=s.symbols('d0:4')
a1=sum(d)
a2=sum(m[S]*s.prod(d[i] for i in S) for S in m if len(S)==2)
a3=sum(m[S]*s.prod(d[i] for i in S) for S in m if len(S)==3)
H=s.Poly(s.cancel(x*(a1*a2*a3-a3*a3-a1*a1*m4*s.prod(d))),*d)
for name,f in fs.items():
    J=[1]*4
    if name[0]=='A':J[int(name[1])]=3
    else:J[int(name[1])]=J[int(name[2])]=2
    assert s.cancel(H.coeff_monomial(J)-f)==0
class A:
    def __init__(self,a=0,b=0):self.a=Q(a);self.b=Q(b)
    def __add__(self,other):
        if not isinstance(other,A):other=A(other)
        return A(self.a+other.a,self.b+other.b)
    __radd__=__add__
    def __mul__(self,other):
        if not isinstance(other,A):other=A(other)
        a,b=self.a,self.b;c,d=other.a,other.b
        return A(a*c+b*d,a*d+b*c-b*d)
    __rmul__=__mul__
    def __neg__(self):return A(-self.a,-self.b)
    def __sub__(self,other):return self+-other
    def __pow__(self,n):
        z=A(1)
        for _ in range(n):z=z*self
        return z
    def sign(self):
        a,b=self.a,self.b
        if not b:return (a>0)-(a<0)
        q=-a/b
        if q<=0:v=1
        elif q>=1:v=-1
        else:
            t=q*q+q-1
            v=(t<0)-(t>0)
        return v*((b>0)-(b<0))
    def __repr__(self):return f'({self.a},{self.b})'
alpha=A(0,1)
def bernstein_xyz(poly):
    p=s.Poly(poly,X,Y,Z)
    ns=p.degree_list();cs=dict(p.terms())
    for I in product(*(range(n+1) for n in ns)):
        yield s.cancel(sum(v*s.prod(s.Rational(comb(i,j),comb(n,j))
                   for i,j,n in zip(I,J,ns)) for J,v in cs.items()
                   if all(j<=i for i,j in zip(I,J))))
def bernstein_r(p,lo,hi):
    if p==0:return [A()]
    p=s.Poly(p,r);n=p.degree()
    coeff=[sum(A(Q(v))*comb(k,j)*lo**(k-j)*(hi-lo)**j
               for (k,),v in p.terms() if k>=j) for j in range(n+1)]
    return [sum(coeff[j]*Q(comb(i,j),comb(n,j)) for j in range(i+1))
            for i in range(n+1)]
cases=[(r*(1+r)*X,h*Y,h*Z,A(0),alpha),
       (r*(1+r)+(1-r-r*r)*X,None,None,A(0),alpha),
       (X,h*Y,h*Z,alpha,A(1))]
total=0
for idx,(xx,yy,zz,lo,hi) in enumerate(cases):
    if yy is None:yy=(1+r-xx)*Y;zz=(1+r-xx)*Z
    for name,f in fs.items():
        b=list(bernstein_xyz(f.subs({x:xx,y:yy,z:zz},simultaneous=True)))
        count=0
        for p in b:
            final=bernstein_r(p,lo,hi)
            assert all(q.sign()>=0 for q in final),(idx,name,p,final)
            count+=len(final)
        total+=count
        print(idx,name,len(b),count,'PASS')
assert total==1406
print('all',total,'exact algebraic Bernstein coefficients are nonnegative')
