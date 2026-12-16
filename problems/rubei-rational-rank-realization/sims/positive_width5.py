#!/usr/bin/env python3
from fractions import Fraction as Q
from dataclasses import dataclass
from functools import reduce
import json

@dataclass(frozen=True)
class I:
    lo: Q
    hi: Q
    def __init__(self,a,b=None):
        object.__setattr__(self,'lo',Q(a))
        object.__setattr__(self,'hi',Q(a if b is None else b))
        assert self.lo<=self.hi
    def __add__(self,o):
        o=o if isinstance(o,I) else I(o)
        return I(self.lo+o.lo,self.hi+o.hi)
    __radd__=__add__
    def __neg__(self):return I(-self.hi,-self.lo)
    def __sub__(self,o):return self+-asI(o)
    def __rsub__(self,o):return asI(o)+-self
    def __mul__(self,o):
        o=asI(o);v=[a*b for a in [self.lo,self.hi] for b in [o.lo,o.hi]]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=asI(o);assert o.lo*o.hi>0
        return self*I(1/o.hi,1/o.lo)
    def pair(self):return [str(self.lo),str(self.hi)]
def asI(x):return x if isinstance(x,I) else I(x)

@dataclass(frozen=True)
class E:
    op:str
    a:object=None
    b:object=None
    def __add__(self,o):return E('+',self,asE(o))
    __radd__=__add__
    def __neg__(self):return E('*',asE(-1),self)
    def __sub__(self,o):return self+-asE(o)
    def __rsub__(self,o):return asE(o)+-self
    def __mul__(self,o):return E('*',self,asE(o))
    __rmul__=__mul__
    def derive(self,n):
        if self.op=='c':return asE(0)
        if self.op=='v':return asE(int(self.a==n))
        if self.op=='+':return self.a.derive(n)+self.b.derive(n)
        if self.op=='*':return self.a.derive(n)*self.b+self.a*self.b.derive(n)
        assert False
    def eval(self,env):
        if self.op=='c':return I(self.a)
        if self.op=='v':return env[self.a]
        if self.op=='+':return self.a.eval(env)+self.b.eval(env)
        if self.op=='*':return self.a.eval(env)*self.b.eval(env)
        assert False
def asE(x):return x if isinstance(x,E) else E('c',Q(x))
def prod(xs):return reduce(lambda x,y:x*y,xs,asE(1))

T=I(Q(141,100),Q(71,50))
EPS=Q(1,1000)
A=[Q(1),Q(2),Q(3)]
B=[Q(-1),Q(-1,2),Q(-1,3)]
C=[Q(0),Q(-3,2),Q(-8,3)]
LAM=[Q(7,6),Q(-8,3),Q(3,2)]
SIGNS=[-1,1,-1, 1,-1,1, -1,1,-1, 1,1,1,-1, -1,1,-1,1]
BASE=A+B+C+[Q(1)]*8
NAMES=['a1','a2','a3','b1','b2','b3','c1','c2','c3',
       'v1','v2','v3','v4','u1','u2','u3','u4']
PARAM=[asE(a)+s*E('v',i) for i,(a,s) in enumerate(zip(BASE,SIGNS))]
t=E('v',17)
a,b,c=PARAM[:3],PARAM[3:6],PARAM[6:9]
v,u=PARAM[9:13],PARAM[13:17]
P=[t*a[j]-v[0]*u[j+1] for j in range(3)]
QX=[t*b[j]-v[j+1]*u[0] for j in range(3)]
D=[t*c[j]-v[j+1]*u[j+1] for j in range(3)]
W=[LAM[j]*(C[j]*t-1) for j in range(3)]
H=-sum((W[j]*P[j]*QX[j]*prod([D[k] for k in range(3) if k!=j]) for j in range(3)),asE(0))
DOMAIN=[I(0,EPS)]*17+[T]

def rank(m):
    m=[r[:] for r in m];rk=0
    for j in range(len(m[0])):
        z=next((i for i in range(rk,len(m)) if m[i][j]),None)
        if z is None:continue
        m[z],m[rk]=m[rk],m[z]
        q=m[rk][j];m[rk]=[x/q for x in m[rk]]
        for i in range(rk+1,len(m)):
            q=m[i][j];m[i]=[x-q*y for x,y in zip(m[i],m[rk])]
        rk+=1
    return rk

def main():
    assert sum(LAM)==0 and sum(x*y for x,y in zip(LAM,C))==0
    assert all(x*y==-1 and z==-x-y for x,y,z in zip(A,B,C))
    assert T.lo**2<Q(2)<T.hi**2
    bounds=[H.derive(n).eval(DOMAIN) for n in range(17)]
    for name,bound in zip(NAMES,bounds):
        assert bound.lo>4,(name,bound.pair())
    # Literal interval matrix.
    def widen(base,sign):return I(base,base+EPS) if sign==1 else I(base-EPS,base)
    iv=[widen(x,y) for x,y in zip(BASE,SIGNS)]
    box=[[I(-10,10) for j in range(5)] for i in range(5)]
    box[0][0]=T
    for j in range(4):box[0][j+1]=iv[13+j];box[j+1][0]=iv[9+j]
    for j in range(3):
        box[1][j+2]=iv[j];box[j+2][1]=iv[3+j];box[j+2][j+2]=iv[6+j]
    assert all(z.lo<z.hi for row in box for z in row)
    # Exact rational rank3 family.
    q=T.lo
    m=[[Q(1) for _ in range(5)] for _ in range(5)]
    m[0][0]=q;m[1][1]=2/q
    for j in range(3):
        m[1][j+2]=A[j];m[j+2][1]=B[j]
        for k in range(3):
            m[j+2][k+2]=(A[k]*B[j]+1)*q-A[k]-B[j]
    assert all(box[i][j].lo<=m[i][j]<=box[i][j].hi for i in range(5) for j in range(5))
    assert rank(m)==3
    # The real witness differs only by m11=sqrt2 instead of2/q;
    # all seven broad entries are enclosed over the full rational interval T.
    unknown=[T]+[(A[k]*B[j]+1)*T-A[k]-B[j] for j in range(3) for k in range(3) if j!=k]
    assert len(unknown)==7
    assert all(Q(-10)<z.lo and z.hi<Q(10) for z in unknown)
    report={
      't_interval':T.pair(),'epsilon':str(EPS),'names':NAMES,
      'bases':[str(x) for x in BASE],'directions':SIGNS,
      'derivative_intervals':{n:z.pair() for n,z in zip(NAMES,bounds)},
      'minimum_derivative_lower_bound':str(min(z.lo for z in bounds)),
      'literal_box':[[z.pair() for z in row] for row in box],
      'rational_witness':[[str(x) for x in row] for row in m],
      'broad_real_witness_bounds':[z.pair() for z in unknown],
      'checks':{'all_derivative_signs':17,'positive_widths':25,
                'rational_membership':True,'rational_rank':3,'broad_real_bounds':7,
                'base_zero_identity_coefficients':True}}
    print(json.dumps(report,indent=2))
if __name__=='__main__':main()
