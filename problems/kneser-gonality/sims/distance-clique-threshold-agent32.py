"""Small-rank extension of the two-slice Kneser certificates.
Uses Agent17's triple-swap/moment rounding and a distance-one packing cap.
Run python3 sims/distance-clique-threshold-agent32.py --scan 15 16.
"""
from pathlib import Path
import importlib.util
spec=importlib.util.spec_from_file_location("cross",Path(__file__).with_name("distance-cross-threshold-agent32.py"))
cross=importlib.util.module_from_spec(spec);spec.loader.exec_module(cross)
base=cross.base
from fractions import Fraction as Q
from math import comb
NewCertificate=cross.NewCertificate
ceilq=base.ceilq
refine_support=base.refine_support

class StrongCertificate(NewCertificate):
    def rounding(self,delta):
        n,k,p,p0,q,q2=self.n,self.k,self.p,self.p0,self.q,self.q2
        v=2*delta/q
        if v>=Q(1,4):return None
        eps=next((Q(i,10000) for i in range(1,5001) if Q(i,10000)*(1-Q(i,10000))>=v),Q(1,2))
        if eps>=Q(1,2):return None
        if Q(4,5)*q2*(1-eps)**2<=delta:
            for m in range(2,n-1):
                todo=self.alpha+1;total=0
                for j in range(min(m,k),max(0,k-n+m)-1,-1):
                    take=min(todo,comb(m,j)*comb(n-m,k-j));total+=take*j;todo-=take
                    if not todo:break
                contrast=(Q(total,self.N)-p*m*p0)/(q*Q(m*(n-m),n))
                if contrast>=1-eps:return None
        gamma1=Q(n,k*(n-k))
        edg=delta*self.gap
        maxratio=max(Q(i*(n-i+1),k*(n-k))/(self.r+(-1)**i*Q(comb(n-k-i,k-i),self.d)) for i in range(2,k+1))
        if p*(1-p)<=delta+q*n*eps**2/4 and (1-eps)*gamma1*(p*(1-p)-delta)<=eps*maxratio*edg:return None
        if p>=(1-p0)*(1-eps):
            C0=p+p0*(1-eps);rp=Q(k,n-k-1)
            if C0<=Q(k,n-1) or (1-p0)*(1-self.r)*(C0*C0-rp*C0*(1-C0))<=edg:return None
        D=min(2*p0*(1-p0)*eps+Q(1-2*p0,self.N),9*n*delta+Q(1,self.N*self.N))
        if 9*n*delta+Q(1,self.N*self.N)<=Q(1,2*n):D=min(D,2*delta)
        return refine_support(delta,D,q)
    def packing(self,L,loss):
        best=super().packing(L,loss)
        if loss>=1:return best
        k,n,h,b=self.k,self.n,self.h,self.b;ell=Q(L-1,b)
        caps=[Q(comb(n-k-1-j,k-1),b) if j<=h else Q(0) for j in range(1,min(h+1,10)+1)]
        V=[comb(k,j)*comb(n-1-k,j) for j in range(1,len(caps)+1)]
        for i in range(1,100):
            tau=Q(i,100)
            if tau>=1-loss:break
            good=1-loss/(1-tau);w=Q(ceilq(tau*b),b)
            if w>ell:return 0
            for j,c in enumerate(caps):
                if 2*w-c>ell and j<=1:
                    cap=1 if j==0 else max(n-k,k+1)
                    t=ceilq(Q(self.alpha*cap,b)/(w*good))
                    if best is None or t<best:best=t
                den=w*w-ell*c
                if den<=0:continue
                m=(ell*(w-c+sum(V[i]*max(Q(0),min(w,caps[i])-c) for i in range(j)))/den).__floor__()
                if m<1:return 0
                t=ceilq(Q(self.alpha*m,b)/(w*good))
                if best is None or t<best:best=t
        return best
def main():
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--scan',nargs=2,type=int,default=[15,16])
    parser.add_argument('--verbose',action='store_true')
    args=parser.parse_args()
    for k in range(args.scan[0],args.scan[1]+1):
        n0=base.threshold(k)
        assert n0 is not None
        print(k,n0,StrongCertificate(k,n0).critical(args.verbose),base.lower(k,n0),base.tail(k,n0+1),flush=True)
if __name__=='__main__':main()
