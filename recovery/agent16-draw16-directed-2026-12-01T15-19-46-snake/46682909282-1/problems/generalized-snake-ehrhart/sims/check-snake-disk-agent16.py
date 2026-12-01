"""Exact regular-snake root-disk certificate. Python 3 + SymPy."""
from fractions import Fraction
from math import comb, factorial, gcd
from functools import lru_cache
import sympy as sp

r, x, u = sp.symbols('r x u')
sq2 = sp.sqrt(2)
F = sp.QQ.algebraic_field(sq2)

def coeff_pair(c):
    c=sp.expand(c)
    a,b=c.coeff(sq2,0),c.coeff(sq2,1)
    assert a.is_Rational and b.is_Rational and sp.expand(c-a-b*sq2)==0
    return a,b

def sign(c):
    a,b=coeff_pair(c)
    if a==0: return int(sp.sign(b))
    if b==0 or sp.sign(a)==sp.sign(b): return int(sp.sign(a))
    return int(sp.sign(a))*int(sp.sign(a*a-2*b*b))

def abs_bound(c):
    a,b=coeff_pair(c)
    return abs(a)+sp.Rational(3,2)*abs(b)

@lru_cache(None)
def power(k):
    n=sp.Symbol('n')
    v=sp.Rational(2**k,k+1)*(sp.bernoulli(k+1,n+(r+3)/2)-sp.bernoulli(k+1,(r+3)/2))
    return sp.Poly((-1)**k*v.subs(n,r/2+x)+v.subs(n,r/2-x),r,x,domain=sp.QQ)

e=[sp.Poly(1,r,x,domain=sp.QQ)]
for m in range(1,9):
    e.append(sum((-1)**(k-1)*e[m-k]*power(k) for k in range(1,m+1)).mul_ground(sp.Rational(1,m)))

C=sp.Poly(sum(u**k/(2**(2*k)*factorial(2*k)) for k in range(5)),u,domain=sp.QQ)
D=sp.series((1+C.as_expr()**2)/2-1,u,0,5).removeO()
B=sp.Poly(sp.series(sum(sp.binomial(-sp.Rational(1,2),k)*D**k for k in range(5)),u,0,5).removeO(),u,domain=sp.QQ)
AA=sp.Poly(sp.integrate((C.diff()*B).as_expr().expand(),u),u,domain=sp.QQ)
BB=sp.Poly(-sp.Rational(1,2)*sp.series(sum((-1)**(k-1)*D**k/k for k in range(1,5)),u,0,5).removeO(),u,domain=sp.QQ)
L=[sp.Poly(0,r,domain=F)] + [sp.Poly((r+1)*AA.nth(k)/sq2+BB.nth(k),r,domain=F) for k in range(1,5)]
M=[sp.Poly(1,r,domain=F)]
for k in range(1,5):
    M.append(sum(j*L[j]*M[k-j] for j in range(1,k+1)).mul_ground(sp.Rational(1,k)))
M=[f.mul_ground(factorial(2*k)) for k,f in enumerate(M)]
A={}
for m in [2,4,6,8]:
    f=sp.Poly(0,r,domain=F)
    for (rp,xp),v in e[m].terms():
        assert xp%2==0 and xp<=8
        f+=M[xp//2]*sp.Poly(v*r**rp,r,domain=F)
    A[m]=f
    assert f.degree()==3*m//2
    assert sum(abs_bound(f.nth(k))*sp.Rational(17)**(k-f.degree()) for k in range(f.degree()+1))<5

p8=2*A[2]**4-8*A[2]**2*A[4]+4*A[4]**2+8*A[2]*A[6]-8*A[8]
assert p8.degree()==9
assert sp.simplify(p8.LC()-(sp.Rational(5551,9)-sp.Rational(1315,3)*sq2))==0
assert sign(p8.LC()+3)<0
shift=sp.Poly((p8.as_expr()+r*(r+1)**8).subs(r,r+17),r,domain=F)
assert all(sign(shift.nth(k))<0 for k in range(1,10))
assert sign(shift.nth(0)+800_000_000)<0
assert Fraction(40000*17**12,5**18)<10_000_000
assert Fraction(18,17)**12<5
print('All-r exact asymptotic and error certificate PASS')

def mul_linear(a,c):
    b=[0]*(len(a)+1)
    for i,v in enumerate(a): b[i]+=v*c;b[i+1]+=v
    return b

def h_regular(r):
    return [sum(comb(r-j,k)*comb(j,k)*2**k for k in range(min(r-j,j)+1)) for j in range(r+1)]

def centered(r):
    p=[0]*(r+1)
    for j,w in enumerate(h_regular(r)):
        a=[w]
        for k in range(j):a=mul_linear(a,-r-3-2*k)
        for k in range(r-j):a=mul_linear(a,r+3+2*k)
        for i,v in enumerate(a):p[i]+=v
    assert all(v==0 for i,v in enumerate(p) if i%2!=r%2)
    return p

def schur_failure(c):
    for k in range(len(c)-1):
        if abs(c[0])>abs(c[-1]):return k
        assert abs(c[0])<abs(c[-1])
        q=[c[-1]*c[i]-c[0]*c[-1-i] for i in range(1,len(c))]
        g=gcd(*q); c=[v//g for v in q]
    return None

def exact_h_from_poset(r):
    d=2*r+2
    covers=[(1,0),(2,0),(3,1),(3,2)]
    for n in range(1,r):
        covers += [(2*n+3,2*n+1),(2*n+3,2*n+2),(2*n+2,2*n-1)]
    pred=[0]*d
    for a,b in covers:pred[b]|=1<<a
    ideals={0};stack=[0]
    while stack:
        a=stack.pop()
        for b in range(d):
            v=1<<b
            if not (a&v) and pred[b]&a==pred[b]:
                c=a|v
                if c not in ideals:ideals.add(c);stack.append(c)
    I=sorted(ideals); below=[[j for j,b in enumerate(I) if b&a==b] for a in I]
    v=[1]+[0]*(len(I)-1); vals=[]
    for t in range(d+1):
        v=[sum(v[j] for j in js) for js in below];vals.append(v[-1])
    h=[sum((-1)**k*comb(d+1,k)*vals[j-k] for k in range(j+1)) for j in range(d+1)]
    assert h==h_regular(r)+[0]*(d-r)

for n in range(1,17):
    exact_h_from_poset(n)
for n in range(10,17):
    p=centered(n)[n%2::2]; b=[v*(n+1)**(2*i) for i,v in enumerate(p)]
    k=schur_failure(b)
    assert k=={10:3,11:3,12:4,13:4,14:5,15:5,16:6}[n]
    print('r=',n,'exact Schur failure stage',k)
print('Independent ideal-chain replay PASS; all r >=10 excluded')
