"""Exact third-derivative comparison certificate; Python 3, stdlib only."""
from math import factorial
from collections import defaultdict

def add(*terms):
    out=defaultdict(int)
    for c,P in terms:
        for i,v in P.items(): out[i]+=c*v
    return {i:v for i,v in out.items() if v}
def mul(P,Q):
    out=defaultdict(int)
    for i,a in P.items():
        for j,b in Q.items(): out[i+j]+=a*b
    return {i:v for i,v in out.items() if v}
def power(P,k):
    out={0:1}
    for _ in range(k): out=mul(out,P)
    return out
def theta(a,b,c):
    m=a+b+c
    return add((1,{0:1,m-2:1,m-1:1}), *((-1,{m-l-1:1}) for l in (a,b,c)))
def numerator(R):
    A={i:v*i for i,v in R.items() if i}
    B={i:v*i*(i+1) for i,v in R.items() if i}
    C={i:v*i*(i+1)*(i+2) for i,v in R.items() if i}
    T=add((1,mul(power(R,2),C)),(-3,mul(mul(R,A),B)),(2,power(A,3)))
    return add((1,mul({0:1,1:-3,2:3,3:-1},T)),(1,mul({1:12,2:-12,3:4},power(R,3))))
def basis(d):
    F=[factorial(i) for i in range(d+1)]
    return [[F[k]//F[k-j]*F[d-j] for k in range(j,d+1)] for j in range(d+1)]
def bern(P,B,d):
    out=[0]*(d+1)
    for j,c in P.items():
        for k,b in enumerate(B[j],j): out[k]+=c*b
    return out
def homogeneous(P,p,q,d):
    return sum(c*p**j*q**(d-j) for j,c in P.items())
witnesses={(17,19,21),(17,20,20),(18,18,21),(18,19,20),(19,19,19)}
n=ok=found=0
for m in range(5,58):
    d=3*m; B=basis(d)
    for a in range(1,m//3+1):
        for b in range(max(a,2),(m-a)//2+1):
            c=m-a-b; P=numerator(theta(a,b,c)); n+=1
            if (a,b,c) in witnesses:
                assert homogeneous(P,100000,100001,d)<0
                found+=1
            else:
                V=bern(P,B,d)
                assert min(V)>=0 and max(V)>0, (a,b,c)
                ok+=1
assert (n,ok,found)==(5220,5215,5)
print("PASS: 5220 theta types; 5215 strict full-interval certificates; 5 exact witnesses")
