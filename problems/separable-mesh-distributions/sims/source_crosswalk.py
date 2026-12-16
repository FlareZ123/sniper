#!/usr/bin/env python3
"""Finite-prefix crosswalk to formulas in Gao et al., without diagram labels.
Used only to identify distinct known displayed formula series; exact identity
certificates are provided separately for the mask classes.
"""
from fractions import Fraction as Q
from collections import defaultdict
from mesh_dp import dp
from equivalence import histogram_groups,orbit,transform,alg
N=8
T=2

def add(a,b):return [u+v for u,v in zip(a,b)]
def neg(a):return [-v for v in a]
def sub(a,b):return add(a,neg(b))
def mul(a,b):return [sum(a[i]*b[j-i] for i in range(j+1)) for j in range(N+1)]
def scale(a,k):return [k*v for v in a]
def div(a,b):
 c=[]
 for n in range(N+1):c.append((a[n]-sum(c[i]*b[n-i] for i in range(n)))/b[0])
 return c

def scalar(v):return [Q(v)]+[Q(0)]*N
one=scalar(1);zero=scalar(0);X=[Q(0),Q(1)]+[Q(0)]*(N-1)
def fixed(f):
 h=zero
 for _ in range(N+1):h=f(h)
 assert h==f(h)
 return h
F=fixed(lambda h:add(X,add(mul(h,h),mul(X,h))))
L=scale(add(F,X),Q(1,2));I=scale(sub(F,X),Q(1,2))
TX=scale(X,T);Ft=[v*T**i for i,v in enumerate(F)]
S=div(add(TX,I),sub(one,add(TX,I)))
G=fixed(lambda h:add(TX,add(mul(add(TX,L),h),mul(L,mul(h,h)))))
P={}
P['8/11/14']=add(F,scale(mul(mul(X,X),add(one,F)),T-1))
P['9/13']=add(F,scale(mul(mul(X,X),mul(add(one,F),add(one,F))),T-1))
P['10']=add(F,scale(mul(X,X),T-1))
P['12']=add(X,scale(sub(F,X),Q(T+1,2)))
P['15']=mul(F,add(one,scale(X,T-1)))
P['16']=add(F,scale(sub(F,mul(X,add(one,F))),T-1))
P['17']=fixed(lambda h:add(X,add(scale(mul(mul(h,h),h),T),add(scale(mul(X,mul(h,h)),T),scale(mul(X,h),T+1)))))
P['18 (32)']=add(F,mul(mul(X,add(one,F)),sub(S,F)))
P['19 (37)']=div(mul(mul(X,add(one,F)),add(one,Ft)),sub(one,mul(F,Ft)))
P['20/25/26']=scale(G,Q(1,T))
P['21']=fixed(lambda h:add(X,add(mul(scale(X,T),h),mul(add(one,scale(X,1-T)),mul(h,h)))))
P['22']=div(mul(X,add(one,scale(X,T-1))),sub(sub(one,scale(L,2)),scale(mul(X,X),T-1)))
P['23/24']=add(L,sub(div(G,add(one,G)),TX))
P['27 (61)']=div(F,sub(one,scale(mul(X,add(one,F)),T-1)))
P['27 (62,63 with record G)']=div(add(X,scale(mul(mul(X,X),add(one,G)),T-1)),sub(one,scale(L,2)))
P['28']=div(add(X,scale(mul(X,L),T-1)),sub(sub(one,scale(L,2)),scale(mul(X,L),T-1)))
P['29']=div(F,sub(one,scale(F,T-1)))

groups=histogram_groups(); lookup={m:i for i,g in enumerate(groups) for r in g for m in orbit(r)}
same=defaultdict(list)
for m in range(512):
 if lookup[m]==lookup[transform(m,lambda x,y:(x,2-y))]:same[lookup[m]].append(m)
reps=sorted(min(v) for v in same.values() if alg(v[0]))
h={m:[sum(c*T**k for k,c in d.items()) for d in dp(m,0,N)] for m in reps}
seen=set()
for label,v in P.items():
 matches=[m for m,w in h.items() if w==v];seen.update(matches)
 print(label,'matches',matches,'prefix',list(v[:6]))
print('unmatched algebraic classes',sorted(set(reps)-seen))
