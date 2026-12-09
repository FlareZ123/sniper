"""Exact Q(sqrt(129)) certificate: fixed radial balanced-sign weight threshold."""
from fractions import Fraction as F
from itertools import combinations
from math import prod, factorial
from functools import lru_cache

class K:
    __slots__=('a','b')
    def __init__(self,a=0,b=0):
        if isinstance(a,K): self.a,self.b=a.a,a.b
        else:self.a,self.b=F(a),F(b)
    def __add__(self,x):
        x=K(x);return K(self.a+x.a,self.b+x.b)
    __radd__=__add__
    def __neg__(self):return K(-self.a,-self.b)
    def __sub__(self,x):return self+-K(x)
    def __rsub__(self,x):return K(x)+-self
    def __mul__(self,x):
        x=K(x);return K(self.a*x.a+129*self.b*x.b,self.a*x.b+self.b*x.a)
    __rmul__=__mul__
    def __truediv__(self,x):
        x=K(x);den=x.a*x.a-129*x.b*x.b
        assert den!=0
        return self*K(x.a/den,-x.b/den)
    def __rtruediv__(self,x):return K(x)/self
    def __pow__(self,n):
        if n<0:return (1/self)**(-n)
        z=K(1);a=self
        while n:
            if n&1:z=z*a
            a=a*a;n//=2
        return z
    def __eq__(self,x):
        x=K(x);return self.a==x.a and self.b==x.b
    def __bool__(self):return bool(self.a or self.b)
    def sign(self):
        if not self.a:return (self.b>0)-(self.b<0)
        if not self.b or (self.a>0)==(self.b>0):return (self.a>0)-(self.a<0)
        d=self.a*self.a-129*self.b*self.b
        assert d!=0
        return ((d>0)-(d<0))*((self.a>0)-(self.a<0))
    def __repr__(self):return f'K({self.a},{self.b})'

t=K(F(3,40),F(3,280))
assert 980*t*t-147*t-9==0 and t.sign()>0
assert (t-F(19,100)).sign()>0 and (F(1,5)-t).sign()>0
alpha=(21-77*t)/(784*t+48);beta=168*t/(784*t+48)

def parts(n,k,m=100):
    if k==0:
        if n==0:yield ()
        return
    for a in range(min(n,m),-1,-1):
        for b in parts(n-a,k-1,a):yield(a,)+b
mon=[a+b for j in range(7) for a in parts(j,4) for b in parts(6-j,4) if a>=b]
assert len(mon)==31
@lru_cache(None)
def partitions(n):
    if n==0:return [()]
    out=[]
    for pp in partitions(n-1):
        out.append(pp+((n-1,),))
        for i,q in enumerate(pp):out.append(pp[:i]+(q+(n-1,),)+pp[i+1:])
    return out
@lru_cache(None)
def coeffs(p):
    p=tuple(e for e in p if e);out={}
    for pp in partitions(len(p)):
        k=tuple(sorted(sum(p[i] for i in q) for q in pp));c=prod((-1)**(len(q)-1)*factorial(len(q)-1) for q in pp)
        out[k]=out.get(k,0)+c
    return [(k,c) for k,c in out.items() if c],prod(range(5-len(p),5))
def bmon(p,s):
    cs,d=coeffs(p);return sum(c*prod(s[i] for i in k) for k,c in cs)/d

def col(X,Y):
    return [(bmon(p[:4],X)*bmon(p[4:],Y)+bmon(p[:4],Y)*bmon(p[4:],X))/2 for p in mon]

def block(a,p2):
    h=1-2*a;q=(2*a*a+h*h-p2)/2;disc=h*h-4*q
    assert disc.sign()>0
    P=[K(2),K(h)]
    for k in range(2,7):P.append(h*P[-1]-q*P[-2])
    s=[2*a**k+P[k] for k in range(7)]
    assert s[0]==4 and s[1]==1 and s[2]==p2
    return s

