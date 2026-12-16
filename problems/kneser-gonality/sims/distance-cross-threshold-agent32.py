"""Two-slice extension of distance-lp-threshold-agent32.py.
Run python3 sims/distance-cross-threshold-agent32.py --scan 17 45.
All successful decisions are rational; SciPy supplies only candidate duals.
"""
from pathlib import Path
import importlib.util
spec=importlib.util.spec_from_file_location("kneser_base",Path(__file__).with_name("distance-lp-threshold-agent32.py"))
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
from fractions import Fraction as Q
from math import comb,isqrt
from functools import cached_property,lru_cache
Certificate=base.Certificate
ceilq=base.ceilq
dyadic_up=base.dyadic_up
refine_support=base.refine_support

def co(n,r):return comb(n,r) if 0<=r<=n else 0

def polys(v,a,b):
    w=[co(a,j)*co(v-a,b-j) for j in range(min(a,b)+1)]
    pp=[];norms=[]
    for i in range(min(a,b)+1):
        x=[Q(co(j,i)) for j in range(min(a,b)+1)]
        for p,norm in zip(pp,norms):
            c=sum(wj*p1*x1 for wj,p1,x1 in zip(w,p,x))/norm
            x=[x1-c*p1 for x1,p1 in zip(x,p)]
        norm=sum(wj*x1*x1 for wj,x1 in zip(w,x));pp.append(x);norms.append(norm)
    return w,pp

