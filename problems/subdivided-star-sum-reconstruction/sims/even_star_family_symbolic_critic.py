import sympy as sp
z,A=sp.symbols('z A');G=(1-A)/(1-z**8)
# P excludes empty prefix, append identity using D,W endpoint; lengths represented by monomial.
def pair(u,v):
 d=w=0;P=[0]*4
 for i,(a,b) in enumerate(zip(map(int,u),map(int,v)),1):
  d+=a-b;w+=a+b-1
  for j,x in enumerate((1,d,w,d*w)):P[j]+=x*z**i
 return (z**len(u),d,w,P)
def rep(u,v):
 Z,d,w,P=pair(u,v);assert Z==z**8 and d==w==0
 return A,0,0,[G*p for p in P]
def cat(a,b):
 Z,d,w,P=a;Y,e,v,Q=b;s,t,u,h=Q
 return Z*Y,d+e,w+v,[P[0]+Z*s,P[1]+Z*(t+d*s),P[2]+Z*(u+w*s),P[3]+Z*(h+d*u+w*t+d*w*s)]
def product(*a):
 from functools import reduce
 return reduce(cat,a)
def poly(a):return [1+a[3][0],*a[3][1:]]
B=poly(cat(rep('10101001','01100101'),pair('10','01')))
C=poly(product(pair('011','110'),rep('00110101','10101100'),pair('011','110'),rep('01010011','11001010'),pair('010','110')))
for name,P in [('B',B),('C',C)]:
 print(name)
 for x in P:print(sp.factor(x))
inv=lambda p:p.subs({z:1/z,A:1/A}, simultaneous=True)
def inter(P):
 s,d,w,h=P
 return h*inv(s)+s*inv(h)-d*inv(w)-w*inv(d)
s,d,w,h=B;S,D,W,H=C
J=z*((1+z)*(d*S+s*D+h*S+d*W+w*D+s*H)+z*(s*S+w*S+s*W))
F=inter(B)+inter(C)+J+inv(J)
print('checking');print(sp.cancel(F))
# First moment sym identity.
def first(P):
 s,d,w,h=P
 # signed first moment is sum D_j-D_i, antisym Laurent: I(z)-I(1/z)
 return d*inv(s)-s*inv(d)
J1=z*((1+z)*(d*S+s*D)+z*s*S)
print('first',sp.cancel(first(B)+first(C)+J1-inv(J1)+(z-1/z)))
