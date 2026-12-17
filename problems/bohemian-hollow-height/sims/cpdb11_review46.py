"""Independent exact checks for CPDB 11 and the exponential-rate bounds."""
from fractions import Fraction
from math import comb
from functools import lru_cache


def poly_add(a,b):
    p=[0]*max(len(a),len(b))
    for i,c in enumerate(a): p[i]+=c
    for i,c in enumerate(b): p[i]+=c
    while len(p)>1 and p[-1]==0: p.pop()
    return tuple(p)


def poly_mul(a,b):
    p=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b): p[i+j]+=c*d
    while len(p)>1 and p[-1]==0: p.pop()
    return tuple(p)


def determinant(matrix):
    """Leibniz sum by subset DP, no Hessenberg recurrence."""
    n=len(matrix)
    @lru_cache(None)
    def dp(mask):
        if not mask: return (1,)
        row=n-mask.bit_count()
        p=(0,)
        for j in range(n):
            if mask>>j&1 and matrix[row][j]!=(0,):
                sign=(-1)**((mask&((1<<j)-1)).bit_count())
                q=poly_mul(matrix[row][j],dp(mask^(1<<j)))
                p=poly_add(p,tuple(sign*c for c in q))
        return p
    return dp((1<<n)-1)


def literal(n, lengths):
    return [[(0,1) if i==j else (-1,) if i==j+1 else (-2,) if j-i+1 in lengths else (0,) for j in range(n)] for i in range(n)]


def sign_upper(n):
    return max([1]+[sum(2**k*comb(r-k-1,k-1)*comb(n-r+k,k)
                    for k in range(1,r//2+1) if k%2==e)
                    for r in range(2,n+1) for e in range(2)])


def gadd(a,b): return (a[0]+b[0],a[1]+b[1])
def gmul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def gscale(k,a): return (k*a[0],k*a[1])
def gpow(a,k):
    r=(1,0)
    for _ in range(k): r=gmul(r,a)
    return r

def normsq(a): return a[0]**2+a[1]**2


assert determinant(literal(8,{2,3,7}))==(-8,-100,-56,80,60,-12,-14,0,1)
values=(2,4,6,12,24,48,100,246,488)
for n,expected in enumerate(values,2):
    lengths={2} if n<=6 else {2,3} if n==7 else {2,3,7}
    assert max(map(abs,determinant(literal(n,lengths))))==expected==sign_upper(n)

assert 81**6 < 40*81**5+2*40**2*81**4+2*40**6
A,d=(428,2098),1000
num=(0,0)
for l in (2,3,6,7): num=gadd(num,gscale(2*d**l,gpow(A,7-l)))
num=gadd(num,gpow(A,7))
assert 2141**2<normsq(A)
assert normsq(num)<d*d*normsq(A)**6
x=Fraction(50,117)
assert x+2*x**3/(1-x*x)+2*x*x/(1-x**4)<1
print('PASS: independent literal determinant, exact maxima n=2..10, old and new exact rate bounds')
