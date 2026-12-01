#!/usr/bin/env python3
"""Independent checks of original 14-seed phase bounds and 8-seed frontier.
Uses direct rooted-polynomial construction; exact rational moments, and a
separate carry-free convolution implementation with a larger base.
"""
from fractions import Fraction as F

def mulsmall(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,x in enumerate(a):c[i]+=x
 for i,x in enumerate(b):c[i]+=x
 return c

def rooted(*children):
 z0,z1=[1],[0,1]
 for a,b in children:
  z0=mulsmall(z0,add(a,b));z1=mulsmall(z1,a)
 return z0,z1

def val(c,x):return sum(a*x**i for i,a in enumerate(c))
def mean(c,x):return sum(i*a*x**i for i,a in enumerate(c))/val(c,x)
def ratio(seed,x):a,b=seed;return val(b,x)/val(a,x)
leaf=rooted();edge=rooted(leaf);s=edge
for _ in range(2):s=rooted(rooted(s,s))
assert s==([1,13,66,167,222,146,37,1],[0,1,12,56,130,160,100,25])
assert ratio(s,F(15000))>24 and ratio(s,F(16900))<25
p=F(24,25);v0=(1-p)/(2*p*p-(1-p)-1/(2*p))
assert F(37,15000)<F(1,3)
assert v0/(3*p*p)<F(12,1000) and 2*v0/3<F(22,1000)
A=F(48,100)*F(1,2)*(1-F(12,1000)/F(19,100)**2)*(1-F(22,1000)/F(19,100)**2)
B=(F(1,2)*F(12,1000)+F(52,100)*F(22,1000))/F(29,100)**2
assert A>B**2
assert F(1,40000)<1/F(33801)
Rpad=F(16900,2**18)/(1-F(18,30001))
assert Rpad<F(1,15) and F(15,16)/F(1901,100)>F(49,1000)
print('original independent polynomial / phase checks PASS, margin',float(A-B*B))
# Agent9 eight-seed frontier exact replay. Use Q=2^72, packed 20-byte digits.
seed8=rooted(rooted(edge,rooted(rooted(edge))))
assert seed8==([1,7,15,10,1],[0,1,6,11,6])
rl,rh=F(582474020756,10**11),F(582474020757,10**11)
L,U=rl*(1+rl)**2,rh*(1+rh)**2
assert ratio(seed8,L)>rl and ratio(seed8,U)<rh
pl,pu=rl/(1+rl),rh/(1+rh)
p0=F(853474276004,10**12)
assert max(abs(pl-p0),abs(pu-p0))<F(1,10**12)
dlow=mean(seed8[1],L)-mean(seed8[0],U);dhigh=mean(seed8[1],U)-mean(seed8[0],L)
assert 0<dlow<=dhigh<F(1,3)
assert pl*(1-pl)/(2*pl**2-(1-pl)-1/(2*pl))<F(173,1000)
assert 1-(mean(add(*seed8),U)+pu/(1+pu)-pl**2*dlow/(1+pl))/F(14,3)>F(49,1000)
assert F(272,2**11)/(1-F(11,543))<F(12,88)
assert F(88,100)/F(12001,1000)>F(73,1000)
Q=1<<72; W=20

def mul(a,b):
 assert sum(a)<=Q and sum(b)<=Q
 x=int.from_bytes(b''.join(t.to_bytes(W,'little') for t in a),'little')
 y=int.from_bytes(b''.join(t.to_bytes(W,'little') for t in b),'little')
 z=(x*y).to_bytes(W*(len(a)+len(b)-1),'little')
 return [int.from_bytes(z[i:i+W],'little')//Q for i in range(0,len(z),W)]

def mix(a,b,r):
 k,n=r.numerator,r.denominator
 return [((n-k)*x+k*y)//n for x,y in zip(a,b)]
f0,f1=[Q,0],[0,Q]
for _ in range(14):
 g=mix(f0,f1,p0);f0,f1=mul(g,g),mul(f0,f0)
g=mix(f0,f1,p0)
v=mix(mul(mul(g,g),g),mul(mul(f0,f0),f0),p0/(1+p0))
M=3*2**14
assert len(v)==M+1
eta=F(Q-sum(v),Q);tv=F(3*(2**15-1)+1,10**12)
var=M*F(173,1000)
# Sum exact rational bounds without constructing huge common denominator: each
# kernel rounded down/up with scale Q, distinct precision from Agent9.
S=[0,0,0]
for k,n in enumerate(v):
 for j,c in enumerate((20136,22619,25102)):
  if j==1:
   t=max(0,abs(k-c)-1462);b=var/(var+t*t)
   kern=-(-b*Q).__floor__()
  else:
   t=1460-abs(k-c);b=max(F(0),1-var/(t*t)) if t>0 else F(0)
   kern=(b*Q).__floor__()
  S[j]+=n*kern
L=F(S[0],Q*Q)-tv;R=F(S[2],Q*Q)-tv;B=F(S[1],Q*Q)+tv+eta
assert L>F(32,100) and R>F(32,100) and B<F(29,100)
assert L*R>B*B
print('eight-seed independent precision replay PASS',float(L),float(B),float(R),'margin',float(L*R-B*B),'eta',float(eta))
