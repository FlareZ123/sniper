#!/usr/bin/env python3
"""Exact degree-nine sign classification, using integer/rational certificates."""
from symmetric_boundary_agent49 import S,Q,s,x,v,certify
from math import comb
b,w,y=S.symbols('b w y')
p=(1-s)**2+4*s*x*x
q=b*b+4*s*s+4*s*b*x
R=sum(comb(4,j)*comb(2,k)*(2*s)**(4-j)*b**j*s**k*S.chebyshevt(4+2*k-j,x) for j in range(5) for k in range(3))
K=(2*(q-4*p)**3+27*p*q*q+27*R).expand()
coef,fs=S.factor_list(S.discriminant(K,x))
assert coef>0
assert sorted((S.total_degree(f),m) for f,m in fs)==[(1,30),(3,3),(5,1),(5,2),(7,3),(9,1)]
F=max((f for f,m in fs),key=S.total_degree)
F_y=sum(c*y**(i[0]//2) for i,c in S.Poly(F,b).terms());assert F_y.subs(y,b*b).expand()==F
D3=[f for f,m in fs if S.total_degree(f)==5 and m==1][0]
D2=[f for f,m in fs if S.total_degree(f)==7][0]
D1=[f for f,m in fs if S.total_degree(f)==5 and m==2][0]
assert any(S.expand(f-s)==0 and m==30 for f,m in fs)
assert any(S.expand(f-(4*s**3+b*b))==0 and m==3 for f,m in fs)
L=Q(367,1000)
print('convex y',certify(-S.diff(F_y,y,2),(s,y),((Q(0),L),(Q(0),Q(1))),True),flush=True)
assert S.expand(F.subs(b,0)-128*(3*s-1)*(24*s**4+3*s*s+4)**2)==0
G=S.cancel(F.subs(b,1-s)/s).expand()
assert S.Poly(G,s).count_roots(0,1)==2
for a0,a1 in [(Q(221920,10**6),Q(221921,10**6)),(Q(366664,10**6),Q(366665,10**6))]:
 assert S.Poly(G,s).count_roots(a0,a1)==1
assert G.subs(s,0)>0 and G.subs(s,Q(1,3))<0 and G.subs(s,1)>0
print('saturated polynomial',G,flush=True)
print('outside',certify(-F.subs(b,(1-s)*w).expand(),(s,w),((L,Q(1)),(Q(0),Q(1))),True),flush=True)
for name,f in [('D1',D1),('D2',D2)]:
 print(name,'small constant',certify(-S.cancel(f.subs(b,0)/s**3),(s,),((Q(0),Q(1,10)),),True),flush=True)
 for (j,),c in S.Poly(f,b).terms():
  if j:print(name,'small b coefficient',j,certify(-c,(s,),((Q(0),Q(1,10)),),True),flush=True)
 print(name,'large triangle',certify(-f.subs(b,(1-s)*w).expand(),(s,w),((Q(1,10),L),(Q(0),Q(1))),True),flush=True)
print('D3 small',certify(-D3.subs(b,(1-s)*w).expand(),(s,w),((Q(0),Q(1,10)),(Q(0),Q(1))),True),flush=True)
assert S.expand(D3.subs(b,1-s)-9*(s+1)**2*(5*s-1)**2*(5*s+4))==0
A=S.cancel((D3-D3.subs(b,1-s))/((1-s)**2-b*b)).expand()
print('D3 gap',certify(-A,(s,b),((Q(1,10),L),(Q(0),Q(1))),True),flush=True)
assert S.expand(F.subs(s,0)-4*(b-1)*(b+1)*(b*b+8)**3)==0
Qdiag=S.chebyshevt(6,x)+3*s*S.chebyshevt(4,x)+b*S.chebyshevt(3,x)
assert S.expand(S.discriminant(Qdiag,x)+764411904*F)==0
print('decreasing near beta',certify(S.diff(F_y,y).subs(y,(1-s)**2).expand(),(s,),((Q(9,25),L),),True),flush=True)
assert K.coeff(x,8)==55296*s**6
for e in [-1,1]:
 assert S.expand(K.subs(x,e)-2*(s+e*b-1)*(3*s+e*b+1)*(12*s*s+4*e*s*b+16*s+b*b+8)**2)==0
print('PASS: full stability equivalent to a+b<=1 plus all-diagonal unimodularity',flush=True)
