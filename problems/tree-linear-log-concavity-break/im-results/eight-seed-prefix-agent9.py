#!/usr/bin/env python3
"""Exact certificate: 8-vertex boundary seed, fixed depth 15.
Only Python standard library. All probability bounds rational; the integer
polynomials are coordinatewise rounded down, and missing mass is explicit.
"""
from fractions import Fraction as F

E=[(0,1),(1,2),(2,3),(1,4),(4,5),(5,6),(6,7)]
C=[[0]*9 for _ in range(2)]
for m in range(1<<8):
    if all(not ((m>>u)&1 and (m>>v)&1) for u,v in E):
        C[m&1][m.bit_count()]+=1
assert [max(i for i,x in enumerate(c) if x) for c in C]==[4,4]

def Z(c,l):
    return sum(x*l**i for i,x in enumerate(c))

def mean(c,l):
    return sum(i*x*l**i for i,x in enumerate(c))/Z(c,l)

def R(l):
    return Z(C[1],l)/Z(C[0],l)

lo,hi=F(582474020756,10**11),F(582474020757,10**11)
L,U=lo*(1+lo)**2,hi*(1+hi)**2
assert R(L)>lo and R(U)<hi
p_lo,p_hi=lo/(1+lo),hi/(1+hi)
D,P=10**12,853474276004
p0=F(P,D)
assert max(abs(p_lo-p0),abs(p_hi-p0))<F(1,10**12)
assert 4*p_lo*p_lo>2
d_lo=mean(C[1],L)-mean(C[0],U)
d_hi=mean(C[1],U)-mean(C[0],L)
assert 0<d_lo<=d_hi<F(1,3)
v0=p_lo*(1-p_lo)/(2*p_lo*p_lo-(1-p_lo)-1/(2*p_lo))
assert v0<F(173,1000)

# Coordinatewise lower probability approximation, using carry-free packing.
Q=1<<64; W=17 # base 2^136 > Q^2

def mul(a,b):
    assert sum(a)<=Q and sum(b)<=Q
    x=int.from_bytes(b''.join(t.to_bytes(W,'little') for t in a),'little')
    y=int.from_bytes(b''.join(t.to_bytes(W,'little') for t in b),'little')
    z=(x*y).to_bytes(W*(len(a)+len(b)-1),'little')
    out=[int.from_bytes(z[i:i+W],'little')//Q for i in range(0,len(z),W)]
    assert sum(out)<=Q
    return out

def mix(a,b):
    assert len(a)==len(b)
    return [((D-P)*x+P*y)//D for x,y in zip(a,b)]

f0,f1=[Q,0],[0,Q]
d=15
for _ in range(d-1):
    g=mix(f0,f1)
    f0,f1=mul(g,g),mul(f0,f0)
g=mix(f0,f1)
a,b=mul(mul(g,g),g),mul(mul(f0,f0),f0)
num=[(D*x+P*y)//(D+P) for x,y in zip(a,b)]
M=3*2**(d-1)
assert len(num)==M+1
eta=F(Q-sum(num),Q)
assert 0<=eta<F(1,10**8)
tv=F(3*(2**d-1)+1,10**12)
V=M*F(173,1000); vn,vd=V.numerator,V.denominator
w=1461

def low(k,c):
    t=w-1-abs(k-c)
    if t<=0:return 0
    den=t*t*vd
    return max(0,Q*(den-vn)//den)

def high(k,c):
    t=abs(k-c)-(w+1)
    if t<=0:return Q
    den=vn+t*t*vd
    return (Q*vn+den-1)//den

a0=F(sum(n*low(k,20136) for k,n in enumerate(num)),Q*Q)-tv
a2=F(sum(n*low(k,25102) for k,n in enumerate(num)),Q*Q)-tv
b1=F(sum(n*high(k,22619) for k,n in enumerate(num)),Q*Q)+eta+tv
assert a0>F(32,100) and a2>F(32,100) and b1<F(29,100)
assert F(32,100)**2>F(29,100)**2
mu_upper=mean([x+y for x,y in zip(*C)],U)
mean_lim_upper=mu_upper+p_hi/(1+p_hi)-p_lo*p_lo*d_lo/(1+p_lo)
assert mean_lim_upper/F(14,3)<1-F(49,1000)
assert L>271 and U<272
rpad=U/F(2**11)/(1-F(11,1+2*L))
assert rpad/(1+rpad)<F(12,100)
assert F(88,100)/(12+F(1,1000))>F(73,1000)
print('seed coefficients:',C)
print('r, lambda bracket:',float(lo),float(hi),float(L),float(U))
print('variance upper:',float(v0),'omitted mass:',float(eta),'TV:',float(tv))
print('prefix mass bounds:',float(a0),float(b1),float(a2),'strict gap:',float(a0*a2-b1*b1))
print('subcubic rank deficit lower:',float(1-mean_lim_upper/F(14,3)))
print('padding root prob upper:',float(rpad/(1+rpad)))
print('certified c=0.049 subcubic and c=0.073 unrestricted')
