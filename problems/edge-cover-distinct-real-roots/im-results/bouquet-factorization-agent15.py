import itertools as it
import sympy as s
from functools import lru_cache, reduce
from operator import mul
x=s.Symbol('x')
P=lambda v: s.Poly(v,x,domain=s.ZZ)
@lru_cache(None)
def U(n):
    if n==0:return P(1)
    if n==1:return P(x)
    return P(x)*U(n-1)-U(n-2)
@lru_cache(None)
def T(n):
    if n==0:return P(2)
    if n==1:return P(x)
    return P(x)*T(n-1)-T(n-2)
@lru_cache(None)
def I(n):
    if n in (-1,0):return P(1)
    if n==1:return P(1+x)
    return I(n-1)+P(x)*I(n-2)
def product(a):return reduce(mul,a,P(1))
def Q(a):return product(U(j+1) for j in a)-product(U(j-3) for j in a)
def deletion(a):return product(I(j) for j in a)-P(x**(2*len(a)))*product(I(j-4) for j in a)
def brute(a):
    edges=[];n=1
    for k in a:
        l=[0]+list(range(n,n+k-1));n+=k-1
        edges+=list(zip(l,l[1:]+[0]))
    m=len(edges);stars=[0]*n
    for j,(u,v) in enumerate(edges):
        stars[u]|=1<<j;stars[v]|=1<<j
    coeff=[0]*(m+1)
    for mask in range(1<<m):
        if all(mask&st!=st for st in stars):coeff[mask.bit_count()]+=1
    return P(sum(c*x**j for j,c in enumerate(coeff)))
n4=n2=nt=nb=0
for a in range(3,13):
    for r in range(2,8):
        q=Q([a+4*i for i in range(r)])
        assert q==product(U(a+4*i+1) for i in range(r-1))*T(a+2*r-2)*U(2*r-1)
        n4+=1
        q=Q([a+2*i for i in range(r)])
        assert q==product(U(a+2*i+1) for i in range(r-2))*U(2*a+2*r-3)*U(2*r-1)
        n2+=1
for a,b,h in it.product(range(3,10),range(3,10),range(1,5)):
    q=Q([c+4*i for c in (a,b) for i in range(h)])
    assert q==product(U(c+4*i+1) for c in (a,b) for i in range(h-1))*U(a+b+4*h-5)*U(4*h-1)
    nt+=1
for r in range(2,5):
    for a in it.combinations_with_replacement(range(3,8),r):
        if sum(a)>16:continue
        assert brute(a)==deletion(a)
        nb+=1
print('step4',n4,'step2',n2,'two chains',nt,'direct deletion checks',nb)
