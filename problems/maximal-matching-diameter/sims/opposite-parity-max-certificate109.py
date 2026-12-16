#!/usr/bin/env python3
"""Exact rational finite and infinite-box certificate; see manuscript for Binet bounds."""
from fractions import Fraction as Q
from itertools import product
T=25
class I:
    def __init__(self,a,b=None):self.a=Q(a);self.b=Q(a if b is None else b);assert self.a<=self.b
    def __add__(self,o):
        if not isinstance(o,I):o=I(o)
        return I(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,o):return self+-asI(o)
    def __rsub__(self,o):return asI(o)+-self
    def __mul__(self,o):
        o=asI(o);v=[a*b for a,b in product((self.a,self.b),(o.a,o.b))];return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=asI(o);assert o.a>0;return self*I(1/o.b,1/o.a)
    def __pow__(self,n):
        assert isinstance(n,int) and self.a>=0
        return I(1)/self**(-n) if n<0 else I(self.a**n,self.b**n)
def asI(o):return o if isinstance(o,I) else I(o)
r=I(Q(132471795,10**8),Q(132471796,10**8))
assert r.a**3-r.a-1<0<r.b**3-r.b-1
assert r.a**3>Q(9,4)
ell=(r+1)/(2*r+3)
c0=r**2*(r+1)/(2*r+3)
gamma=2*ell+r/(r+1)*ell-1-2*r/(2*r+3)*ell
assert c0.a>Q(1,2) and c0.b<1 and 0<ell.a<=ell.b<1 and -1<gamma.a<=gamma.b<1
q=Q(2,3);e=4*q**T;eps=e*(7+2*T)/(1-e)
assert e<1 and eps<Q(1,50)
assert q*(9+2*T)<7+2*T
N=[1,1,1];D=[0,0,1]
for j in range(3,3*T+10):
    N.append(N[j-2]+N[j-3]);D.append(D[j-2]+D[j-3]+N[j])
alpha=[Q(d,n) for d,n in zip(D,N)]
beta=[I(a)-j*ell for j,a in enumerate(alpha)]
A=[I(n)/r**j for j,n in enumerate(N)]
Btail=gamma+I(-eps,eps);Atail=c0*I(1-e,1+e)
def norm(j):return (Atail,Btail) if j is None else (A[j],beta[j])
def sh(j,k):return None if j is None else j+k
def sm(*args):return None if any(x is None for x in args) else sum(args)
finite=tail=0
for a,b in product(list(range(T))+[None],repeat=2):
    if a is not None and b is not None:
        g=alpha[a+b+1]-alpha[a]-alpha[b];assert g>=0
        assert (g==0)==(tuple(sorted((a,b))) in [(0,0),(0,2),(2,2)])
        finite+=1
    else:
        g=ell+norm(sm(a,b,1))[1]-norm(a)[1]-norm(b)[1]
        assert g.a>0,(a,b,g.a);tail+=1
for a,b in product(list(range(3,T))+[None],repeat=2):
    if a is not None and b is not None:
        assert 1+alpha[a+b-2]-alpha[a]-alpha[b]>0;finite+=1
    else:
        g=1-2*ell+norm(sm(a,b,-2))[1]-norm(a)[1]-norm(b)[1]
        assert g.a>0,(a,b,g.a);tail+=1
print('path signs:',finite,'exact,',tail,'tail; eps=',float(eps))
def exact(terms):
    c=d=0
    for shift,deleted,sizes,mul in terms:
        u=mul;v=mul*shift
        for j in sizes:
            assert j is not None and j>=0
            u,v=u*N[j],v*N[j]+u*D[j]
        c+=u;d+=v
    return c,d
def residual(terms):
    c=I(0);d=I(0)
    for shift,deleted,sizes,mul in terms:
        u=mul*r**(-deleted);v=I(shift)-deleted*ell
        for j in sizes:
            a,b=norm(j);u=u*a;v=v+b
        c=c+u;d=d+u*v
    return d/c
def candidate(m):return [(1,0,(m,),1),(1,1,(2,sh(m,-3)),1)]
def single(L,R):return [(1,1,(L,R),2),(1,2,(sh(L,-1),R),1),(1,2,(L,sh(R,-1)),1)]
def double(L,M,R):
    if M==0:
        return [(1,2,(L,R),1)]+[(2,2+a+b,(sh(L,-a),sh(R,-b)),1) for a,b in product(range(2),repeat=2)]
    ans=[]
    for a,b in product(range(3),repeat=2):
        mid=sh(M,-int(a==2)-int(b==0))
        if mid is not None and mid<0:continue
        ans.append((2,2+int(a!=1)+int(b!=1),(sh(L,-int(a==0)),mid,sh(R,-int(b==2))),1))
    return ans
leaf_finite=leaf_tail=0;min_finite=Q(10);min_tail=Q(10)
def check(terms,m):
    global leaf_finite,leaf_tail,min_finite,min_tail
    if m is None:
        g=residual(candidate(m))-residual(terms)
        assert g.a>0,(m,terms,g.a);leaf_tail+=1;min_tail=min(min_tail,g.a)
    elif m>=6:
        c,d=exact(candidate(m));u,v=exact(terms);g=Q(d,c)-Q(v,u)
        assert g>0,(m,terms,g);leaf_finite+=1;min_finite=min(min_finite,g)
for L,R in product(list(range(1,T+2))+[None],repeat=2):
    check(single(L,R),sm(L,R,1))
for L,M,R in product(list(range(1,T+2))+[None],list(range(T+2))+[None],list(range(1,T+2))+[None]):
    check(double(L,M,R),sm(L,M,R,2))
print('two-leaf signs:',leaf_finite,'exact,',leaf_tail,'tail; finite minimum=',min_finite,'tail lower>',float(min_tail))
