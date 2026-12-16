"""Degree-six affine moment and component codegree LP certificates.
Run python3 sims/distance-moment-threshold-agent32.py --scan 12 14.
SciPy proposes multipliers; all accepted decisions are rational.
"""
from pathlib import Path
import importlib.util
spec=importlib.util.spec_from_file_location("clique",Path(__file__).with_name("distance-clique-threshold-agent32.py"))
clique=importlib.util.module_from_spec(spec);spec.loader.exec_module(clique)
base=clique.base
from fractions import Fraction as Q
from math import comb,factorial
from collections import defaultdict
from functools import lru_cache
ceilq=base.ceilq
sqrt_up=base.sqrt_up
refine_support=base.refine_support

def parts(n,m=1):
    if not n:yield ();return
    for j in range(m,n+1):
        for p in parts(n-j,j):yield (j,)+p
def add(a,b,fac=Q(1)):
    c=defaultdict(Q,a)
    for p,v in b.items():c[p]+=fac*v
    return {p:v for p,v in c.items() if v}
@lru_cache(None)
def distinct(p):
    if not p:return {():Q(1)}
    if len(p)==1:return {p:Q(1)} if p[0]!=1 else {}
    j=p[-1];ps=p[:-1]
    ans={tuple(sorted(q+(j,))):v for q,v in distinct(ps).items()} if j!=1 else {}
    for i in range(len(ps)):
        pp=tuple(sorted(ps[:i]+ps[i+1:]+(ps[i]+j,)))
        ans=add(ans,distinct(pp),-1)
    return ans
def fall(n,k):return factorial(n)//factorial(n-k) if k<=n else 0
def moment(n,k,r):
    ans={}
    for p in parts(r):
        mult=factorial(r)
        for j in p:mult//=factorial(j)
        for j in set(p):mult//=factorial(p.count(j))
        ans=add(ans,distinct(p),Q(mult*fall(k,len(p)),fall(n,len(p))))
    return ans
def shifted(n,k,r,m):
    ans={}
    for j in range(r+1):ans=add(ans,moment(n,k,j),comb(r,j)*m**(r-j))
    return ans
def hermite(a,b):
    import sympy as sy
    s=sy.Symbol('s');x=sy.Rational(a.numerator,a.denominator);y=sy.Rational(b.numerator,b.denominator)
    h=(s-x*x)/(y*y-x*x)
    P=sy.Poly(sy.expand((2*h**3-3*h**2+1)*x+(h**3-2*h**2+h)*(y*y-x*x)/(2*x)+(-2*h**3+3*h*h)*y+(h**3-h*h)*(y*y-x*x)/(2*y)),s)
    return [Q(P.nth(i)) for i in range(4)]
def expr(n,k,p,a,b):
    ans={};cs=hermite(a,b)
    for i,c in enumerate(cs):ans=add(ans,shifted(n,k,2*i,p-Q(1,2)),c)
    return add(ans,shifted(n,k,2,p-Q(1,2)),-2)
def bernstein_bounds(poly,lo,hi):
    ds=max(i for i,j in poly);dx=max(j for i,j in poly)
    transformed=defaultdict(Q)
    for (i,j),c in poly.items():
        for a in range(i+1):
            for b in range(j+1):
                transformed[a,b]+=c*comb(i,a)*lo[0]**(i-a)*(hi[0]-lo[0])**a*comb(j,b)*lo[1]**(j-b)*(hi[1]-lo[1])**b
    bs=[]
    for a in range(ds+1):
        for b in range(dx+1):
            bs.append(sum(transformed[i,j]*Q(comb(a,i),comb(ds,i))*Q(comb(b,j),comb(dx,j)) for i in range(a+1) for j in range(b+1)))
    return min(bs),max(bs)
def certify_poly(poly,lo,hi,maxdepth=16):
    stack=[(lo,hi,0)];checked=0;worst=None
    while stack:
        l,h,dep=stack.pop();mn,mx=bernstein_bounds(poly,l,h);checked+=1
        if mx<0:
            worst=mx if worst is None else max(worst,mx)
            continue
        if mn>=0 or dep>=maxdepth:return False,checked,float(mx)
        axis=dep%2;m=(l[axis]+h[axis])/2
        L=list(l);H=list(h);H[axis]=m;L[axis]=m
        stack.append((l,H,dep+1));stack.append((L,h,dep+1))
    return True,checked,float(worst)
def moment_cap(g,delta,A,B,a=Q(1,3),b=Q(21,20)):
    edge=delta*g.gap;C=g.p+g.p0*Q(g.n,g.n-1)*A;rp=Q(g.k,g.n-g.k-1)
    if C<=Q(g.k,g.n-1) or (1-g.p0)*(1-g.r)*(C*C-rp*C*(1-C))<=edge:return False,'neg'
    S0=(g.p*(1-g.p)-delta)/g.q;S1=g.p*(1-g.p)/g.q
    if S0<0:return False,'variance'
    e=expr(g.n,g.k,g.p,a,b)
    assert set(e)<= {(),(2,),(2,2),(2,2,2),(2,3),(2,4),(3,),(3,3),(4,),(5,),(6,)}
    e=defaultdict(Q,e);c33=max(Q(0),e[3,3])
    P={(0,0):e[()],(1,0):e[2,],(2,0):e[2,2],(3,0):e[2,2,2]-c33/g.n,(1,1):e[3,],(2,1):e[2,3],(1,2):e[4,],(2,2):e[2,4]+c33,(1,3):e[5,],(1,4):e[6,]}
    return certify_poly(P,(S0,-A),(S1,B))

