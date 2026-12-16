#!/usr/bin/env python3
"""Symbolic independent verification of the quartic collision identities.
GF(2) polynomial arithmetic and exact Newton polygons, no CAS dependency.
"""
from collections import Counter
from fractions import Fraction
from math import comb

class Poly:
    # monomials in (a,b,A,d,u), Boolean coefficients
    def __init__(self,x=0):
        if isinstance(x,Poly): self.s=x.s
        elif isinstance(x,int): self.s={(0,)*5} if x%2 else set()
        else: self.s=set(x)
    def __add__(self,b):return Poly(self.s^Poly(b).s)
    __radd__=__add__
    def __mul__(self,b):
        c=Counter(tuple(x+y for x,y in zip(v,w)) for v in self.s for w in Poly(b).s)
        return Poly(v for v,n in c.items() if n%2)
    __rmul__=__mul__
    def __pow__(self,n):
        r=Poly(1);a=self
        while n:
            if n&1:r=r*a
            a=a*a;n//=2
        return r
    def __eq__(self,b):return self.s==Poly(b).s
    def red(self):
        m=set(self.s);r=set()
        while m:
            v=m.pop();i,j,k,l,t=v
            if j>=2:
                for w in [(i,j-1,k,l,t),(i+1,j-2,k+1,l,t),(i,j-2,k,l,t+1)]:
                    if w in m:m.remove(w)
                    else:m.add(w)
            elif i>=2:
                for w in [(i-1,j,k,l,t),(i-2,j,k+1,l,t)]:
                    if w in m:m.remove(w)
                    else:m.add(w)
            elif v in r:r.remove(v)
            else:r.add(v)
        return Poly(r)
    def sub(self,vals):
        ans=Poly()
        for v in self.s:
            r=Poly(1)
            for i,n in enumerate(v):r=r*vals[i]**n
            ans=ans+r
        return ans

a,b,A,d,u=[Poly({tuple(int(i==j) for j in range(5))}) for i in range(5)]
v=a*b+A*a+d
qv=v.sub([a+1,b+a,A,d,u]).red()
assert qv==(v+b).red()
assert qv.sub([a+1,b+a,A,d,u]).red()==(v+a).red()
assert (v+a).sub([a+1,b+a,A,d,u]).red()==(v+b+a+1).red()
# Independent clearing of denominators h(v)+h(v)^(q^2).
# h(v)=v+v(v+b)(b+1)/(b+a)^2 and conjugate2 swaps
# v->v+a, b->b+1, a fixed.
N=(a*(b+a)**2*(b+a+1)**2+v*(v+b)*(b+1)*(b+a+1)**2+(v+a)*(v+a+b+1)*b*(b+a)**2).red()
E1=u**2+A**2*u+(A+1)*d**2+A*d+A**4
E0=A**4+A**3*u+A**3+A**2*u+A*d**2+A*u**2+d**2*u+d**2+d*u
assert N==a*E1+E0
C=A**2+d**2+d
U=(A**2+1)*d**2+A**2*d+A**3*(A**2+A+1)
assert E0+A*E1==C*u+U
E=U**2+A**2*U*C+((A+1)*d**2+A*d+A**4)*C**2
assert E==(C**2*E1).sub([a,b,A,d,u]) + (C*u+U)*(C*u+U+A**2*C)
assert all(i==j==t==0 for i,j,k,l,t in E.s)
print('Expanded E:',sorted((k,l) for i,j,k,l,t in E.s))

def hull(vals):
    H=[]
    for i,y in enumerate(vals):
        p=(i,y)
        while len(H)>=2 and (H[-1][0]-H[-2][0])*(y-H[-1][1]) <= (i-H[-1][0])*(H[-1][1]-H[-2][1]):H.pop()
        H.append(p)
    return H,[Fraction(y2-y1,x2-x1) for (x1,y1),(x2,y2) in zip(H,H[1:])]

for p,expected in [(E,[Fraction(-5,3),Fraction(-1,3)]),(E.sub([a,b,A+1,d+1,u]),[Fraction(-1),Fraction(-1,4),Fraction(1)])]:
    vals=[min(k for i,j,k,l,t in p.s if l==r) for r in range(7)]
    H,S=hull(vals)
    print('Newton valuations',vals,'hull',H,'slopes',S)
    assert S==expected
# Leading and next coefficients in d: A+1 and A.
assert {(k,l) for i,j,k,l,t in E.s if l==6}=={(0,6),(1,6)}
assert {(k,l) for i,j,k,l,t in E.s if l==5}=={(1,5)}
# Degree bounds after substituting A=a^2+a, u=b^2+b+A*a.
Ee=E.sub([a,b,a*a+a,d,u]);Te=(C*u+U).sub([a,b,a*a+a,d,b*b+b+(a*a+a)*a])
assert max(map(sum,Ee.s))==20 and max(map(sum,Te.s))==10
print('PASS quartic symbolic elimination and Newton polygon certificate')
