"""Independent exact reconstruction of returned cubic Toeplitz witnesses.

Uses Q(sqrt(D)) arithmetic, with signs decided by rational squared comparisons.
Checks all principal minors of the literal matrix T-4*x*x^T. No numerical SDP.
This finite replay supplements, rather than replaces, the analytic proof.
"""
from fractions import Fraction as F
from itertools import product, combinations
import json
import cubic_covariance_exact96 as author

class Quad:
    D = 2
    def __init__(self, a=0, b=0):
        if isinstance(a, Quad): self.a, self.b = a.a, a.b
        else: self.a, self.b = F(a), F(b)
    def __add__(self, other):
        o=Quad(other); return Quad(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self): return Quad(-self.a,-self.b)
    def __sub__(self,other): return self+-Quad(other)
    def __rsub__(self,other): return Quad(other)+-self
    def __mul__(self,other):
        o=Quad(other); return Quad(self.a*o.a+self.b*o.b*self.D,self.a*o.b+self.b*o.a)
    __rmul__=__mul__
    def __truediv__(self,other):
        o=Quad(other); n=o.a*o.a-o.b*o.b*self.D
        assert n
        return self*Quad(o.a/n,-o.b/n)
    def __rtruediv__(self,other): return Quad(other)/self
    def __pow__(self,n):
        assert n>=0
        r=Quad(1)
        for _ in range(n): r=r*self
        return r
    def sign(self):
        sa=(self.a>0)-(self.a<0); sb=(self.b>0)-(self.b<0)
        if not sa: return sb
        if not sb or sa==sb: return sa
        v=self.a*self.a-self.b*self.b*self.D
        return sa*((v>0)-(v<0))
    def __eq__(self,other): return (self-Quad(other)).sign()==0

def determinant(matrix):
    a=[row[:] for row in matrix]; n=len(a); ans=Quad(1)
    for k in range(n):
        j=next((j for j in range(k,n) if a[j][k].sign()),None)
        if j is None: return Quad(0)
        if j!=k: a[j],a[k]=a[k],a[j]; ans=-ans
        v=a[k][k]; ans=ans*v
        for j in range(k+1,n):
            f=a[j][k]/v
            for l in range(k+1,n): a[j][l]=a[j][l]-f*a[k][l]
    return ans

def clip(x,lo,hi):
    assert (hi-lo).sign()>=0
    return lo if (x-lo).sign()<0 else hi if (x-hi).sign()>0 else x

def verify(x,cert):
    Quad.D=2
    if cert['kind']=='quadratic':
        A,B,C=cert['polynomial']; Quad.D=B*B-4*A*C
        lam=Quad(F(-B,2*A),F(cert['branch'],2*A))
    elif cert['kind']=='rational': lam=Quad(F(cert['numerator'],cert['denominator']))
    else: lam=Quad(cert['lambda'])
    a,b,c,d=map(Quad,x); u,v,w,z=a+d,a-d,b+c,b-c
    if lam==1:
        assert v==z==0
        P,Q,C,L,U=1-u*u,1-w*w,u*w,2*w*w-1,Quad(1)
        t1=clip(C,L,U); R=[[2*P,2*(t1-C)],[2*(t1-C),2*Q]]
        weight=(t1-L)/(2*Q) if Q.sign() else Quad(1)
        Tp=[[weight*R[i][j]+2*[u,w][i]*[u,w][j] for j in range(2)] for i in range(2)]
    elif lam==0:
        assert u==w==0
        P,Q,C,L,U=1-v*v,1-z*z,v*z,Quad(-1),1-2*z*z
        t1=clip(C,L,U); R=[[2*P,2*(t1-C)],[2*(t1-C),2*Q]]
        weight=(t1-L)/(2*Q) if Q.sign() else Quad(1)
        Tp=[[weight*R[i][j] for j in range(2)] for i in range(2)]
    else:
        assert lam.sign()>0 and (1-lam).sign()>0
        h=lam*(1-lam)
        P=h-u*u*(1-lam)-v*v*lam
        Q=h-w*w*(1-lam)-z*z*lam
        C=u*w*(1-lam)+v*z*lam
        L=2*w*w*(1-lam)-h; U=h-2*z*z*lam
        t1=clip(C,L,U)/h
        R=[[2*P/h,2*(t1-C/h)],[2*(t1-C/h),2*Q/h]]
        weight=(h*t1-L)/(2*Q) if Q.sign() else Quad(1)
        Tp=[[weight*R[i][j]+2*[u,w][i]*[u,w][j]/lam for j in range(2)] for i in range(2)]
    assert P.sign()>=0 and Q.sign()>=0 and weight.sign()>=0 and (1-weight).sign()>=0
    assert Tp[1][1]==1+t1
    t3=Tp[0][0]-1; t2=Tp[0][1]-t1
    ts=[Quad(1),t1,t2,t3]; xx=list(map(Quad,x))
    residual=[[ts[abs(i-j)]-4*xx[i]*xx[j] for j in range(4)] for i in range(4)]
    count=0
    for n in range(1,5):
        for inds in combinations(range(4),n):
            assert determinant([[residual[i][j] for j in inds] for i in inds]).sign()>=0
            count+=1
    return count

def main():
    vals=[F(i,4) for i in range(-2,3)]
    inputs=list(product(vals,repeat=4))
    inputs.extend([(F(1,10),F(-3,10),F(2,5),F(1,20)),
                   (F(1,10),F(9,20),F(9,20),F(1,10)),
                   (F(3,4),0,0,0),(0,0,0,F(-3,4))])
    counts={'endpoint':0,'rational':0,'quadratic':0,'infeasible':0}
    minors=0
    for x in inputs:
        ok,cert=author.decide(x); counts[cert['kind']]+=1
        if ok: minors+=verify(x,cert)
    report={'status':'PASS','input_quadruples':len(inputs),'classifications':counts,
            'exact_psd_principal_minors':minors,
            'arithmetic':'Fraction and independent Q(sqrt(D)) signs; no floating point',
            'scope':'Every returned feasible witness reconstructed and tested; universal correctness is analytic.'}
    print(json.dumps(report,indent=2))

if __name__=='__main__': main()
