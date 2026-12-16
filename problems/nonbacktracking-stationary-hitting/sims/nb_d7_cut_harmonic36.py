"""Exact scalar and affine checks for d7-cut-harmonic-agent36.md."""
from fractions import Fraction as F
from math import comb

class Poly(dict):
    def __init__(self, value=0):
        super().__init__(value if isinstance(value, dict) else {(0, 0): F(value)})
    def __add__(self, other):
        other = Poly(other)
        out = dict(self)
        for ij,c in other.items(): out[ij] = out.get(ij,0)+c
        return Poly({ij:c for ij,c in out.items() if c})
    __radd__=__add__
    def __neg__(self): return Poly({ij:-c for ij,c in self.items()})
    def __sub__(self,other): return self+-Poly(other)
    def __rsub__(self,other): return Poly(other)+-self
    def __mul__(self,other):
        out={}
        for (i,j),a in self.items():
            for (k,l),b in Poly(other).items():
                ij=i+k,j+l;out[ij]=out.get(ij,0)+a*b
        return Poly({ij:c for ij,c in out.items() if c})
    __rmul__=__mul__
    def __pow__(self,n):
        out=Poly(1)
        for _ in range(n):out=out*self
        return out
    def __truediv__(self,d):return self*F(1,d)

rho=F(13127871,95851112); lam=F(13806045,95851112); cap=F(317829,333976)
R0=F(5,7)

def check(P,B,K,n0,qdual,qcap):
    beta=F(14,15*B);xmax=F(6,5*P+1);L=2*xmax/(1+xmax);M=(1+L)/3+beta*R0
    cuts=sorted({F(0),F(5,21),F(5,3*P),2*xmax})
    z=Poly({(0,1):F(1)});s=Poly({(1,0):F(1)})
    minima=[]
    for lo,hi in zip(cuts,cuts[1:]):
        t=lo+(hi-lo)*s;u=t*t*z/4
        mid=(lo+hi)/2
        r=1-F(6,5)*t if mid<=F(5,3*P) else Poly(1-F(2,P))
        rc=r if max(1-F(2,P),1-F(6,5)*mid)>=R0 else Poly(R0)
        C=F(1,2)-rc/(6*R0)
        f=K*(1-z/2)*(1-u)**2-C*(1-t*z/2)**2-(M-beta*r)*z*(2-t)*(1-u)/4+F(5,3)*beta*z*(1-u)**2/4
        D=max(i for i,j in f);E=max(j for i,j in f)
        m=min(sum(f.get((k,l),0)*F(comb(i,k),comb(D,k))*F(comb(j,l),comb(E,l))
            for k in range(i+1) for l in range(j+1)) for i in range(D+1) for j in range(E+1))
        assert m>0;minima.append(m)
    a=[F(14,15*r*(r+1))*(1-n0*(2+(r-1)*n0)/(1+(r-1)*n0)**2) for r in range(P,B)]
    h=sum(F(14,15*r*(r+1))*n0*n0/(1+(r-1)*n0)**2 for r in range(P,B))
    theta=sum(a)/(P+1)
    assert B<=2*P+2 and all(sum(a[:i])>=i*theta for i in range(1,len(a)))
    Q=beta+h;X=(P+1)**2*theta-(1+beta-K*F(121,120));C=1-M-(2*P+1)*theta
    kb=F(29,105*P)
    assert X>0
    Q+=X/7;kb+=X/(7*P)
    assert Q<rho and kb<lam and rho*qdual-lam>Q*qdual+kb+C
    if qcap is not None:
        assert Q<F(1,8) and kb<F(1,8) and cap+F(qcap-8,8)>Q*qcap+kb+C
    print(P,B,'Bernstein minima',minima,'affine',Q,kb,C,'thresholds',qdual,qcap)

if __name__=='__main__':
    check(5,8,F(87,100),F(43,50),118,None)
    check(6,9,F(43,50),F(1),27,46)
    check(7,10,F(43,50),F(1),18,22)
    print('PASS: all exact scalar and affine checks')
