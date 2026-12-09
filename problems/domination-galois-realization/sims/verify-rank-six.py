from itertools import product
from math import comb
from fractions import Fraction
import sympy as sp

x=sp.symbols("x")
A=[(0,3),(2,4),(3,4),(1,5),(3,5),(2,6),(5,6),(1,7),(4,7),(6,7)]
B=[(3,6),(4,6),(5,6),(0,7),(1,7),(2,7),(3,7),(4,7),(5,7)]
def domination(n,edges):
    N=[1<<i for i in range(n)]
    for i,j in edges:
        N[i]|=1<<j
        N[j]|=1<<i
    counts=[0]*(n+1)
    for S in range(1<<n):
        cover=0
        for i in range(n):
            if S>>i&1: cover|=N[i]
        if cover==(1<<n)-1: counts[S.bit_count()]+=1
    return sum(c*x**i for i,c in enumerate(counts)),N
da,na=domination(8,A)
db,nb=domination(8,B)
assert sp.expand(da-x**3*(x+2)*(x*x+3*x+1)*(x*x+3*x+5))==0
q=x**4+7*x**3+17*x*x+14*x+4
assert sp.expand(db-x*x*(x*x+x+1)*q)==0
assert na[0]==(1<<0)|(1<<3) and nb[0]==(1<<0)|(1<<7)
a,b=sp.sqrt(-3),sp.sqrt(-7)
roots=[(-7+e*a+f*b+e*f*a*b)/4 for e,f in product([1,-1],repeat=2)]
assert sp.simplify(sp.expand(sp.prod(x-r for r in roots))-q)==0
classes=[5,-11,-3,-7,-1,2]
vectors=[(int(d<0),)+tuple(int(abs(d)%p==0) for p in (2,3,5,7,11)) for d in classes]
assert len({tuple(sum(v[j]*c for v,c in zip(vectors,bits))%2 for j in range(6)) for bits in product([0,1],repeat=6)})==64
print("PASS: exact domination polynomials, biquadratic identity, rank 6")
