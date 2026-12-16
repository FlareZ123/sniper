#!/usr/bin/env python3
"""Exact rational replay of the five-bit double-fibre entropy obstruction."""
from fractions import Fraction as F
from itertools import product
from collections import Counter
W=(1,2,3,4,8)
P=(F(9,10),F(1,2),F(9,10),F(1,2),F(3,5))
V=(1,0,-1,0,0)
N=16

def log_unit(x):
    assert 1 <= x <= 2
    t=(x-1)/(x+1)
    lower=2*sum((t**(2*j+1)/(2*j+1) for j in range(N)),F(0))
    return lower,lower+2*t**(2*N+1)/((2*N+1)*(1-t*t))

def log_int(x):
    assert isinstance(x,int) and x>=1
    k=x.bit_length()-1
    a,b=log_unit(F(x,2**k))
    c,d=log_unit(F(2))
    return a+k*c,b+k*d

def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return c

def poly(w,p,v):
    # Coefficients through order t^2, returned as derivatives.
    A,B,C=[F(1)],[F(0)],[F(0)]
    for weight,prob,vel in zip(w,p,v):
        f=[1-prob]+[F(0)]*(weight-1)+[prob]
        g=[F(-vel)]+[F(0)]*(weight-1)+[F(vel)]
        C=[a+b for a,b in zip(mul(C,f),mul(B,g))]
        B=[a+b for a,b in zip(mul(B,f),mul(A,g))]
        A=mul(A,f)
    return A,B,[2*x for x in C]

counts=Counter(sum(x*y for x,y in zip(bits,W))
               for bits in product((0,1),repeat=len(W)))
assert set(counts)==set(range(19))
assert all(counts[s]==(2 if 3<=s<=15 else 1) for s in counts)
q,d,dd=poly(W,P,V)
assert sum(q)==1 and sum(d)==sum(dd)==0 and min(q)>0
D=2000
assert all((x*D).denominator==1 for x in q+d+dd)
A=[int(x*D) for x in q]
B=[int(x*D) for x in d]
C=[int(x*D) for x in dd]
# Independent direct enumeration.
q2=[F(0)]*19; d2=q2.copy(); dd2=q2.copy()
for bits in product((0,1),repeat=5):
    s=sum(x*y for x,y in zip(bits,W))
    atom=F(1)
    for x,p in zip(bits,P):
        atom*=p if x else 1-p
    u=[F(v)*(F(x)-p)/(p*(1-p)) for x,p,v in zip(bits,P,V)]
    q2[s]+=atom
    d2[s]+=atom*sum(u)
    dd2[s]+=atom*(sum(u)**2-sum(x*x for x in u))
assert (q,d,dd)==(q2,d2,dd2)
penalty=sum((x*x/y for x,y in zip(d,q)),F(0))
assert penalty==F(26,9)
rho=F(1)
for x,y in zip(A,C):
    assert y%200==0
    rho*=F(x)**(-y//200)
assert rho==F(41**20*11**10*5**5,2**12*3**49)>2**60
lo=hi=-penalty
for x,y in zip(A,dd):
    l,h=log_int(x)
    if y>=0:
        lo-=y*h; hi-=y*l
    else:
        lo-=y*l; hi-=y*h
assert F(15258,10000)<lo<=hi<F(15260,10000)
assert hi-lo<F(1,10**15)
for i,j in [(16,0),(18,2)]:
    assert d[i]==d[j]==0 and dd[i]==-F(3,10) and dd[j]==-F(1,5)
i,j=17,1
assert (q[i],q[j],d[i],d[j],dd[i],dd[j])==(F(27,2000),F(18,2000),-F(3,20),F(1,10),F(3,10),F(1,5))
assert d[i]**2/q[i]+d[j]**2/q[j]-(d[i]+d[j])**2/(q[i]+q[j])==F(8,3)
print("A =",A,"\nB =",B,"\nC =",C)
print("Fisher penalty",penalty,"curvature",float(lo),float(hi),"width",float(hi-lo))
print("PASS: exact 1.5258 < H''(0) < 1.5260; max fibre two; distinct weights")
