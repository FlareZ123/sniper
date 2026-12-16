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
        g=2-3*ell+norm(sh(m,-3))[1]-residual(terms)
        assert g.a>0,(m,terms,g.a);leaf_tail+=1;min_tail=min(min_tail,g.a)
    elif m>=6:
        u,v=exact(terms);g=2+alpha[m-3]-Q(v,u)
        assert g>=0,(m,terms,g);leaf_finite+=1;min_finite=min(min_finite,g)
for L,R in product(list(range(1,T+2))+[None],repeat=2):
    check(single(L,R),sm(L,R,1))
for L,M,R in product(list(range(1,T+2))+[None],list(range(T+2))+[None],list(range(1,T+2))+[None]):
    check(double(L,M,R),sm(L,M,R,2))
print('two-leaf signs:',leaf_finite,'exact,',leaf_tail,'tail; finite minimum=',min_finite,'tail lower>',float(min_tail))

# Universal transfer scores for caterpillar leaf sites. All coefficients exact;
# None is a tail r >= T+2, so every r-1 and r-2 remains >= T.
M1=Q(-77,1000);Mpos=Q(-140,1000);Mgen=Q(89,1000)
L1=Q(11,1000);Lgen=Q(178,1000);R1=Q(-145,1000)
def right_score(r):
    return residual([(1,0,(r,),1),(1,1,(sh(r,-1),),1)])-ell-Q(1,2)
def left_score(r,q,d):
    if r==0:return I(0)
    return residual([(0,0,(r,),1),(1-d,1,(sh(r,-1),),q)])
def middle_score(r,q,d):
    if r==0:terms=[(1,0,(0,),1),(1-d,0,(0,),q)]
    elif r==1:terms=[(1,0,(1,),1),(1,1,(0,),1),(2-d,1,(0,),q)]
    else:terms=[(1,0,(r,),1),(1,1,(sh(r,-1),),1),(2-d,1,(sh(r,-1),),q),(2-d,2,(sh(r,-2),),q)]
    return residual(terms)-ell-Q(1,2)
nr=nm=nl=0
for r0 in list(range(1,T+2))+[None]:
    v=right_score(r0);assert v.b<=R1,(r0,float(v.b));nr+=1
for r0 in list(range(T+2))+[None]:
    for q,d in [(Q(1,2),Q(1,2)),(Q(1),Q(1,2)),(Q(0),Q(0)),(Q(1),Q(0))]:
        x=middle_score(r0,q,d);y=left_score(r0,q,d)
        mb=Mgen if d==0 else (M1 if r0==0 else Mpos)
        lb=Lgen if d==0 else L1
        assert x.b<=mb,(r0,q,d,'middle',float(x.b),float(mb))
        assert y.b<=lb,(r0,q,d,'left',float(y.b),float(lb));nm+=1;nl+=1
print('block score boxes:',nr,nm,nl)
for m in list(range(6,T+3))+[None]:
    bb=1-3*ell+norm(sh(m,-3))[1]
    assert bb.a>=Q(-47,100),(m,float(bb.a))
    if m is None or m>=10:assert bb.a>=Q(-39,100),(m,float(bb.a))
a0=R1+L1;extra=Q(1,3)-Q(17,100)
assert Mgen-M1<=Q(17,100) and Lgen-L1<=Q(17,100)
assert extra>-M1
assert a0+5*M1<Q(-47,100)
assert a0+2*M1-extra<Q(-39,100)
assert a0+M1+2*Mpos<Q(-47,100)
assert a0+2*M1+Mpos<Q(-39,100)
assert (a0+M1+Q(1,2)-2*ell).b<Q(-47,100)
assert a0+2*M1<Q(-47,100)+Q(1,2)
def pp(a,b):return a[0]*b[0],a[1]*b[0]+a[0]*b[1]
def ap(a,b):return a[0]+b[0],a[1]+b[1]
def zp(a):return a[0],a[1]+a[0]
def caterpillar(l):
    A0,B0,C0=(1,0),(0,0),(1,0)
    k=l[-1];A0=(1,0)if k==0 else(0,0);B0=(k,k)
    for k in l[-2::-1]:
        t=ap(A0,B0);A0,B0,C0=(B0 if k==0 else(0,0)),ap(zp(C0),pp((k,k),t)),t
    u,v=ap(A0,B0);return Q(v,u)
def compositions(n,k):
    if k==1:yield (n,);return
    for a in range(n+1):
        for b in compositions(n-a,k-1):yield (a,)+b
small=0;gmin=Q(10)
for m in range(6,10):
    for l in compositions(4,m-2):
        v=2+1+alpha[m-3]-caterpillar((0,)+l+(0,));assert v>=0,(m,l,v)
        gmin=min(gmin,v);small+=1
print('small four-leaf exact checks:',small,'minimum gap',gmin)
print('PASS: all odd-branch transfer certificates')
