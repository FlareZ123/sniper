"""Exact rational Kneser threshold certificate; SciPy only proposes LP duals.
Run: python distance-lp-threshold-agent32.py --scan 17 45
Dependencies and proof: ../im-results/distance-lp-threshold-agent32.md
"""
from fractions import Fraction as Q
from math import comb
from functools import cached_property, lru_cache

def ceilq(x): return -(-x.numerator//x.denominator)

class Kernel:
    def __init__(self,n,k):
        self.n,self.k=n,k
        self.N=comb(n,k)
        self.weights=[comb(k,j)*comb(n-k,k-j) for j in range(k+1)]
        self.rows=[]; self.harmonics=[]; pos=[Q(0)]*(k+1); d=comb(n-k,k)
        polys=[]; norms=[]; cum=[Q(0)]*(k+1)
        for l in range(k+1):
            v=[Q(comb(j,l)) for j in range(k+1)]
            for p,norm in zip(polys,norms):
                c=sum(w*x*y for w,x,y in zip(self.weights,v,p))/norm
                v=[x-c*y for x,y in zip(v,p)]
            norm=sum(w*x*x for w,x in zip(self.weights,v));polys.append(v);norms.append(norm)
            kernel=[v[-1]*y/norm for y in v]
            if l:self.harmonics.append([y/v[-1] for y in v])
            cum=[x+y for x,y in zip(cum,kernel)]
            if l%2==0:
                lam=Q(comb(n-k-l,k-l),d)
                pos=[x+lam*y for x,y in zip(pos,kernel)]
                self.rows.append(sorted(zip(cum,self.weights),reverse=True))
        self.positive=sorted(zip(pos,self.weights),reverse=True)
    @lru_cache(maxsize=256)
    def row_mass(self,l,u):
        remaining=u;ans=Q(0)
        for c,w in self.rows[l//2]:
            take=min(w,remaining);ans+=take*c;remaining-=take
            if not remaining:break
        return min(Q(1),ans)
    @lru_cache(maxsize=256)
    def sparse(self,u):
        n,k,N=self.n,self.k,self.N;d=comb(n-k,k)
        u=min(u,N)
        v=comb(n-k-2,k-2);total=Q(u,N)*(d-v)
        for l in range(2,k+1,2):
            nv=comb(n-k-l-2,k-l-2) if l+2<=k else 0
            total+=(v-nv)*self.row_mass(l,u);v=nv
        # The positive spectral kernel need not have nonnegative rows.
        # Sum positive entries only, so this bounds every size <= u.
        remaining=u;direct=Q(0)
        for c,w in self.positive:
            if c<=0:break
            take=min(w,remaining);direct+=take*c;remaining-=take
            if not remaining:break
        return min(Q(1),total/d,direct,self.lp_bound(u))
    @lru_cache(maxsize=256)
    def lp_bound(self,u):
        if u<=1:return Q(0)
        import numpy as np
        from scipy.optimize import linprog
        k=self.k;d=comb(self.n-k,k)
        A=np.array([[float(v) for v in row] for row in self.harmonics])
        res=linprog([-1]+[0]*k,A_ub=-A,b_ub=np.zeros(k),A_eq=[np.ones(k+1)],b_eq=[1],bounds=[(0,min(1,w/u)) for w in self.weights[:-1]]+[(1/u,1/u)],method='highs')
        if not res.success:return Q(1)
        eta=max(Q(0),Q(float(-res.eqlin.marginals[0])).limit_denominator(10**12))
        multipliers=[max(Q(0),Q(float(-x)).limit_denominator(10**12)) for x in res.ineqlin.marginals]
        coefficients=[Q(j==0)+sum(lam*row[j] for lam,row in zip(multipliers,self.harmonics))-eta for j in range(k+1)]
        bound=eta*u+coefficients[k]+sum(max(Q(0),c)*min(u,w) for c,w in zip(coefficients[:-1],self.weights[:-1]))
        assert bound>=0
        return min(Q(1),bound/d)

def dyadic_up(x,bits=160):return Q(ceilq(x*(1<<bits)),1<<bits)
def sqrt_up(x,bits=100):
    from math import isqrt
    den=1<<bits
    a=isqrt(ceilq(x*den*den))
    if a*a*x.denominator<x.numerator*den*den:a+=1
    return Q(a,den)
def log2_up(x):
    if x<=1:return 0
    m=max(0,x.numerator.bit_length()-x.denominator.bit_length())
    return m+((1<<m)*x.denominator<x.numerator)
def refine_support(delta,D,q):
    D=min(Q(1),dyadic_up(D))
    for _ in range(8):
        if not 0<D<=Q(1,2):break
        coeff=D*(1+Q(7*log2_up(2/D),10)/q)
        if coeff>=1:break
        new=dyadic_up(delta/(1-coeff))
        if new>=D:break
        D=new
    return D

class Certificate:
    def __init__(self,k,n):
        self.k,self.n,self.h=k,n,n-2*k
        self.N,self.d=comb(n,k),comb(n-k,k)
        self.alpha,self.b=comb(n-1,k-1),comb(n-k-1,k-1)
        self.M=self.N-self.alpha;self.B=(self.b-1)*(self.d-2)+2
        self.p0=Q(k,n);self.p=Q(self.alpha+1,self.N);self.r=Q(self.b,self.d)
        self.g0=1-Q(k*(k-1),(n-k)*(n-k-1))
        self.gap=self.r-Q(comb(n-k-3,k-3),self.d)
        self.q=Q(k*(n-k),n*(n-1));self.q2=Q(k*(k-1)*(n-k)*(n-k-1),n*(n-1)*(n-2)*(n-3))
        self.R=Q(self.b*self.d,self.M)
    @cached_property
    def kernel(self):return Kernel(self.n,self.k)
    def sparse(self,u):return self.kernel.sparse(u)
    def old_sparse(self,u):
        n,k,N,d=self.n,self.k,self.N,self.d
        u=min(u,N);v=comb(n-k-2,k-2);total=u*(d-v)
        for l in range(2,k+1,2):
            x=min(N,u*comb(n,l));nv=comb(n-k-l-2,k-l-2) if l+2<=k else 0
            total+=(v-nv)*x;v=nv
        return min(Q(1),Q(total,N*d))
    def rounding(self,delta):
        n,p,p0,q,q2=self.n,self.p,self.p0,self.q,self.q2
        v=2*delta/q
        if v>=Q(1,4):return None
        eps=next((Q(i,10000) for i in range(1,5001) if Q(i,10000)*(1-Q(i,10000))>=v),Q(1,2))
        if eps>=Q(1,3) or Q(4,5)*q2*(1-eps)**2<=delta:return None
        gamma1=Q(n,self.k*(n-self.k));gammamax=Q(n-self.k+1,n-self.k)
        if p*(1-p)<=(Q(n,2)+1)*delta and (1-eps)*gamma1*(p*(1-p)-delta)<=eps*gammamax*delta:return None
        if p>=(1-p0)*(1-eps):return None
        D=min(2*p0*(1-p0)*eps+Q(1-2*p0,self.N),9*n*delta+Q(1,self.N*self.N))
        if 9*n*delta+Q(1,self.N*self.N)<=Q(1,2*n):D=min(D,2*delta)
        return refine_support(delta,D,q)
    def critical(self):
        if self.B<self.M:return False,'below'
        ustar=ceilq(Q(self.M,self.d)/(self.g0*self.p0))
        e=self.sparse(ustar)
        L=min(ustar,ceilq(Q(self.M,self.d)/(1-e))) if e<1 else ustar
        edge_upper=self.p*self.sparse(L-1);delta=edge_upper/self.gap
        D=self.rounding(delta)
        if D is None:return False,'rounding',float(delta)
        for _ in range(8):
            loss=self.sparse(ceilq(D*self.N))/self.r
            if loss>=1:break
            new=dyadic_up(edge_upper/(self.r*(1-loss)))
            if new>=D:break
            D=refine_support(delta,new,self.q)
        U=ceilq(D*self.N);loss=self.sparse(U)/self.r
        if 1+self.b*(1-loss)>L-1:return True,'direct',float(delta),float(loss),float(Q(L,self.b))
        t=(U+1)//2
        for _ in range(6):
            new=self.packing(L,loss)
            if new is None or new>=t:break
            if new==0:return True,'packing-direct'
            t=new;loss=self.sparse(2*t)/self.r
            if 1+self.b*(1-loss)>L-1:return True,'packing',float(delta),float(loss),float(Q(L,self.b))
        return False,'packing',float(delta),float(loss),float(Q(L,self.b))
    def packing(self,L,loss):
        if loss>=1:return None
        k,n,h,b=self.k,self.n,self.h,self.b;ell=Q(L-1,b);best=None
        balls=[];codes=[];ball=1
        for j in range(1,min(h+1,10)+1):
            if j>1:ball+=comb(k,j-1)*comb(n-1-k,j-1)
            balls.append(ball);codes.append(Q(comb(n-k-1-j,k-1),b) if j<=h else Q(0))
        for i in range(1,100):
            tau=Q(i,100)
            if tau>=1-loss:break
            good=1-loss/(1-tau);v=Q(ceilq(tau*b),b)
            if v>ell:return 0
            for ball,c in zip(balls,codes):
                den=v*v-ell*c
                if den<=0:continue
                m=(ell*(v-c)/den).__floor__()
                if m<1:return 0
                t=ceilq(Q(self.alpha*m*ball,b)/(v*good))
                if best is None or t<best:best=t
        return best

def threshold(k):
    for n in range(2*k+1,5*k+1):
        if Certificate(k,n).B>=Certificate(k,n).M:return n

def lower(k,n0):
    for n in range(n0-1,2*k,-1):
        g=Certificate(k,n)
        if g.R<Q(1,2):return True
        if (g.b+1)*(g.d-2)+2<g.M:continue
        if 2*g.h<k and g.B<g.M and g.b>=3:continue
        return False
    return True

def interval_tail(k,nlo,nhi):
    g=Certificate(k,nlo)
    if nlo>=5*k:return True
    if not(nlo<=nhi<=5*k and g.p<=Q(1,2)):return False
    ustar=ceilq(Q(g.M,g.d)/(g.g0*g.p0)+1);ecut=g.old_sparse(ustar)
    if ecut>=1:return False
    s=1/(1-ecut);u0=ceilq(s*Q(g.M,g.d))
    rmax=g.r;rmin=Q(k,nhi-k);gap=min(rmax-rmax**3,rmin-rmin**3)
    delta=g.p*g.old_sparse(u0)/gap
    q=Q(k*(nhi-k),nhi*(nhi-1));q2=Q(k*(k-1)*(nhi-k)*(nhi-k-1),nhi*(nhi-1)*(nhi-2)*(nhi-3))
    eps=2*sqrt_up(delta/q)
    if eps>=Q(1,4) or (1-4*eps)**2<=4*delta/q2:return False
    pmin=Q(k,nhi)
    if pmin*(1-pmin)<=(nhi+1)*delta:return False
    if 1-2*g.p0-Q(1,g.N)<=eps:return False
    D=min(2*g.p0*(1-g.p0)*eps+Q(1,g.N),9*nhi*delta+Q(1,g.N*g.N))
    if 9*nhi*delta+Q(1,g.N*g.N)<=Q(1,2*nhi):D=min(D,2*delta)
    D=refine_support(delta,D,q)
    loss=rmax+(1/rmin-rmin)*D
    return 1-loss>=s/g.R

def tail(k,n0):
    pending=[(n0,5*k)];count=0;single=0
    while pending:
        lo,hi=pending.pop()
        if interval_tail(k,lo,hi):count+=1;continue
        if lo==hi:
            if Certificate(k,lo).critical()[0]:count+=1;single+=1;continue
            return False,lo,count,single
        mid=(lo+hi)//2;pending.extend(((mid+1,hi),(lo,mid)))
    return True,count,single

def main():
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--scan',nargs=2,type=int,default=[17,45])
    args=parser.parse_args()
    for k in range(args.scan[0],args.scan[1]+1):
        n0=threshold(k)
        assert n0 is not None
        crit=Certificate(k,n0).critical()
        lo=lower(k,n0)
        hi=tail(k,n0+1)
        print(k,n0,crit,lo,hi,flush=True)
if __name__=='__main__':main()
