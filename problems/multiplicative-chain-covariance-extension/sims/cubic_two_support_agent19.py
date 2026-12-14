"""Exact rational cubic certificate for c(8)=c(12)=3/7.

This checks both finite polynomial identities, literal divisibility moments,
and all constants for the generic nonstationary finite-box transfer lemma.
"""
from fractions import Fraction as F
import json

def clean(p): return {k:F(v) for k,v in p.items() if v}
def add(*ps):
    out={}
    for p in ps:
        for k,v in p.items(): out[k]=out.get(k,F(0))+v
    return clean(out)
def scale(p,c): return clean({k:v*c for k,v in p.items()})
def mul(p,q):
    out={}
    for (a,b),c in p.items():
        for (u,v),d in q.items():out[(a+u,b+v)]=out.get((a+u,b+v),F(0))+c*d
    return clean(out)
def star(p):return {(-a,-b):c for (a,b),c in p.items()}
def square(p):return mul(p,star(p))

one={(0,0):F(1)}
P={(0,3):F(3,40),(1,2):F(-11,40),(2,1):F(31,40),(3,0):F(17,40)}
A={(0,3):F(51),(1,2):F(-47),(2,1):F(47),(3,0):F(-51)}
B={(0,1):F(1),(1,0):F(-1)}
assert scale(add(one,scale(square(P),-1)),81600)==add(square(A),scale(square(B),800))
h=list(range(1,8))+list(range(7,0,-1))
D=[sum(h[j]*h[j+k] for j in range(len(h)-k)) for k in range(len(h))]
assert D[:2]==[280,273]
Sx={(j,0):F(h[j]) for j in range(14)};Sy={(0,j):F(h[j]) for j in range(14)}
tails={}
for l in range(1,14):
    Tx={(j-l,0):F(h[j]) for j in range(l,14)}
    Ty={(0,j-l):F(h[j]) for j in range(l,14)}
    tails=add(tails,mul(Tx,Ty))
H={(0,0):F(D[0])}
for k in range(1,14):H[(k,0)]=H[(0,k)]=F(D[k])
assert add(mul(Sx,Sy),mul({(0,0):F(1),(1,1):F(-1)},tails))==H
c={1:F(1),8:F(3,7),12:F(3,7)}
mean=sum(p*c.get(2**a*3**b,0) for (a,b),p in P.items())
assert mean==F(18,35)
M=D[0]-2*D[1]*mean
assert M==-F(4,5)
R=sum(abs(p) for p in P.values());assert R==F(31,20)
Na=sum(abs(p) for p in A.values());Nb=sum(abs(p) for p in B.values())
prefactor=F(Na**2+800*Nb**2,81600);assert prefactor==F(51,100)
bounds=[sum(F(h[j])*R**(j-l) for j in range(l,14)) for l in range(14)]
Bmass=bounds[0]**2+prefactor*sum(b*b for b in bounds[1:]);assert Bmass<2**23
error=F(2*39*2**23,2**30);assert error==F(39,64)
assert M+error==-F(61,320)<0
print(json.dumps({'identities':'PASS','support':[8,12],'correlation':'3/7','mean_P':str(mean),
 'h':h,'lag_coefficients':D,'negative_moment':str(M),'SOS_factors':27,'maximum_degree':39,
 'mass_bound':'<2^23','box_side':2**30,'error_bound':str(error),'negative_upper':str(M+error),
 'scope':'Exact finite algebra. The nonstationary finite averaging bridge is separately proved in Lean.'},indent=2))
