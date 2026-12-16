#!/usr/bin/env python3
"""Exact SymPy checks for the squared-quartic and quintic digit formulas."""
import sympy as s
u,v,w,t,h,p=s.symbols('u v w t h p')
R=s.Rational

def Q(delta):
    z=R(delta-1,4)
    terms=0
    for k in range(delta//4+1):
        for j in range((delta-4*k)//3+1):
            i,r=divmod(delta-4*k-3*j,2)
            if r: continue
            terms+=s.prod(z-l for l in range(i+j+k))/(s.factorial(i)*s.factorial(j)*s.factorial(k))*u**i*v**j*w**k
    return s.expand(terms)

def eq(a,b):
    assert s.cancel(a-b)==0,(a,b)

eq(Q(2),u/4)
eq(Q(10).subs(u,0),R(45,128)*v*v*w)
eq(Q(18).subs({u:0,w:0}),-R(663,65536)*v**6)
eq(Q(4),-R(3,32)*(u*u-8*w))
eq(Q(12).subs(w,u*u/8),R(77,2048)*v*v*(u**3-v*v))
eq(Q(20).subs(w,u*u/8),R(1045,2097152)*u*v*v*(3*u**6-63*u**3*v*v+56*v**4))
eq(Q(6),-R(5,128)*(u**3-8*u*w-4*v*v))
eq(Q(14).subs(w,(u**3-4*v*v)/(8*u)),R(39,8192)*v*v/u**2*(3*u**6+15*u**3*v*v+20*v**4))
eq(Q(22).subs(w,(u**3-4*v*v)/(8*u)),R(4641,8388608)*v*v/u**4*(u**12-15*u**9*v*v-84*u**6*v**4-72*u**3*v**6+96*v**8))
A=3+15*t+20*t*t;B=1-15*t-84*t*t-72*t**3+96*t**4
eq(s.rem(B,A,t),-R(3,5)*t-R(11,25));eq(A.subs(t,-R(11,15)),R(124,45));eq(s.resultant(A,B,t),7936)
for residue, bs1, bs2, abs1, abs2, neg1, neg2, power, apower in [
 (2,[-2*h-1,-h,2*h+1,h],[h,-2*h-1,-h,2*h+1], [2*h+1,h,2*h+1,h],[h,2*h+1,h,2*h+1],[2*h+1,h,0,0],[0,2*h+1,h,0],h+1,1),
 (3,[2*h+1,-h-1,-2*h-1,h+1],[-h-1,-2*h-1,h+1,2*h+1], [2*h+1,h+1,2*h+1,h+1],[h+1,2*h+1,h+1,2*h+1],[0,h+1,2*h+1,0],[h+1,2*h+1,0,0],h,-2)]:
    tot=lambda a:sum(a[i]*p**i for i in range(4))
    sub=lambda a:s.expand(a.subs(p,5*h+residue))
    eq(sub(5*tot(bs1)-(p**4-1)),0)
    eq(sub(5*tot(bs2)-2*(p**4-1)),0)
    eq(sub((p+1)*(tot(abs2)-tot(abs1))-power*(p**4-1)),0)
    eq(sub(5*(p+1)*(tot(neg2)-tot(neg1))-apower*(p**4-1)),0)
print('All squared-quartic and quintic digit identities verified.')
