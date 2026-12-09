from functools import lru_cache
from itertools import product,combinations_with_replacement
import sympy as sp

Y=sp.Symbol("y")
@lru_cache(None)
def I(n):
    if n<=0:return sp.Poly(1,Y)
    if n==1:return sp.Poly(1+Y,Y)
    return I(n-1)+sp.Poly(Y,Y)*I(n-2)

def C(n):return I(n-1)+sp.Poly(Y,Y)*I(n-3)
def P(xs):
    a=sp.Poly(1,Y)
    for x in xs:a*=x
    return a

def F(cs):return P(I(c) for c in cs)-sp.Poly(Y**(2*len(cs)),Y)*P(I(c-4) for c in cs)
def chain(c,t):return [c+4*i for i in range(t)]

def predicted(a,b,c,d):
    return P(I(j) for j in chain(c,a)[:-1]+chain(d,b)[:-1])*I(c+d+2*(a+b)-6)*I(2*(a+b)-2)

def run():
    for c,t in product(range(3,14),range(1,11)):
        assert F(chain(c,t))==P(I(j) for j in chain(c,t)[:-1])*C(c+2*t-2)*I(2*t-2)
    print("110 single-chain identities passed")
    N=0
    for a,b,c,d in product(range(1,6),range(1,6),range(3,10),range(3,10)):
        if a==b or c-d==-2*(a-b):
            assert F(chain(c,a)+chain(d,b))==predicted(a,b,c,d)
            N+=1
    assert N==307
    print(N,"two-chain identities passed")
    for k,target in [(3,8),(4,21)]:
        real=[]
        for cs in combinations_with_replacement(range(3,13),k):
            p=F(cs);d=p.sqf_part().degree()
            if p.count_roots(-sp.oo,sp.oo)==d:real.append(cs)
        assert len(real)==target
        print(k,len(real),real)

if __name__=="__main__":run()