class CodegreeLP:
    def __init__(self,g):
        self.g=g;self.ker=base.Kernel(g.n-1,g.k);self.k=g.k;self.weights=self.ker.weights
        self.obj=[Q(comb(g.n-g.k-1-(g.k-j),g.k-1),g.b) if g.k-j<=g.h else Q(0) for j in range(g.k+1)]
    @lru_cache(maxsize=1024)
    def bound(self,u):
        if u<=1:return Q(u)
        import numpy as np
        from scipy.optimize import linprog
        k=self.k;A=self.ker.harmonics;w=self.weights;c=self.obj
        cap=[Q(min(u,x)) for x in w];lo=[Q(0)]*k+[Q(1)];cap[-1]=Q(1)
        mat=np.array([[-float(x*y) for x,y in zip(row,cap)] for row in A]);sc=np.maximum(np.max(abs(mat),axis=1),1)
        eq=np.array(list(map(float,cap)));esc=max(eq)
        res=linprog([-float(x*y/u) for x,y in zip(c,cap)],A_ub=mat/sc[:,None],b_ub=np.zeros(k),A_eq=[eq/esc],b_eq=[u/esc],bounds=[(float(x/y),1.) for x,y in zip(lo,cap)],method='highs',options={'small_matrix_value':1e-12})
        if not res.success:return sum(cj*min(u,wj) for cj,wj in zip(c,w))
        eta=max(Q(0),Q(float(-res.eqlin.marginals[0]))*u/Q(float(esc)))
        lam=[max(Q(0),Q(float(-v))*u/Q(float(s))) for v,s in zip(res.ineqlin.marginals,sc)]
        coeff=[cj+sum(y*row[j] for y,row in zip(lam,A))-eta for j,cj in enumerate(c)]
        bd=eta*u+sum(z*(hi if z>=0 else l) for z,hi,l in zip(coeff,cap,lo))
        rem=u;row=Q(0)
        for cj,wj in zip(c[::-1],w[::-1]):
            take=min(rem,wj);row+=take*cj;rem-=take
            if not rem:break
        return min(row,bd)
class ComponentMoment:
    def __init__(self,g,L):
        self.g,self.L=g,L
        lp=CodegreeLP(g);self.intervals=[];lo=1
        while lo<=L-2:
            hi=min(L-2,21*lo//20)
            C=lp.bound(hi);z=Q(L-1-lo,g.b*lo)
            self.intervals.append((C,z));lo=hi+1
        self.gamma=[]
        for eta in [Q(i) for i in [1,2,4,8,12,16,24,32,48,64,80,96,112,128,144,160,192,224,256,320,384,512,768,1024,1536,2048]]:
            mx=Q(0)
            for C,z in self.intervals:
                if z>=C/(4*eta*eta):v=C/(4*eta)
                else:v=sqrt_up(C*z,80)-eta*z
                mx=max(mx,v)
            self.gamma.append((eta,mx))
    def bound(self,loss):
        best=None
        for eta,gamma in self.gamma:
            gap=1-loss-gamma
            if gap<=0:continue
            t=ceilq(Q(self.g.alpha*eta,self.g.b)/gap)
            if best is None or t<best:best=t
        return best
class FullCertificate(clique.StrongCertificate):
    def rounding(self,delta):
        D=super().rounding(delta)
        if D is not None:return D
        for A,B in [(Q(238,1000),Q(65,100)),(Q(282,1000),Q(52,100)),(Q(297,1000),Q(45,100))]:
            result=moment_cap(self,delta,A,B)
            if result[0]:
                t=self.p*(1-self.p0)-self.q*B
                D=2*t-Q(1,self.N)
                print('moment cap',self.k,result,float(B),float(t),flush=True)
                return refine_support(delta,D,self.q)
        return None
    @lru_cache(maxsize=8)
    def component(self,L):return ComponentMoment(self,L)
    def packing(self,L,loss):
        best=super().packing(L,loss)
        if self.k>14 or L>100000:return best
        new=self.component(L).bound(loss)
        if new is not None:
            print('component moment',self.k,float(loss),float(Q(new,self.N)),flush=True)
            return new if best is None else min(best,new)
        return best
def main():
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--scan',nargs=2,type=int,default=[12,14])
    parser.add_argument('--verbose',action='store_true')
    args=parser.parse_args()
    for k in range(args.scan[0],args.scan[1]+1):
        n0=base.threshold(k)
        assert n0 is not None
        print(k,n0,FullCertificate(k,n0).critical(args.verbose),base.lower(k,n0),base.tail(k,n0+1),flush=True)
if __name__=='__main__':main()
