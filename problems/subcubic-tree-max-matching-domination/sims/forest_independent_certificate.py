#!/usr/bin/env python3
"""Exact rational certificate for the forest-independent protected-module theorem.

No numerical solver, external package, graph enumeration, or input file is used.
All coordinates are coefficients of formal variables; verifying a nonnegative
linear combination proves the inequality for every module satisfying the
analytic premises in forest-independent-agent38.md.
"""
from fractions import Fraction as F
from itertools import product

# Demand variables s1,s2,s3,p11,p12,p13,p22,p23,p33, then y, gap,
# then incompatible wedge counts c14,c24,c05,c15,c25,c45,c55,
# then one count for each possible unprotected-vertex configuration.
TYPES = [(i,) for i in range(1,4)] + [(i,j) for i in range(1,4) for j in range(i,4)]
D = (2,3,4,1,1,3)  # S1,S2,S3,L,P,T: active neighbor capacities
CONFLICTS = ((1,4),(2,4),(0,5),(1,5),(2,5),(4,5),(5,5))
CONFIGS = [c for c in product(range(5), repeat=6) if sum(c)<=4 and sum(c[3:])<=3]
K=18
N=K+len(CONFIGS)

def unit(i): return [F(j==i) for j in range(N)]
def vec(co): return list(map(F,co))+[F(0)]*(N-len(co))
def add(*v): return [sum(a) for a in zip(*v)]
def mul(k,v): return [k*a for a in v]
def sub(a,b): return add(a,mul(-1,b))
def cfgvec(f): return [F(0)]*K+[F(f(c)) for c in CONFIGS]
def wedge(c,i,j): return c[i]*c[j] if i!=j else c[i]*(c[i]-1)//2

x=vec([len(t) for t in TYPES]); s=vec([len(t)==1 for t in TYPES]); p=vec([len(t)==2 for t in TYPES]); e=vec([sum(t) for t in TYPES])
y=unit(9); gap=unit(10)
target=mul(F(1,13),add(mul(7,x),mul(4,y),mul(-1,e)))

def base(z):
    a=1-z
    c=[a**(t[0]+1) if len(t)==1 else a**t[0]+a**t[1]-a**sum(t) for t in TYPES]
    return add(vec(c),mul(z,y))

sigma=vec([0 if len(t)==1 else 1-sum(F(1,2)**d for d in t) for t in TYPES])
Q=[add(s,p),base(F(4,25)),add(p,mul(F(3,7),s),mul(F(2,7),y),mul(F(-4,7),sigma))]
z=F(7,20); a=1-z

def prob(i,j):
    if j==5:
        if i<3: return a**(D[i]+2)*z
        if i==3: return a**3*z*(1-a*a)
        if i==4: return a**3*z*z
        return a**5*z*z
    if j<3: return a**(D[i]+D[j]-1)
    if j==4:
        if i<3: return a**D[i]*z
        if i==3: return a*z*(1-a**3)
        return a*z*z
    if i<3: return a**D[i]*(1-a**max(1,4-D[i]))
    return a*(1-a**3)**2

def w(i,j): return prob(i,j)/(3*(D[i]+D[j])-1)

v=sub(base(z),cfgvec(lambda c:sum(w(i,j)*wedge(c,i,j) for i in range(6) for j in range(i,6))))
for k,(i,j) in enumerate(CONFLICTS): v[11+k]=w(i,j)
Q.append(v)

# A_j <= 0, E_j = 0. Only premises with nonzero certificate multipliers.
A=[sub(add(target,gap),b) for b in Q]
A += [sub(e,add(x,y)), sub(add(unit(11),unit(12)),mul(2,unit(3)))]
A += [sub(unit(11),cfgvec(lambda c:wedge(c,1,4))), sub(unit(12),cfgvec(lambda c:wedge(c,2,4)))]
A += [sub(unit(13),cfgvec(lambda c:wedge(c,0,3))), sub(unit(14),cfgvec(lambda c:wedge(c,1,5))), sub(unit(15),cfgvec(lambda c:wedge(c,2,5)))]
A += [sub(unit(16),mul(2,unit(3))), sub(unit(17),cfgvec(lambda c:wedge(c,5,5))), sub(unit(17),cfgvec(lambda c:wedge(c,3,5)))]
E=[sub(cfgvec(lambda c:1),y)]
for i in range(6):
    v=mul(i+2,unit(i)) if i<3 else mul(1 if i==3 else 2 if i==4 else 3,unit(3 if i==4 else 5))
    E.append(sub(cfgvec(lambda c:c[i]),v))

lam=[F(i,1000) for i in (42,111,289,558)]
eta=[F(i,100000) for i in (216,78,427,189,267,151,92,189,23,42)]
mu=[F(i,100000) for i in (-972,954,-40,235,944,612,245)]
epsilon=F(1,2000)
assert sum(lam)==1 and min(lam+eta)>=0
R=add(mul(-1,gap),mul(-epsilon,x),*[mul(k,v) for k,v in zip(lam+eta,A)],*[mul(-k,v) for k,v in zip(mu,E)])
assert R[10]==0
assert min(R[:10]+R[11:])>=0
assert len(CONFIGS)==195
print('Exact certificate:',len(CONFIGS),'configurations;',N-1,'nonnegative coefficient checks')
print('minimum non-gap coefficient =',min(R[:10]+R[11:]))
print('Conclusion: gap <= -|U|/2000 in a reduced module.')
