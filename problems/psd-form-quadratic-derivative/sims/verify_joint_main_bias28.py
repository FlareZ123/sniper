#!/usr/bin/env python3
"""Exact rational interval certificate for the simultaneous main-bias margin.

No numerical optimization: isolate the algebraic balanced endpoint and solve
positive-definite 4x4 rationalized quadratic systems by interval elimination.
All printed decimal intervals are merely display; assertions are rational.
"""
from fractions import Fraction as F

class I:
    def __init__(self, lo, hi=None):
        if isinstance(lo, I):
            assert hi is None
            self.lo,self.hi=lo.lo,lo.hi
        else:
            self.lo,self.hi=F(lo),F(lo if hi is None else hi)
        assert self.lo<=self.hi
        if self.lo<self.hi:
            scale=1<<180
            self.lo=F(self.lo*scale//1,scale)
            self.hi=F(-(-self.hi*scale//1),scale)
    def __add__(self, b):
        b=I(b); return I(self.lo+b.lo,self.hi+b.hi)
    __radd__=__add__
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,b): return self+-I(b)
    def __rsub__(self,b): return I(b)+-self
    def __mul__(self,b):
        b=I(b); t=[self.lo*b.lo,self.lo*b.hi,self.hi*b.lo,self.hi*b.hi]
        return I(min(t),max(t))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=I(b); assert b.lo*b.hi>0
        return self*I(1/b.hi,1/b.lo)
    def __rtruediv__(self,b): return I(b)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        if n==0: return I(1)
        if n==2:
            lo=0 if self.lo<=0<=self.hi else min(self.lo**2,self.hi**2)
            return I(lo,max(self.lo**2,self.hi**2))
        return self*(self**(n-1))
    def __repr__(self):
        return f'[{float(self.lo):.14g}, {float(self.hi):.14g}]'

def poly(x,cs):
    y=0
    for a in cs: y=y*x+a
    return y

P=[2625,20680,-450176,537600,-315392,163840]
D=[(5-j)*a for j,a in enumerate(P[:-1])]
lo,hi=F(9063,10000),F(9064,10000)
assert poly(lo,P)>0>poly(hi,P)  # verified orientation below
assert poly(I(lo,hi),D).hi<0
for _ in range(160):
    mid=(lo+hi)/2
    if poly(mid,P)>0: lo=mid
    else: hi=mid
assert poly(lo,P)>0>poly(hi,P)

def dot(x,y): return sum(a*b for a,b in zip(x,y))
def matvec(M,x): return [dot(row,x) for row in M]
def solve_ldl(M,b):
    """Interval LDL^T with strictly positive diagonal pivots."""
    n=len(M); L=[[I(int(i==j)) for j in range(n)] for i in range(n)]; d=[]
    for i in range(n):
        d.append(M[i][i]-sum(L[i][k]**2*d[k] for k in range(i)))
        assert d[-1].lo>0
        for j in range(i+1,n):
            L[j][i]=(M[j][i]-sum(L[j][k]*L[i][k]*d[k] for k in range(i)))/d[i]
    y=[]
    for i in range(n): y.append(b[i]-sum(L[i][k]*y[k] for k in range(i)))
    z=[y[i]/d[i] for i in range(n)]
    x=[I(0)]*n
    for i in reversed(range(n)): x[i]=z[i]-sum(L[k][i]*x[k] for k in range(i+1,n))
    return x,d

def calc(x,r,lam,name):
    p=1+r; rho=15*x-8; B=(x+(7*x-8)*r)/rho
    C=4/(B-3*r); g=p-B  # C here is e*C_original
    a0=8+x*p; W=8+x*r*r+lam
    U=(W+6*a0-x*p*p)/7
    H=[[C,x/2-C*g],[x/2-C*g,C*g*g]] # e*H_original
    det=H[0][0]*H[1][1]-H[0][1]**2
    assert rho.lo>0 and B.lo>0 and g.lo>0 and C.lo>0 and det.lo>0
    assert U.lo>4 and (8-x).lo>0
    Hinv=[[H[1][1]/det,-H[0][1]/det],[-H[0][1]/det,H[0][0]/det]]
    # h = H_b, w=(c+F, a-pF-H_b), s= B*F+H_b
    h=[-5/x,7/x,12/x,-3*r]
    w=[[I(0),I(0),I(1),I(1)], [I(1)-h[0],-h[1],-h[2],-p-h[3]]]
    s=[h[0],h[1],h[2],h[3]+B]
    va=[I(1),I(0),I(0),I(0)]; ab=[I(1),I(1),I(0),I(0)]; vc=[I(0),I(0),I(1),I(0)]
    M=[[ (8-x)*va[i]*va[j]/4+F(7,4)*(ab[i]*ab[j]+2*ab[i]*vc[j]+2*vc[i]*ab[j]+U*vc[i]*vc[j])
         +x*x*p/4*sum(w[k][i]*Hinv[k][l]*w[l][j] for k in range(2) for l in range(2)) for j in range(4)] for i in range(4)]
    gamma=rho*B*x/(4*g)
    ell=[I(0),I(0),I(-4),x]
    ul,piv=solve_ldl(M,ell); us,_=solve_ldl(M,s)
    Q0=-dot(ell,ul)/4
    J=gamma*dot(s,ul)**2/4
    K=gamma*dot(s,us)
    assert J.lo>0 and K.lo>0
    base=2*C+8+x+2*C*g
    def q(t): return Q0+J*t/(1+K*t)
    def margin(t): return base+4*q(t)
    assert margin(0).lo>F(89,100) and margin(0).hi<F(99,100)
    print(name,'x',x,'Q0',Q0,'J',J,'K',K,'min LDL pivot',min(float(d.lo) for d in piv))
    for t in (0,F(1,8),1): print(' fraction',t,'Q',q(t),'margin',margin(t))
    # Direct solve at both endpoints and equal allocation verifies the update formula.
    for t in (0,F(1,8),1):
        z,_=solve_ldl([[M[i][j]+t*gamma*s[i]*s[j] for j in range(4)] for i in range(4)],ell)
        qdir=-dot(ell,z)/4
        assert max(qdir.lo,q(t).lo)<=min(qdir.hi,q(t).hi)
    if name=='balanced':
        assert F(89329,100000)<margin(0).lo<=margin(0).hi<F(89330,100000)
        assert F(91094,100000)<margin(F(1,8)).lo<=margin(F(1,8)).hi<F(91095,100000)
        assert F(97892,100000)<margin(1).lo<=margin(1).hi<F(97893,100000)
    else:
        assert margin(0).lo==margin(0).hi and margin(F(1,8)).lo==margin(F(1,8)).hi
        print('exact central zero-reserve margin',margin(0).lo)
        print('exact central equal-eight margin',margin(F(1,8)).lo)
        print('exact central full-reserve margin',margin(1).lo)
        print('exact central Q0,J,K',Q0.lo,J.lo,K.lo)
        assert F(98070,100000)<margin(0).lo<F(98072,100000)
        assert F(100393,100000)<margin(F(1,8)).lo<F(100395,100000)
        assert F(108703,100000)<margin(1).lo<F(108704,100000)

x=I(lo,hi)
r=x*x*(16-7*x)/(1024-896*x+2480*x*x-266*x**3)
calc(x,r,I(0),'balanced')
calc(I(F(16,15)),I(0),I(F(32,225)),'central')
print('PASS: strict positive zero-reserve margin, equal-eight optimum and full-reserve margins at both bases')