class CrossLP:
    def __init__(self,n,k):
        v=n-1;a=k;b=k-1
        self.n,self.k=n,k
        wa,pa=polys(v,a,a);wb,pb=polys(v,b,b);wc,pc=polys(v,a,b)
        wc2=[co(b,j)*co(v-b,a-j) for j in range(b+1)]
        self.wa,self.wb,self.wc=wa,wb,[min(x,y) for x,y in zip(wc,wc2)]
        self.A=[];self.float_rows=[]
        def join(x,y,z):return list(x)+list(y)+list(z)
        za=[Q(0)]*(a+1);zb=[Q(0)]*(b+1);zc=[Q(0)]*(b+1)
        oa=[Q(1)]*(a+1);ob=[Q(1)]*(b+1);oc=[Q(1)]*(b+1)
        self.A.extend([join([-x for x in oa],ob,zc),join(oa,[-x for x in ob],zc),join(oa,zb,zc)])
        self.float_rows.extend(self.A)
        self.E=join([-x for x in oa],zb,oc)
        for i in range(1,b+1):
            aa=pa[i][-1];bb=pb[i][-1]
            ratio=aa/bb
            s=Q(max(1,isqrt((ratio*10**60).__floor__())),10**30)
            ha=[-x/aa for x in pa[i]];hb=[-x/aa for x in pb[i]];hc=[-x/aa for x in pc[i]]
            self.A.extend([join(ha,zb,zc),join(za,[x*s*s for x in hb],zc)])
            # Numerically normalized proposals; the exact rows above/below certify them.
            import math
            hb0=[float(-x/bb) for x in pb[i]]
            hc0=[-float(x)/math.sqrt(float(aa)*float(bb)) for x in pc[i]]
            self.float_rows.extend([join(ha,zb,zc),join(za,hb0,zc)])
            for j in range(-32,33):
                if not j:continue
                th=Q(j,8)*s
                self.A.append(join(ha,[th*th*x for x in hb],[2*th*x for x in hc]))
                th0=j/8
                self.float_rows.append(join(ha,[th0*th0*x for x in hb0],[2*th0*x for x in hc0]))
        self.A.append(join([-x/pa[a][-1] for x in pa[a]],zb,zc))
        self.float_rows.append(self.A[-1])
        self.c=join(za,zb,zc);self.c[a+b+2]=Q(1)
    @lru_cache(maxsize=256)
    def bound(self,tmax,amax):
        if tmax<=1:return Q(0)
        import numpy as np
        from scipy.optimize import linprog
        a=self.k;b=a-1;u=tmax
        bounds=[(Q(0),Q(min(u,w))) for w in self.wa+self.wb+self.wc]
        bounds[a]=(Q(1),Q(1));bounds[a+1+b]=(Q(0),Q(1))
        bounds[0]=(Q(0),min(bounds[0][1],amax))
        rhs=[Q(-1),Q(2),Q(u)]+[Q(0)]*(len(self.A)-3)
        scales=[hi if hi>0 else Q(1) for lo,hi in bounds]
        mat=np.array([[float(x)*float(v) for x,v in zip(row,scales)] for row in self.float_rows])
        rowscale=np.maximum(np.max(np.abs(mat),axis=1),1)
        eq=np.array([float(x)*float(v) for x,v in zip(self.E,scales)])
        eqscale=max(np.max(np.abs(eq)),1)
        degree=co(self.n-self.k-1,self.k-1)
        res=linprog([-float(x*v/degree) for x,v in zip(self.c,scales)],A_ub=mat/rowscale[:,None],b_ub=np.array([float(x) for x in rhs])/rowscale,A_eq=[eq/eqscale],b_eq=[-1/eqscale],bounds=[(float(lo/v),float(hi/v)) for (lo,hi),v in zip(bounds,scales)],method='highs',options={'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9,'small_matrix_value':1e-12})
        if not res.success:return Q(1)
        eta=Q(float(-res.eqlin.marginals[0])).limit_denominator(10**30)*degree/Q(float(eqscale))
        lambdas=[(i,max(Q(0),Q(float(-x)).limit_denominator(10**30))*degree/Q(float(rowscale[i]))) for i,x in enumerate(res.ineqlin.marginals) if x<0]
        const=-eta+sum(lam*rhs[i] for i,lam in lambdas)
        for j,(lo,hi) in enumerate(bounds):
            r=self.c[j]-eta*self.E[j]-sum(lam*self.A[i][j] for i,lam in lambdas)
            const+=r*(hi if r>=0 else lo)
        assert const>=0
        return min(Q(1),const/degree)

class NewCertificate(Certificate):
    @cached_property
    def cross(self):return CrossLP(self.n,self.k)
    def critical(self,verbose=False):
        if self.B<self.M:return False,'below'
        ustar=ceilq(Q(self.M,self.d)/(self.g0*self.p0));e=self.sparse(ustar)
        L=min(ustar,ceilq(Q(self.M,self.d)/(1-e))) if e<1 else ustar
        internal=self.sparse(L-1);edge_upper=self.p*internal;delta=edge_upper/self.gap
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
        for i in range(10):
            loss=min(loss,self.cross.bound(t,self.d*internal),self.sparse(2*t)/self.r)
            if verbose:print('step',self.k,i,'t/N',float(Q(t,self.N)),'loss',float(loss),'L/b',float(Q(L,self.b)),flush=True)
            if 1+self.b*(1-loss)>L-1:return True,'cross',i,float(delta),float(loss),float(Q(L,self.b))
            if loss>=1:break
            D=dyadic_up(edge_upper/(self.r*(1-loss)))
            D=refine_support(delta,D,self.q)
            new=(ceilq(D*self.N)+1)//2
            packed=self.packing(L,loss)
            if packed is not None:new=min(new,packed)
            if new==0:return True,'cross packing-direct'
            if new>=t:break
            t=new
        return False,'cross',float(delta),float(loss),float(Q(L,self.b)),float(Q(t,self.N))

def main():
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--scan',nargs=2,type=int,default=[17,45])
    parser.add_argument('--verbose',action='store_true')
    args=parser.parse_args()
    for k in range(args.scan[0],args.scan[1]+1):
        n0=base.threshold(k)
        assert n0 is not None
        crit=NewCertificate(k,n0).critical(args.verbose)
        lo=base.lower(k,n0)
        hi=base.tail(k,n0+1)
        print(k,n0,crit,lo,hi,flush=True)
if __name__=='__main__':main()
