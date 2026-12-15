#!/usr/bin/env python3
"""Conservative exact integer prefix transport for inward midpoint shifts."""
from collections import defaultdict
from fractions import Fraction
import argparse,time
from projected_lucky121 import Projector,states,literal

class Transport:
    def __init__(self,m,r,margin=Fraction(1),scale=10000,method='literal'):
        self.m=m;self.r=r;self.R=margin;self.scale=scale
        self.P=Projector(m)
        self.full=literal(m,self.P.B) if method=='literal' else None
        self.cache={}
        p=Fraction(3,10)
        R1=Fraction(5*m*m+9*m+2,(m+1)*(m+4))
        R0=Fraction(2*m*(m+1),5*m*m+9*m+2)
        self.G=min(p*R1,(1-p)*R1,R0/p)
        assert self.G>=self.R>=1

    def marg(self,e,h):
        if e<=0 or e>self.m:return {}
        if h not in self.cache:
            if self.full is not None:
                d=defaultdict(int)
                for a,z in self.full.items():d[a[:h]]+=z
            else:
                larger=[j for j in self.cache if j>=h]
                if larger:
                    d=defaultdict(int)
                    for a,z in self.cache[min(larger)].items():d[a[:h]]+=z
                else:
                    d={a:self.P.prefix(self.m,a) for a in states(self.m,h)}
            assert sum(d.values())==self.P.T(self.m,self.m)
            self.cache[h]=d
        shift=self.P.beta*e;mask=self.P.mask
        return {a:v*self.scale for a,z in self.cache[h].items() if (v:=(z>>shift)&mask)}

    def h(self,s,e):
        b=2*((s+e-self.r)//2)
        assert b>=0
        return b,min(self.m,b+2)

    def candidates(self,x):
        m=self.m;h=len(x)
        yield x
        def go(i,a,D,hit):
            if i==h:
                if hit:yield a
                return
            lo=max(x[i],a[-1]+1 if a else 0)
            hi=min(x[i]+D,m+i+1)
            for z in range(lo,hi+1):
                yield from go(i+1,a+(z,),D,hit or z-x[i]==D)
        for D in range(1,m):
            yield from go(0,(),D,False)

    def route(self,src,cap,b):
        edges=0;maxd=0
        for x,mass in sorted(src.items(),key=lambda z:(sum(z[0]),z[0]),reverse=True):
            if not mass:continue
            for y in self.candidates(x):
                a=cap.get(y,0)
                if not a:continue
                num=self.R.numerator;den=self.R.denominator;D=0
                for i in range(b):
                    if i<len(x): D=max(D,y[i]-x[i])
                    num*=self.m+i+D;den*=self.m+i
                z=min(mass,a*den//num)
                if not z:continue
                debit=(z*num+den-1)//den
                assert debit<=a
                cap[y]-=debit;mass-=z;edges+=1;maxd=max(maxd,max(v-u for u,v in zip(x,y)))
                if not mass:break
            if mass:return False,edges,maxd,(x,mass)
        return True,edges,maxd,None

    def width(self,s,verbose=False):
        m=self.m;r=self.r
        if s>m-r:return True
        hi=r+s;lo=max(1,r-s)
        cap=None;E=0
        for e in range(hi,lo-1,-1):
            b,h=self.h(s,e)
            if cap is None:
                src=self.marg(e,h)
            else:
                _,H=self.h(s,e+1)
                fine=self.marg(e,H)
                residual=defaultdict(int)
                C=self.R/self.G;num=C.numerator;den=C.denominator
                for x,z in fine.items():
                    a=cap.get(x,0)
                    used=min(z,a*den//num)
                    debit=(used*num+den-1)//den
                    assert debit<=a
                    if z>used:residual[x[:h]]+=z-used
                src=residual
            if not src or sum(src.values())==0:
                if verbose:print('  finished at',e,'without residual',flush=True)
                return True
            cap=self.marg(e-1,h)
            if sum(src.values())*self.R.numerator>sum(cap.values())*self.R.denominator:
                if verbose:print('  scalar fail',e,h,sum(src.values()),sum(cap.values()),flush=True)
                return False
            ok,edges,d,fail=self.route(src,cap,b);E+=edges
            if verbose:print('  level',e,'h',h,'edges',edges,'D',d,'OK' if ok else ('fail',fail),flush=True)
            if not ok:return False
        if verbose:print('  total edges',E,flush=True)
        return True

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('m',type=int);p.add_argument('r',type=int);p.add_argument('--lo',type=int,default=0);p.add_argument('--hi',type=int);p.add_argument('--margin',default='1');p.add_argument('--scale',type=int,default=10000);p.add_argument('--projected',action='store_true');p.add_argument('--verbose',action='store_true');a=p.parse_args()
    t=time.monotonic();T=Transport(a.m,a.r,Fraction(a.margin),a.scale,'projected' if a.projected else 'literal')
    print('seed',a.m,'shift',a.r,'G',T.G,flush=True)
    for s in range(a.lo,a.hi+1 if a.hi is not None else a.m-a.r+1):
        ok=T.width(s,a.verbose);print('width',s,'PASS' if ok else 'NOT CERTIFIED','elapsed',round(time.monotonic()-t,2),flush=True)
