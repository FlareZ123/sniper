"""Exact rational apolar certificate for the unequal-weight star (no dependencies)."""
from fractions import Fraction as Q
from itertools import combinations
from collections import defaultdict
from math import factorial, prod

n=8; N=n+2; Z=0; U=n+1; Y=range(1,n+1)
def add(*ps):
    d=defaultdict(Q)
    for p in ps:
        for a,c in p.items(): d[a]+=c
    return {a:c for a,c in d.items() if c}
def scale(c,p): return {a:c*v for a,v in p.items() if c*v}
def mul(p,q):
    d=defaultdict(Q)
    for a,c in p.items():
        for b,v in q.items(): d[tuple(x+y for x,y in zip(a,b))]+=c*v
    return {a:c for a,c in d.items() if c}
def mon(i): return {tuple(int(j==i) for j in range(N)):Q(1)}
def power(p,k):
    r={tuple(0 for _ in range(N)):Q(1)}
    for _ in range(k): r=mul(r,p)
    return r
def pair(p,q):
    return sum(c*q.get(a,0)*prod(factorial(2*x) for x in a)/Q(48) for a,c in p.items())

z=mon(Z); u=mon(U); s=add(*(mon(i) for i in Y))
p2=add(*(power(mon(i),2) for i in Y)); R=add(z,s,u)
B=Q(1601,200); eta=Q(1,100); theta=Q(1,10); C=Q(10000)
gamma=Q(9,200); eps=Q(1,10**6); delta=Q(1,10**8); K=10**49
diff=add(z,scale(-1,s))
F=add(mul(z,add(scale(2,p2),scale(-1,power(s,2)))),
      scale(-B,mul(power(u,2),diff)),
      scale(-eta,mul(power(u,2),s)),
      scale(-theta,mul(u,power(s,2))),
      scale(C,mul(u,power(diff,2))),
      scale(gamma,power(u,3)),scale(eps,power(R,3)))
E3=add(*(mul(mon(i),mul(mon(j),mon(k))) for i,j,k in combinations(range(1,N),3)))
P=add(F,scale(K,E3))
q0=add(scale(n,power(z,2)),p2,scale(6,mul(z,s)),power(u,2))
q1=scale(6,mul(z,u)); q2=power(z,2)
q=add(q0,scale(delta,q1),scale(delta**2,q2))
basis=[z,s,u]
base=[pair(P,mul(q0,a)) for a in basis]
linear=[pair(P,mul(q1,a)) for a in basis]
quadratic=[pair(P,mul(q2,a)) for a in basis]
assert base==[8-B+291*eps,-64+8*B-8*eta+984*eps,-8*theta+15*gamma+111*eps]
assert linear==[6*(C+3*eps),8*(-2*C+6*eps),6*(-B+3*eps)]
assert quadratic==[15*eps,24*eps,C+3*eps]
assert all(pair(E3,mul(h,a))==0 for h in (q0,q1,q2) for a in basis)
actions=[pair(P,mul(q,a)) for a in basis]
assert all(a<0 for a in actions)
L1=2*8+8**2+B*(1+8)+8*eta+64*theta+C*81+gamma+1000*eps
r0=eps/12000000
assert sum(abs(c) for c in F.values())<=L1<811000
assert 3*L1<3000000 and 6000000*r0==eps/2 and K*(r0/7)**3>811001
assert gamma-B**2/(4*C)-(2*eta+theta)/3>0
assert Q(1,2)-(eta+2*theta)/3>0 and C/4-theta-eta/2>0 and gamma-eta/2>0
print("base, linear, quadratic:",base,linear,quadratic)
print("negative actions:",actions)
print("exact rational certificate: PASS")
