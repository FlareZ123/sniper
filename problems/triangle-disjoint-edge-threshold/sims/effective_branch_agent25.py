"""Exact rational interval certificate for effective Lee-Noel finite-k branch."""
from fractions import Fraction as Q
D=10**36
K=10**10
R0,R1=Q("1.9651935073770075713985"),Q("1.9651935073770075713987")
ql,qh=Q(".4335911"),Q(".4335964")
al,ah=Q(".433727141997"),Q(".433807141997")
def down(x): return Q(x.numerator*D//x.denominator,D)
def up(x): return -down(-x)
class I:
    def __init__(self,l,h=None):
        self.l=down(Q(l)); self.h=up(Q(l if h is None else h))
        assert self.l<=self.h
    def __add__(self,o):
        o=ival(o);return I(self.l+o.l,self.h+o.h)
    __radd__=__add__
    def __neg__(self):return I(-self.h,-self.l)
    def __sub__(self,o):return self+-ival(o)
    def __rsub__(self,o):return ival(o)+-self
    def __mul__(self,o):
        o=ival(o); v=[self.l*o.l,self.l*o.h,self.h*o.l,self.h*o.h];return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=ival(o);assert not o.l<=0<=o.h
        return self*I(1/o.h,1/o.l)
    def __rtruediv__(self,o):return ival(o)/self
    def __pow__(self,n):
        if n<0:return 1/(self**(-n))
        if n==0:return I(1)
        if n==1:return self
        if n%2==0:
            s=self**(n//2)
            return I(0 if s.l<=0<=s.h else min(s.l*s.l,s.h*s.h),max(s.l*s.l,s.h*s.h))
        return self*(self**(n-1))
    def absmax(self):return max(abs(self.l),abs(self.h))
    def __repr__(self):return '[%.12g, %.12g]'%(float(self.l),float(self.h))
def ival(x):return x if isinstance(x,I) else I(x)
def log_pt(x,n=60):
    assert x>0
    z=(x-1)/(x+1); z2=z*z
    term=z; s=Q(0)
    for j in range(n):
        s+=2*term/(2*j+1);term*=z2
    tail=2*abs(term)/((2*n+1)*(1-z2))
    return (s-tail,s+tail)
def logI(x):
    x=ival(x)
    return I(log_pt(x.l)[0],log_pt(x.h)[1])
def evaluate(q,a,r,eta):
    b=1-a; z=a-q; u=a/b
    A=3*a*(1-q-2*a*b)
    Aq=-3*a; Aa=3*(1-q-4*a+6*a*a)
    Aqq=I(0); Aqa=I(-3); Aaa=3*(-4+12*a)
    V=u*z*z
    Vq=-2*u*z; Va=z*z/b**2+2*u*z
    Vqq=2*u; Vqa=-2*z/b**2-2*u; Vaa=2*z*z/b**3+4*z/b**2+2*u
    B=1-3*q+3*q*q+3*V-A
    Bq=-3+6*q+3*Vq-Aq; Ba=3*Va-Aa
    Bqq=6+3*Vqq; Bqa=3*Vqa-Aqa; Baa=3*Vaa-Aaa
    fq=Aq/A-r/(1-q); fa=Aa/A; fr=logI(2*(1-q))
    gq=Bq/B+r/q; ga=Ba/B; gr=logI(2*q)
    fqq=Aqq/A-(Aq/A)**2-r/(1-q)**2
    fqa=Aqa/A-Aq*Aa/A**2
    faa=Aaa/A-(Aa/A)**2
    fqr=-1/(1-q)
    gqq=Bqq/B-(Bq/B)**2-r/q**2
    gqa=Bqa/B-Bq*Ba/B**2
    gaa=Baa/B-(Ba/B)**2
    gqr=1/q
    alpha=-fa; beta=ga
    assert A.l>0 and B.l>0 and alpha.l>0 and beta.l>0
    t=beta/(alpha+beta)
    tq=(gqa*alpha+beta*fqa)/(alpha+beta)**2
    ta=(gaa*alpha+beta*faa)/(alpha+beta)**2
    J=[
        [fq-eta*tq/t,fa-eta*ta/t,fr],
        [gq+eta*tq/(1-t),ga+eta*ta/(1-t),gr],
        [tq*(fq-gq)+t*fqq+(1-t)*gqq,ta*(fq-gq)+t*fqa+(1-t)*gqa,t*fqr+(1-t)*gqr]
    ]
    H=[logI(8*A)+r*fr-eta*logI(2*t),logI(8*B)+r*gr-eta*logI(2*(1-t)),t*fq+(1-t)*gq]
    return J,H,t,tq,ta,fr,gr
M=[[Q(x) for x in row] for row in [
    ["-.112757433578","-.097229142793",".000261984659"],
    ["-.161650936046","-.161366503533","-.003605613209"],
    ["-8.725052873461","-14.652941686946","0"]
]]
def mm(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def mv(A,v):return [sum(x*y for x,y in zip(row,v)) for row in A]
def error(J):
    MJ=mm(M,J)
    return MJ,[[int(i==j)-MJ[i][j] for j in range(3)] for i in range(3)]
def norm(E):return max(sum(x.absmax() for x in row) for row in E)
def verify_radius(p,E,b):
    for i in range(3):
        assert p[i].absmax()+sum(E[i][j].absmax()*b[j] for j in range(3))<b[i]
eta=I(0,Q(1,K))
J,H,t,tq,ta,fr,gr=evaluate(I(ql,qh),I(al,ah),I(R0-Q(1,K),R1),eta)
MJ,E=error(J)
assert norm(E)<Q(1,2)
print("global preconditioned Jacobian norm",float(norm(E)))
p=mv(M,[logI(2*t),logI(2*(1-t)),I(0)])
bounds=list(map(Q,[".016",".02","1.2"]))
verify_radius(p,E,bounds)
# Root at eta=0 is within 2e-23 in infinity norm of the rational center.
center=list(map(Q,[".43359378612547854254459270537135",
                  ".433767141997047259281682332888655492",
                  "1.9651935073770075713986"]))
J0,H0,*_=evaluate(*map(I,center),I(0))
p0=mv(M,H0)
assert max(v.absmax() for v in p0)<Q("1e-23")
# Therefore the entire branch stays inside this narrow tube.
radii=list(map(Q,["1.7e-12","2.1e-12","1.3e-10"]))
assert all(Q("2e-23")+bounds[j]/K<radii[j] for j in range(3))
tube=[I(c-b,c+b) for c,b in zip(center,radii)]
Jt,Ht,tt,tqt,tat,frt,grt=evaluate(*tube,eta)
MJt,Et=error(Jt)
assert norm(Et)<1
pt=mv(M,[logI(2*tt),logI(2*(1-tt)),I(0)])
vcenter=list(map(Q,[".01100273439618",".01080701109935","-.75982689650883"]))
vtres=[pt[i]-sum(MJt[i][j]*vcenter[j] for j in range(3)) for i in range(3)]
err=list(map(Q,["1e-9","1e-9","3e-8"]))
verify_radius(vtres,Et,err)
vt=[I(x-y,x+y) for x,y in zip(vcenter,err)]
dt=tqt*vt[0]+tat*vt[1]
h=tt*frt+(1-tt)*grt
entropy=logI(2)+tt*logI(tt)+(1-tt)*logI(1-tt)
hprime=dt*(frt-grt)+(tt*(-1/(1-tube[0]))+(1-tt)/tube[0])*vt[0]
r2=(logI(tt/(1-tt))*dt*h-entropy*hprime)/h**2
assert Q("-.557791")<r2.l<=r2.h<Q("-.557790")
# Initial shift d0; narrow enclosure independent of the earlier offset checker.
z0=[I(c-Q("2e-23"),c+Q("2e-23")) for c in center]
_,_,t0,_,_,fr0,gr0=evaluate(*z0,I(0))
d0=(logI(2)+t0*logI(t0)+(1-t0)*logI(1-t0))/(t0*fr0+(1-t0)*gr0)
assert Q("-.759826896508831110")<d0.l<=d0.h<Q("-.759826896508831108")
print("d0",d0,"uniform r second derivative",r2)
print("PASS: effective analytic uniqueness, derivative tube and strict second-order shift")
