"""Independent exact dominant-branch power-sum certificate for regular snakes.
Uses polynomial-valued finite sums and the quadratic root recurrence, not
Bernoulli polynomials, centered Taylor series, or interpolation in rank.
Python 3 standard library only.
"""
from fractions import Fraction as F
from math import comb, factorial
from functools import lru_cache

# Exact Q(sqrt(2)), represented in the basis (1,sqrt(2)).
def K(a=0,b=0): return (F(a),F(b))
Z,O=K(),K(1)
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def neg(a): return (-a[0],-a[1])
def mul(a,b): return (a[0]*b[0]+2*a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(a,q): return (a[0]*q,a[1]*q)
def sign(a):
    x,y=a
    if x>=0 and y>=0: return int(x!=0 or y!=0)
    if x<=0 and y<=0: return -int(x!=0 or y!=0)
    d=x*x-2*y*y
    return (1 if x>0 else -1)*((d>0)-(d<0))
def bound(a): return abs(a[0])+F(3,2)*abs(a[1])

# Polynomials in r (or truncated Taylor variable w), ascending coefficients.
def coeff(p,k): return p[k] if 0<=k<len(p) else Z
def trim(p):
    p=list(p)
    while p and p[-1]==Z:p.pop()
    return p

def pa(p,q): return trim([add(coeff(p,i),coeff(q,i)) for i in range(max(len(p),len(q)))])
def ps(p,q): return trim([mul(v,q) for v in p])
def pm(p,q,cap=None):
    if not p or not q:return []
    d=len(p)+len(q)-1
    if cap is not None:d=min(d,cap+1)
    t=[Z]*d
    for i,a in enumerate(p):
        for j,b in enumerate(q[:max(0,d-i)]):t[i+j]=add(t[i+j],mul(a,b))
    return trim(t)
def pp(p,k,cap=None):
    q=[O]
    for _ in range(k):q=pm(q,p,cap)
    return q

def psum(xs):
    a=[]
    for b in xs:a=pa(a,b)
    return a

@lru_cache(None)
def binpoly(shift,k):
    """Polynomial binom(r+shift,k)."""
    p=[O]
    for i in range(k):p=pm(p,[K(shift-i),O])
    return ps(p,K(F(1,factorial(k))))

# Sum i^l, i=0,...,r-j-1, by Newton forward differences.
@lru_cache(None)
def monomial_sum(l,j):
    return psum(ps(binpoly(-j,q+1),K(sum((-1)**(q-i)*comb(q,i)*i**l for i in range(q+1))))
                for q in range(l+1))

@lru_cache(None)
def power_sum(k,j):
    pos=psum(ps(pm(pp([K(3),O],k-l),monomial_sum(l,j)),K(comb(k,l)*2**l))
             for l in range(k+1))
    negp=psum(pp([K(3+2*i),O],k) for i in range(j))
    return pa(pos,ps(negp,K((-1)**k)))

@lru_cache(None)
def elementary(m,j):
    if m==0:return [O]
    return ps(psum(ps(pm(elementary(m-k,j),power_sum(k,j)),K((-1)**(k-1)))
                   for k in range(1,m+1)),K(F(1,m)))

# lambda(w) solves lambda^2-(2+w)lambda-(1+w)=0, lambda(0)=1+sqrt(2).
# For n>=1, 2 sqrt(2) lambda_n = lambda_{n-1}+delta_{n1}
#                                  - sum_{i=1}^{n-1} lambda_i lambda_{n-i}.
lam=[K(1,1)]
for n in range(1,9):
    a=add(lam[n-1],K(int(n==1)))
    for i in range(1,n):a=add(a,neg(mul(lam[i],lam[n-i])))
    lam.append(mul(a,K(0,F(1,4))))
assert psum([pm(lam,lam,8),ps(pm([K(2),O],lam,8),K(-1)),[K(-1),K(-1)]])==[]
# lambda/lambda_0=1+B, (2lambda-(2+w))/(2sqrt(2))=1+C.
B=[Z]+[mul(v,K(-1,1)) for v in lam[1:]]
C=[Z]+[mul(add(scale(lam[i],2),K(-int(i==1))),K(0,F(1,4))) for i in range(1,9)]
invC=psum(ps(pp(C,k,8),K((-1)**k)) for k in range(9))
# Coefficient of w^i in F_r(w)=(1+B)^(r+1)/(1+C): E_+ binom(J,i).
M=[psum(ps(binpoly(1,k),coeff(pm(pp(B,k,8),invC,8),i)) for k in range(i+1)) for i in range(9)]

A={}
for m in range(1,9):
    delta=[psum(ps(elementary(m,j),K((-1)**(k-j)*comb(k,j))) for j in range(k+1)) for k in range(m+1)]
    A[m]=psum(pm(delta[k],M[k]) for k in range(m+1))
    if m%2:assert A[m]==[]
    else:
        d=3*m//2
        assert len(A[m])==d+1
        assert sum(bound(v)*F(17)**i for i,v in enumerate(A[m]))<5*17**d
        print('A',m, 'coefficients ascending:',A[m])

p8=psum([ps(pp(A[2],4),K(2)),ps(pm(pp(A[2],2),A[4]),K(-8)),ps(pp(A[4],2),K(4)),ps(pm(A[2],A[6]),K(8)),ps(A[8],K(-8))])
expected=[K(F(177,8),-F(33,2)),K(F(50741,120),-F(2529,8)),K(F(10461,4),-F(29293,16)),K(F(344189,36),-F(321839,48)),K(F(97467,4),-F(276251,16)),K(F(1205821,30),-F(453433,16)),K(38935,-F(54975,2)),K(F(62648,3),-F(29673,2)),K(5738,-4035),K(F(5551,9),-F(1315,3))]
assert p8==expected
assert sign(add(p8[-1],K(3)))==-1
p=pa(p8,pm([Z,O],pp([O,O],8)))
shift=[Z]*len(p)
for i in range(len(p)):
    for j in range(i+1):shift[j]=add(shift[j],scale(p[i],comb(i,j)*17**(i-j)))
assert sign(add(shift[0],K(800_000_000)))==-1
assert all(sign(v)==-1 for v in shift[1:])
assert 40000*17**12 < 10_000_000*5**18
assert 18**12 < 5*17**12
print('Exact direct-rank polynomial, all-r sign and error certificates PASS')
