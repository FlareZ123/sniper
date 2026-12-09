"""Exact rational certificate for a strict higher-rank endpoint coefficient gap.
No external packages. All enclosures use Fraction and a log series with remainder.
"""
from fractions import Fraction as F

class I:
    def __init__(self,a,b=None):
        if isinstance(a,I): self.a,self.b=a.a,a.b; return
        self.a,self.b=F(a),F(a if b is None else b)
        assert self.a<=self.b
    def __add__(x,y):
        y=I(y); return I(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x): return I(-x.b,-x.a)
    def __sub__(x,y): return x+-I(y)
    def __rsub__(x,y): return I(y)+-x
    def __mul__(x,y):
        y=I(y); z=[x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b]; return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=I(y); assert y.a*y.b>0; return x*I(1/y.b,1/y.a)
    def __rtruediv__(x,y): return I(y)/x
    def sq(x): return I(0 if x.a<=0<=x.b else min(x.a*x.a,x.b*x.b),max(x.a*x.a,x.b*x.b))
    def show(x): return (float(x.a),float(x.b))

def log_unit(x,N=36):
    assert 1<=x<=2
    z=(x-1)/(x+1)
    y=sum((2*z**(2*k+1)/F(2*k+1) for k in range(N)),F(0))
    e=2*z**(2*N+1)/(F(2*N+1)*(1-z*z))
    return I(y,y+e)

def log_rat(x):
    assert x>0
    k=0
    while x<1: x*=2; k-=1
    while x>2: x/=2; k+=1
    return log_unit(x)+k*log_unit(F(2))

def ilog(x):
    x=I(x); return I(log_rat(x.a).a,log_rat(x.b).b)

def det3(A):
    return A[0][0]*(A[1][1]*A[2][2]-A[1][2]*A[2][1])-A[0][1]*(A[1][0]*A[2][2]-A[1][2]*A[2][0])+A[0][2]*(A[1][0]*A[2][1]-A[1][1]*A[2][0])

X=[[F(v,10000) for v in row] for row in [[4984,4124,149],[4124,4985,0],[149,0,31]]]
d=[X[i][i] for i in range(3)]
assert sum(d)==1 and d[0]>0 and d[0]*d[1]-X[0][1]**2>0 and det3(X)>0

def poly(x): return det3([[(x if i==j else 0)-X[i][j] for j in range(3)] for i in range(3)])

def root(a,b):
    a,b=F(a),F(b); fa,fb=poly(a),poly(b); assert fa*fb<0
    for _ in range(80):
        c=(a+b)/2; fc=poly(c)
        if fc==0: return I(c)
        if fa*fc<0: b=c; fb=fc
        else: a=c; fa=fc
    return I(a,b)

lam=[root('0.001','0.003'),root('0.08','0.10'),root('0.90','0.93')]
assert lam[0].b<lam[1].a and lam[1].b<lam[2].a

def mm(A,B): return [[sum((A[i][k]*B[k][j] for k in range(3)),I(0)) for j in range(3)] for i in range(3)]

def projector(i):
    P=[[I(int(j==k)) for k in range(3)] for j in range(3)]
    for r in range(3):
        if r==i: continue
        B=[[(I(X[j][k])-lam[r]*int(j==k))/(lam[i]-lam[r]) for k in range(3)] for j in range(3)]
        P=mm(P,B)
    return P

K=[[I(0) for _ in range(3)] for _ in range(3)]
second=I(0)
for i in range(3):
    l=lam[i]; h=ilog(l); P=projector(i)
    second+=l*h.sq()
    for j in range(3):
        for k in range(3): K[j][k]+=l*h*P[j][k]
for block in [(0,),(1,2)]:
    for j in block:
        for k in block: second-=2*K[j][k].sq()/(d[j]+d[k])
phi=second/2

# Unique rank-one maximizer: (x-1)log x-2(x+1)=0, x>1.
def h(x): return (x-1)*log_rat(x)-2*(x+1)
a,b=F(11),F(12)
assert h(a).b<0<h(b).a
for _ in range(55):
    c=(a+b)/2; v=h(c)
    if v.b<0: a=c
    elif v.a>0: b=c
    else: raise AssertionError('increase log series order')
x=I(a,b)
rank_one=x*ilog(x).sq()/(2*(x+1).sq())
assert phi.a>F(2223,10000) and rank_one.b<F(2197,10000)
assert phi.a-rank_one.b>F(26,10000)
print('positive eigenvalue brackets:',[l.show() for l in lam])
print('higher-rank coefficient interval:',phi.show())
print('rank-one maximizer bracket:',x.show())
print('rank-one coefficient interval:',rank_one.show())
print('PASS: strict gap exceeds 0.0026 (exact rational enclosures)')
