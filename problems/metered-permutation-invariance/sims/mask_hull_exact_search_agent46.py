#!/usr/bin/env python3
"""Exact bounded-weight feasibility and Collatz outer bounds for mask supports.
NumPy int64 is used only for checked integer row sums; ratios/updates are Python integers.
"""
from fractions import Fraction as F
import argparse,json
import numpy as np
def load_hull(path):
    with open(path) as f:
        hdr=f.readline().split()
        assert hdr[0]=='mask-hull-v1'
        n,t,L,K,O,sgn,seed,D=map(int,hdr[1:])
        assert n>t and sgn in (-1,1) and D>0
        H={}
        for line in f:
            a=line.split()
            assert a[0]=='m' and len(a)>=4 and len(a)%2==0
            m=int(a[1]);q=list(map(int,a[2:]))
            assert m not in H and min(q)>=0
            H[m]=list(zip(q[::2],q[1::2]))
        assert set(H)=={m for m in range(1<<t) if m.bit_count()<=L and t-m.bit_count()<=n-L}
        for m,ps in H.items():
            for a,b in ps:
                assert a==0 or (m>>1|1<<(t-1)) in H
                assert b==0 or m>>1 in H
        return n,t,L,K,O,sgn,seed,D,H

class Operator:
    def __init__(self,t,sgn,D,H,U=10**9):
        self.t,self.sgn,self.D,self.U=t,sgn,D,U
        self.masks=sorted(H); self.idx={m:i for i,m in enumerate(self.masks)}
        N=len(self.masks); self.N=N
        a=[];b=[];j=[];k=[];starts=[]
        for m in self.masks:
            starts.append(len(a));v=m>>1|1<<(t-1);w=m>>1
            for x,y in H[m]:
                assert x>=0 and y>=0 and (x==0 or v in self.idx) and (y==0 or w in self.idx)
                a.append(x);b.append(y);j.append(self.idx.get(v,N));k.append(self.idx.get(w,N))
        assert max(x+y for x,y in zip(a,b))*U<2**63
        self.a,self.b,self.j,self.k,self.starts=map(lambda z:np.asarray(z,dtype=np.int64),(a,b,j,k,starts))
    def apply(self,u):
        assert len(u)==self.N and min(u)>0 and max(u)<=self.U
        v=np.asarray([*u,0],dtype=np.int64)
        z=self.a*v[self.j]+self.b*v[self.k]
        return (np.minimum if self.sgn>0 else np.maximum).reduceat(z,self.starts)
    def bounds(self,u):
        v=self.apply(u);D=self.D
        ratios=[F(int(x),D*int(y)) for x,y in zip(v,u)]
        return min(ratios),max(ratios)
    def corrected_dual(self,u):
        """Outer bound even for unrounded literal endpoints."""
        v=np.asarray([*u,0],dtype=np.int64)
        assert len(u)==self.N and min(u)>0 and max(u)<=self.U
        if self.sgn>0:
            a,b=self.a+1,self.b+1
            op=np.minimum;dual=max
        else:
            a,b=np.maximum(0,self.a-1),np.maximum(0,self.b-1)
            op=np.maximum;dual=min
        assert int(np.max(a+b))*self.U<2**63
        z=op.reduceat(a*v[self.j]+b*v[self.k],self.starts)
        return dual(F(int(x),self.D*int(y)) for x,y in zip(z,u))
    def power(self,iters=1000):
        U=self.U;u=[U]*self.N
        bestlo,besthi=F(0),F(10**9); ulo=u;uhi=u
        for i in range(iters+1):
            v=self.apply(u);D=self.D
            if i%10==0 or i==iters:
                ratios=[F(int(x),D*int(y)) for x,y in zip(v,u)]
                lo,hi=min(ratios),max(ratios)
                if lo>bestlo:bestlo,ulo=lo,list(u)
                if hi<besthi:besthi,uhi=hi,list(u)
                if besthi-bestlo<F(1,10**7):break
            M=int(max(v));assert M>0
            q=[max(1,(U*int(x)+M*y)//(2*M)) for x,y in zip(v,u)]
            z=max(q);u=[max(1,U*x//z) for x in q]
        return bestlo,besthi,ulo,uhi
    def feasible(self,rate,L,limit=4000):
        """Returns FEASIBLE, INFEASIBLE (on integer box), or UNKNOWN; never calls timeout infeasible."""
        U=self.U;p,q=rate.numerator,rate.denominator;den=p*self.D
        assert p>0 and q>0 and 1<=L<=U
        u=[U if self.sgn>0 else L]*self.N
        for i in range(limit):
            v=self.apply(u)
            if self.sgn>0:
                new=[min(y,int(x)*q//den) for x,y in zip(v,u)]
                if min(new)<L:return 'INFEASIBLE',None,i+1
            else:
                new=[max(y,(int(x)*q+den-1)//den) for x,y in zip(v,u)]
                if max(new)>U:return 'INFEASIBLE',None,i+1
            if new==u:
                a,b=self.bounds(u);assert (a>=rate if self.sgn>0 else b<=rate)
                return 'FEASIBLE',u,i+1
            u=new
        return 'UNKNOWN',None,limit

def main():
    p=argparse.ArgumentParser();p.add_argument('hull');p.add_argument('--weights');p.add_argument('--iterations',type=int,default=2000);p.add_argument('--rate');p.add_argument('--min-factor',default='1/2');p.add_argument('--limit',type=int,default=4000);a=p.parse_args()
    n,t,L,K,O,sgn,h,D,H=load_hull(a.hull);op=Operator(t,sgn,D,H)
    lo,hi,ulo,uhi=op.power(a.iterations)
    print('HULL',n,t,L,K,O,sgn,h,'masks',op.N,'points',len(op.a))
    print('OPTIMAL RATE OUTER INTERVAL',lo,hi,'decimal',float(lo),float(hi),'width',float(hi-lo))
    u=ulo if sgn>0 else uhi; r=lo if sgn>0 else hi;f=F(min(u),max(u));print('CERTIFIED PRIMAL',r,'factor',f,'decimal',float(r),float(f))
    assert op.bounds(ulo)[0]==lo and op.bounds(uhi)[1]==hi
    dual=op.corrected_dual(uhi if sgn>0 else ulo);print('UNROUNDED OPTIMUM OUTER',dual,'decimal',float(dual))
    if a.rate:
        m=F(a.min_factor);q=(m.numerator*op.U+m.denominator-1)//m.denominator
        res,u2,i=op.feasible(F(a.rate),q,a.limit);print('BOX',a.rate,a.min_factor,res,'iterations',i)
        if u2 is not None:u=u2;r=op.bounds(u)[0 if sgn>0 else 1];f=F(min(u),max(u))
    if a.weights:
        with open(a.weights,'w') as f0:json.dump({'n':n,'t':t,'L':L,'K':K,'O':O,'sign':sgn,'seed':h,'D':D,'rate':str(r),'factor':str(f),'weights':dict(zip(op.masks,u)),'dual_rate':str(hi if sgn>0 else lo),'unrounded_outer':str(dual),'dual_weights':dict(zip(op.masks,uhi if sgn>0 else ulo))},f0,separators=(',',':'))
if __name__=='__main__':main()
