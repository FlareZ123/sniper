#!/usr/bin/env python3
"""Exact polynomial coefficient certificates for the continuous PF4 boundary.
No external libraries. Polynomials over Z[q,v,a], sparse exponent triples.
"""
from collections import defaultdict
class P(dict):
    @staticmethod
    def c(n):return P({(0,0,0):n}) if n else P()
    @staticmethod
    def lift(x):return P.c(x) if isinstance(x,int) else x
    def __add__(a,b):
        b=P.lift(b); d=defaultdict(int,a)
        for k,v in b.items():d[k]+=v
        return P({k:v for k,v in d.items() if v})
    __radd__=__add__
    def __neg__(a):return P({k:-v for k,v in a.items()})
    def __sub__(a,b):return a+-P.lift(b)
    def __rsub__(a,b):return P.lift(b)+-a
    def __mul__(a,b):
        b=P.lift(b);d=defaultdict(int)
        for i,x in a.items():
            for j,y in b.items():d[tuple(u+v for u,v in zip(i,j))]+=x*y
        return P({k:v for k,v in d.items() if v})
    __rmul__=__mul__
    def __pow__(a,n):
        assert n>=0
        z=P.c(1)
        while n:
            if n&1:z=z*a
            n//=2
            if n:a=a*a
        return z
    def diff(a,i):
        d={}
        for k,c in a.items():
            if k[i]:
                j=list(k);j[i]-=1;d[tuple(j)]=c*k[i]
        return P(d)
    def coef(a,i,n):
        d={}
        for k,c in a.items():
            if k[i]==n:
                j=list(k);j[i]=0;d[tuple(j)]=c
        return P(d)
    def subst(a,x,y,z):
        variables=[P.lift(u) for u in (x,y,z)]
        powers=[[p**i for i in range(1+max((k[j] for k in a),default=0))] for j,p in enumerate(variables)]
        d=defaultdict(int)
        for k,c in a.items():
            for j,b in (powers[0][k[0]]*powers[1][k[1]]*powers[2][k[2]]).items():d[j]+=c*b
        return P({k:c for k,c in d.items() if c})
q=P({(1,0,0):1});v=P({(0,1,0):1});a=P({(0,0,1):1})
p=q+1;r=q*q+q+1;t=q*q+1;M=q*p*p*r*t;g=1+q*v
f2=a*a*q+(a+1)*(q-1);f3=a*(q*q*f2+(a+1)*q*(q*q-1));b=p+f2*v
H=M*a**4*g**3-3*a*a*g*g*q*p*r*t*b+q*r*t*g*b*b+2*M*a*a*g*v+2*a*f3*g*v*(v-1)*p*t-p*r*t*v*(q+f2*(v-1))-(a*q*f3+(a+1)*(q**3-1)*f2)*v*(v-1)*(v-q-1)
C=q*(q*q*v+q+1)*(q**3*v+q*q+q+1)*(q**4*v+q**3+q*q+q+1)
assert H.coef(2,4)==C and not H.coef(2,5)
Nq=H.diff(0)*C-H*C.diff(0);Nv=H.diff(1)*C-H*C.diff(1)
def positive(name,p):
    assert p and min(p.values())>0 and p.get((0,0,0),0)>0,(name,min(p.values()),p.get((0,0,0)))
    print(name,len(p),min(p.values()),p[(0,0,0)])
for j,sign in enumerate([1,1,-1,-1,1]):
    positive('a coefficient '+str(j), (sign*H.coef(2,j)).subst(q+2,v+1,a))
x=q+2;y=x*x+x+1+v;z=a+1
positive('Nq',Nq.subst(x,y,z))
positive('chain bound',(q*q*(q+1)*Nq+2*v*v*Nv).subst(x,y,z))
x=q+4;y=x*x+x+1+v
positive('H_a for q>=4',H.diff(2).subst(x,y,z))
assert H.subst(4,v,1)==-1190*(322*v**3+723*v*v+281*v+30)
print('PASS: all exact coefficient identities and signs')
