#!/usr/bin/env python3
"""Exact formal-power-series coefficient majorants for growing common tails.
Standard library only.  The analytic argument is in the accompanying proof.
"""
from fractions import Fraction as Q
from math import comb, factorial

NV=8                         # a,j,l_1,...,l_6
ZERO=(0,)*NV
class P:
    def __init__(self,x=0):
        if isinstance(x,P):self.t=x.t.copy()
        elif isinstance(x,dict):self.t={k:Q(v) for k,v in x.items() if v}
        else:self.t={ZERO:Q(x)} if x else {}
    def __add__(self,b):
        r=self.t.copy()
        for k,v in P(b).t.items():r[k]=r.get(k,0)+v
        return P(r)
    __radd__=__add__
    def __neg__(self):return P({k:-v for k,v in self.t.items()})
    def __sub__(self,b):return self+-P(b)
    def __rsub__(self,b):return P(b)+-self
    def __mul__(self,b):
        r={}
        for k,v in self.t.items():
            for k2,v2 in P(b).t.items():
                j=tuple(a+b for a,b in zip(k,k2));r[j]=r.get(j,0)+v*v2
        return P(r)
    __rmul__=__mul__
    def __truediv__(self,b):return self*Q(1,b)
    def __pow__(self,n):
        p=P(1)
        for i in range(n):p=p*self
        return p
    def deriv(self,i):
        return P({k[:i]+(k[i]-1,)+k[i+1:]:v*k[i] for k,v in self.t.items() if k[i]})
    def at(self,i,z):
        r={}
        for k,v in self.t.items():
            h=k[:i]+(0,)+k[i+1:];r[h]=r.get(h,0)+v*z**k[i]
        return P(r)
    def degree(self):return max(map(sum,self.t),default=-1)
    def absolute(self,values):
        return sum(abs(v)*prod(x**i for x,i in zip(values,k)) for k,v in self.t.items())

def prod(xs):
    r=1
    for x in xs:r*=x
    return r

def var(i):return P({ZERO[:i]+(1,)+ZERO[i+1:]:1})
a,j,*ell=[var(i) for i in range(NV)]

def smul(p,q):
    return [sum((p[i]*q[k-i] for i in range(k+1) if i<len(p) and k-i<len(q)),P()) for k in range(4)]

def log_ratios():
    # beta moments of V, then Y-y0=2/3-2V
    mom=[[P(1),P(),P(),P()]]
    for i in range(6):
        inv=[(-(a+2+i))**k/3**(k+1) for k in range(4)]
        mom.append(smul(mom[-1],smul([P(1),j+1+i],inv)))
    cm=[[sum((comb(k,i)*Q(2,3)**(k-i)*(-2)**i*mom[i][r] for i in range(k+1)),P()) for r in range(4)] for k in range(7)]
    bell=[P(1)]
    for k in range(6):
        bell.append(ell[0]*bell[-1]+sum((bell[-1].deriv(i+2)*ell[i+1] for i in range(5)),P()))
    pp=[sum((bell[k]*cm[k][r]/factorial(k) for k in range(7)),P()) for r in range(4)]
    assert pp[0].t==P(1).t
    l=[P(),pp[1],pp[2]-pp[1]**2/2,pp[3]-pp[1]*pp[2]+pp[1]**3/3]
    return [p-p.at(1,0) for p in l]

def run():
    logs=log_ratios()
    # e>=1000, C<=e/14 => degree W<=e/13.  Use e>=100 to
    # majorize lower-degree terms and |ell_i| <= (i-1)! 3^i e/13.
    vals=[105,105]+[Q(100*factorial(i-1)*3**i,13) for i in range(1,7)]
    caps={1:[Q(7,10),Q(7,20),Q(9,25)],2:[Q(7,5),Q(7,10),Q(3,4)]}
    for jj in (1,2):
        bounds=[]
        for k in (1,2,3):
            p=logs[k].at(1,jj);assert p.degree()<=k
            v=p.absolute(vals)/100**k
            r=sum(Q(i**k,k)+Q((105-i+1)**k,2**k*k) for i in range(1,jj+1))/100**k
            b=v+r;assert b<caps[jj][k-1];bounds.append(b)
        print('j',jj,'exact log coefficient majorants',*[str(x) for x in bounds])
    assert logs[2].degree()<=3
    b=logs[2].absolute(vals)/100**3+Q(21,20)*(Q(21,20)**2/2+Q(106,100)**2/8)
    assert b<2
    print('large j second-log majorant',b)
    ss=[];tt=[]
    for q,r,s in caps.values():ss.append(r+q*q/2);tt.append(s+q*r+q**3/6)
    assert sum(ss)*Q(2,3)<2 and sum(tt)*Q(2,3)<2
    # 2e^2 + 3e^3 < e^4/256 for e>=1000.
    assert 2+3*1000<Q(1000**2,256)
    # Product and uniform majorant constants.
    assert 81**8<8*64**8
    assert 2**22*480**6+36864*480**4+32*480**2<10**24
    assert 64*10**24<10**26
    # Three nested linear-growth thresholds.  Compare powers exactly.
    assert 10**800>9**800*2**81
    assert 3**1000>2**1000*10**27*1000**14
    assert 9*1000**14>4*1002**14
    assert 80**128>51**128*2**81
    assert 17**4096>16**4096*10**27*4096**14
    assert 17**2*4096**14>16**2*4098**14
    assert 2*5**112>5*3**112*2**81
    assert 5**292>2**292*10**27*32768**14
    assert 2*32770**784<5*32768**784
    print('PASS: exact logarithmic series, degree bounds, coefficient and exponential majorants')
if __name__=='__main__':run()
