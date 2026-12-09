"""Independent exact quadratic Taylor-jet certificates for two kite witnesses.
No symbolic differentiation or finite-difference approximation is used.
All coefficients are rational. Truncation is at total degree 2.
"""
from fractions import Fraction as Q
from itertools import product

ZERO=(0,0,0)

class Jet:
    def __init__(self,x=0):
        self.a=x if isinstance(x,dict) else {ZERO:Q(x)}
    @staticmethod
    def var(i,x=0):
        e=tuple(int(j==i) for j in range(3)); return Jet({ZERO:Q(x),e:Q(1)})
    def __add__(self,other):
        other=other if isinstance(other,Jet) else Jet(other)
        d=self.a.copy()
        for k,v in other.a.items():d[k]=d.get(k,Q(0))+v
        return Jet(d)
    __radd__=__add__
    def __neg__(self):return Jet({k:-v for k,v in self.a.items()})
    def __sub__(self,o):return self+-o if isinstance(o,Jet) else self+(-Q(o))
    def __rsub__(self,o):return (-self)+o
    def __mul__(self,other):
        other=other if isinstance(other,Jet) else Jet(other)
        d={}
        for a,b in product(self.a,other.a):
            c=tuple(x+y for x,y in zip(a,b))
            if sum(c)<=2:d[c]=d.get(c,Q(0))+self.a[a]*other.a[b]
        return Jet(d)
    __rmul__=__mul__
    def inv(self):
        c=self.a[ZERO];u=(self-c)*(1/c)
        return (1-u+u*u)*(1/c)
    def __truediv__(self,o):return self*(o.inv() if isinstance(o,Jet) else Q(1)/o)
    def sqrt(self,c):
        c=Q(c);assert self.a[ZERO]==c*c
        u=(self-c*c)/(c*c)
        return c*(1+u/2-u*u/8)
    def grad(self):return [self.a.get(tuple(int(j==i) for j in range(3)),Q(0)) for i in range(3)]
    def hess(self):return [[(2 if i==j else 1)*self.a.get(tuple(int(k==i)+int(k==j) for k in range(3)),Q(0)) for j in range(3)] for i in range(3)]

def check(kind,K,L,par,mu,basis,det_expected):
    p,q,r,s=par
    points=[(p,K*(1-p)),(-q,K*(1-q)),(r,-L*(1-r)),(-s,-L*(1-s))]
    k,l,t=Jet.var(0,K),Jet.var(1,L),Jet.var(2)
    co,si=1-t*t/2,t
    supports=[]
    gaps=[]
    for i in range(4):
        vals=[]
        for x,y in points:
            X,Y=x*co+y*si,-x*si+y*co
            vals.append((Y+k*X,Y-k*X,-Y+l*X,-Y-l*X)[i])
        supports.append(vals[i]);gaps += [vals[i].a[ZERO]-v.a[ZERO] for j,v in enumerate(vals) if i!=j]
    up,um,vp,vm=supports
    H=(up+um+vp+vm)/2;D=l*(up-um)-k*(vp-vm);S=k+l
    f=H*H/S if kind=='area' else 2*H*((1+k*k).sqrt(Q(5,4))+(1+l*l).sqrt(Q(13,12)))/S
    J=f-mu*D;assert J.grad()==[0,0,0];assert D.a[ZERO]==0
    g=D.grad();h=J.hess();assert sum(v*v for v in g)>Q(1,4)
    assert all(sum(x*y for x,y in zip(v,g))==0 for v in basis)
    R=[[sum(a[i]*h[i][j]*b[j] for i,j in product(range(3),repeat=2)) for b in basis] for a in basis]
    assert R[0][0]>0;det=R[0][0]*R[1][1]-R[0][1]*R[1][0]
    assert det==det_expected>0
    trace=R[0][0]+R[1][1]
    assert sum(a*b for a,b in zip(*basis))==0
    norm2=max(sum(x*x for x in v) for v in basis)
    assert det/trace/norm2>Q(1,10000)
    assert min(gaps)>Q(1,5)
    print(kind,'D gradient',g,'tangent Hessian',R,'gap',min(gaps),'lambda bound',det/trace/norm2)

check('area',Q(1,2),Q(1),(Q(1,2),Q(1,2),Q(31,56),Q(11,24)),Q(-1,4),[(1,0,0),(0,-16,1)],Q(15,4))
check('perimeter',Q(3,4),Q(5,12),(Q(7,10),Q(7,10),Q(21,26),Q(21,26)),Q(0),[(1,0,0),(0,1,0)],Q(1326528,274625))
# Arithmetic in the explicit quantitative proof.
r=Q(1,10**16);lam=Q(1,10**4);margin=Q(1,4)
assert 2*10**10*r<lam/4
assert 10**6*r<margin/2
# eps=10^-48: Hausdorff radius <=24 sqrt(eps), parameter radius <=100 delta.
delta=Q(24,10**24)
assert 100*delta<r and 70*delta<Q(1,3)
print('PASS: exact jets, positive Euclidean tangent curvature, explicit local/global cutoff')