def one(a,b):
    a,b=F(a),F(b);h=1-2*a;k=1-2*b
    ca=2*a**3+h**3-F(3,2)*h*(2*a*a+h*h)
    cb=2*b**3+k**3-F(3,2)*k*(2*b*b+k*k)
    A=F(3,2)*h-beta;D=F(3,2)*k-beta;B=-beta
    det=A*D-B*B
    p2=(D*(alpha-ca)-B*(alpha-cb))/det
    q2=(A*(alpha-cb)-B*(alpha-ca))/det
    X=block(a,p2);Z=block(b,q2)
    assert X[3]==Z[3] and X[3]==alpha+beta*(p2+q2)
    return X,[(-1)**j*u for j,u in enumerate(Z)]

def zero(a,b,c,d):
    return ([K((a**j+b**j)*(2 if j%2==0 else 0)) for j in range(7)],
            [K((c**j+d**j)*(2 if j%2==0 else 0)) for j in range(7)])

profiles=[('zero',1,1,1,1),('zero',4,1,4,0),('zero',4,4,1,0),
          ('one','-1/12','5/7'),('one','1/12','1/12'),('one','1/12','5/12'),
          ('one','1/9','7/12'),('one','1/7','9/11'),('one','4/11','6/5')]
cols=[]
for typ,*args in profiles:
    X,Y=(zero if typ=='zero' else one)(*args)
    assert X[1]+Y[1]==0 and X[3]+Y[3]==0
    s=X[1];r=X[2]+Y[2];d=X[3]-Y[3]
    assert (21-77*t)*s**3+168*t*s*r-(392*t+24)*d==0
    cols.append(col(X,Y))

v=(1,1,1,1,-1,-1,-1,-1)
def moment(a,uniform):
    parity={i for i in range(8) if a[i]%2}
    def mom(I):
        if uniform:return {0:F(1),2:F(-1,7),4:F(3,35),6:F(-1,7),8:F(1)}[len(I)]
        return prod(v[i] for i in I)
    val=7*sum(e*(e-1) for e in a)*mom(parity)
    val-=2*sum(a[i]*a[j]*mom(parity^{i,j}) for i,j in combinations(range(8),2) if a[i]*a[j])
    return F(val)/210
T=[moment(a,True)+t*moment(a,False) for a in mon]

M=[[col[i] for col in cols]+[T[i]] for i in range(31)]
for j in range(9):
    i=next(i for i in range(j,31) if M[i][j]);M[i],M[j]=M[j],M[i]
    den=M[j][j];M[j]=[x/den for x in M[j]]
    for i in range(31):
        if i!=j and M[i][j]:
            a=M[i][j];M[i]=[x-a*y for x,y in zip(M[i],M[j])]
weights=[M[j][-1] for j in range(9)]
assert all(c.sign()>0 for c in weights)
assert all(sum(weights[j]*cols[j][i] for j in range(9))==T[i] for i in range(31))

def mul(P,Q):
    out={}
    for a,c in P.items():
        for b,d in Q.items():
            m=tuple(x+y for x,y in zip(a,b));out[m]=out.get(m,0)+c*d
    return {a:c for a,c in out.items() if c}
def power(e):return [tuple(e if j==i else 0 for j in range(8)) for i in range(8)]
s={a:F(v[i],2) for i,a in enumerate(power(1))};r={a:1 for a in power(2)};d={a:v[i] for i,a in enumerate(power(3))}
basis=[mul(mul(s,s),s),mul(s,r),d]
M0=[[210*sum(c*moment(a,True) for a,c in mul(P,Q).items()) for Q in basis]for P in basis]
M1=[[210*sum(c*moment(a,False) for a,c in mul(P,Q).items()) for Q in basis]for P in basis]
assert M0==[[F(49152,7),F(49152,7),F(104448,35)],[F(49152,7),F(67584,7),F(29184,7)],[F(104448,35),F(29184,7),1920]]
assert M1==[[122880,86016,33792],[86016,55296,19968],[33792,19968,6528]]
g=[21-77*t,168*t,-(392*t+24)]
assert all(sum((M0[i][j]+t*M1[i][j])*g[j] for j in range(3))==0 for i in range(3))
assert sum(g[i]*g[j]*M1[i][j] for i in range(3) for j in range(3)).sign()<0
print('PASS: sharp Q(sqrt(129)) endpoint; 9 strictly positive weights, 31 exact orbit identities, 12 real-root pairs, Gram kernel and strict slope')
