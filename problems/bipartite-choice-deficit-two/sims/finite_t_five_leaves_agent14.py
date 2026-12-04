#!/usr/bin/env python3
"""Solver-free exact certificate for the full five-leaf T minimum.
Reconstructs two minimal-cover identities and the scalar/tensor Bernstein signs.
Python standard library only; no supplied coefficient packet or floating arithmetic.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import comb
from functools import reduce

class Poly:
    def __init__(self,n,terms):
        self.n=n;self.c={e:Q(v) for e,v in terms.items() if v}
    @classmethod
    def constant(cls,n,c):return cls(n,{(0,)*n:Q(c)})
    @classmethod
    def variable(cls,n,i):return cls(n,{tuple(int(j==i) for j in range(n)):Q(1)})
    def coerce(self,q):return q if isinstance(q,Poly) else Poly.constant(self.n,q)
    def __add__(self,q):
        q=self.coerce(q);assert self.n==q.n;c=dict(self.c)
        for e,v in q.c.items():c[e]=c.get(e,Q(0))+v
        return Poly(self.n,c)
    __radd__=__add__
    def __neg__(self):return Poly(self.n,{e:-v for e,v in self.c.items()})
    def __sub__(self,q):return self+-self.coerce(q)
    def __rsub__(self,q):return self.coerce(q)+-self
    def __mul__(self,q):
        q=self.coerce(q);assert self.n==q.n;c={}
        for e,v in self.c.items():
            for f,w in q.c.items():
                g=tuple(x+y for x,y in zip(e,f));c[g]=c.get(g,Q(0))+v*w
        return Poly(self.n,c)
    __rmul__=__mul__
    def __pow__(self,k):
        out=Poly.constant(self.n,1)
        for _ in range(k):out=out*self
        return out
    def __truediv__(self,q):return self*Q(1,q)
    def __eq__(self,q):return self.c==self.coerce(q).c
    def subst(self,values):
        out=Poly.constant(values[0].n,0)
        for e,v in self.c.items():
            term=Poly.constant(values[0].n,v)
            for x,k in zip(values,e):term=term*x**k
            out=out+term
        return out

def prod(items,one):return reduce(lambda x,y:x*y,items,one)

def bernstein(p,intervals):
    n=p.n;degree=tuple(max((e[i] for e in p.c),default=0) for i in range(n))
    variables=[Poly.variable(n,i) for i in range(n)]
    normalized=p.subst([lo+(hi-lo)*variables[i] for i,(lo,hi) in enumerate(intervals)])
    from itertools import product
    out={}
    for index in product(*(range(d+1) for d in degree)):
        out[index]=sum((c*prod((Q(comb(index[i],e[i]),comb(degree[i],e[i])) for i in range(n)),Q(1)) for e,c in normalized.c.items() if all(e[i]<=index[i] for i in range(n))),Q(0))
    return out,degree

# Independent literal subset enumeration establishes the two marking identities.
x=[Poly.variable(9,i) for i in range(9)];p=x[:3];q=x[3:6];b=x[6:9]
u=[1-sum(q)+q[i]-b[i] for i in range(3)];r=[q[i]-p[i] for i in range(3)]
single=[1-sum(q)+q[i] for i in range(3)]
one=Poly.constant(9,1)
w=sum(q[i]*q[j] for i,j in combinations(range(3),2))+sum(q[i]*single[i] for i in range(3))+prod(single,one)
missing=sum(r[i]*r[j] for i,j in combinations(range(3),2))+sum(r[i]*u[i] for i in range(3))+prod(u,one)
supports=[(7^(1<<i))|8 for i in range(3)]+[7^(1<<i) for i in range(3)]+[(1<<i)|8 for i in range(3)]+[1<<i for i in range(3)]
mass=p+r+b+u;v=Poly.constant(9,0)
for size in range(1,5):
    for chosen in combinations(range(12),size):
        if reduce(int.__or__,(supports[i] for i in chosen),0)!=15:continue
        if all(reduce(int.__or__,(supports[j] for j in chosen if j!=i),0)!=15 for i in chosen):
            v=v+prod((mass[i] for i in chosen),one)
B=sum(b)
v0=1-prod((1-z for z in b),one)+sum(b[i]*(q[i]**2-q[i]) for i in range(3))
gain=sum(p[i]*(1-B+b[i]*(B-b[i])+sum(b[j]*q[j] for j in range(3) if j!=i)) for i in range(3))-sum(p[i]*p[j]*(1-b[3-i-j]) for i,j in combinations(range(3),2))
assert v-v0==gain
Delta=sum(b[i]*((1-q[i])*(sum(q)-q[i])-q[(i+1)%3]*q[(i+2)%3]) for i in range(3))
Delta=Delta-sum(b[i]*b[j]*(q[i]+q[j]) for i,j in combinations(range(3),2))-sum(b[i]*p[j]*(1-q[i]) for i in range(3) for j in range(3) if i!=j)
Delta=Delta+sum(b[i]*b[j]*(p[i]+p[j]) for i,j in combinations(range(3),2))+sum(b[i]*p[(i+1)%3]*p[(i+2)%3] for i in range(3))
assert Delta==v-w+missing
print('PASS two full marked-pair identities from literal minimal-cover enumeration')

# Triangle stability identity.
t=Poly.variable(3,0);u0=Poly.variable(3,1);h=Poly.variable(3,2)
q0=[t,u0+h,u0-h];s0=[1-sum(q0)+z for z in q0]
wpoly=sum(q0[i]*q0[j] for i,j in combinations(range(3),2))+sum(q0[i]*s0[i] for i in range(3))+prod(s0,Poly.constant(3,1))
profile=(8*t**3+3*t**2-3*t+19)/27+2*u0*h*h+2*(u0-(1-t)/3)**2*(4*(1-t)/3-u0)
assert wpoly==profile
print('PASS exact triangle stability identity')

# The large-internal-mass branch a in [1/8,1/2], and exclusion a>=1/2.
a=Poly.variable(1,0);w0=Q(11,16)
V1=3*a/4-a*a/3+7*a**3/108
T=w0*sum((-1)**(j+1)*Q(comb(5+j,j),5**j)*a**j for j in range(1,6))
Tv=T-V1;Tv_a=Poly(1,{(e[0]-1,):c for e,c in Tv.c.items()})
negative,_=bernstein(Tv_a,[(Q(1,2),Q(1))])
assert list(negative.values())==[-Q(397,2700000),-Q(70549,7200000),-Q(117569,8100000),-Q(54583,3600000),-Q(12341,1350000)]
E=(1-a)+(1-a)**2/2+(1-a)**3/6;D=a+E/3
T_a=Poly(1,{(e[0]-1,):c for e,c in T.c.items()})
J=16*D*(Q(13,16)-a/3-T_a)-a
positive,_=bernstein(J,[(Q(1,8),Q(1,2))])
assert list(positive.values())==[Q(24825059,88473600000),Q(2779632577,77414400000),Q(2334006191,38707200000),Q(361638343,4838400000),Q(192698741,2419200000),Q(22612699,302400000),Q(8957639,151200000),Q(85099,2700000)]
assert all(c<0 for c in negative.values()) and all(c>0 for c in positive.values())
assert Q(11,16)*Q(21,25)-Q(1,3)-(Q(11,16)*Q(56,125)-Q(7,108))/2>Q(3,25)
assert Q(3,128)<Q(11,432) and Q(3,320)<Q(1,64)
print('PASS thirteen scalar Bernstein signs and exact delta cutoffs for m=5')

# The small branch: 0<=a<=1/8, d=(1-a)*(1-t)/6, 0<=t<=1.
a=Poly.variable(2,0);t=Poly.variable(2,1);d=(1-a)*(1-t)/6
L=(1-(1-a-d)/5)**5;P=(1-d)*L;beta=Q(5,6)**6
K=33*(1-P)*(beta-P)+3*L*a*(13-8*d)*(1-P)-16*L*a*a*(1-P)-12*L*L*a*a*(1+2*d)**2
coefficients,degree=bernstein(K,[(Q(0),Q(1,8)),(Q(0),Q(1))])
assert degree==(14,12) and len(coefficients)==195
assert all(c>=0 for c in coefficients.values())
assert [ij for ij,c in coefficients.items() if c==0]==[(0,0),(0,1)]
assert min(c for c in coefficients.values() if c)>0
print('PASS 195 exact tensor Bernstein coefficients, with precisely two boundary zeros')
print('PASS full normalized T domain: m=5 implies W>=341341/746496; equality requires a=0')
assert w0*(1-beta)==Q(341341,746496)
