"""Exact scaled-integer Bellman enclosures on finite incidence outer chain."""
import numpy as np
from fractions import Fraction
from math import comb
from rank3_incidence_general_agent22 import graph, canonical, terminal_dist
import argparse

class Bellman:
    def __init__(self,trans,m,scale=3*10**12):
        self.trans=trans;self.m=m;self.scale=scale;self.size=len(trans)
        J=[];K=[];w=[];groups=[];states=[];live=[];den=[]
        for i,(sig,T) in enumerate(trans):
            if sig is not None:continue
            live.append(i);states.append(len(w));den.append(2*sum(weight for weight,ps in T))
            for weight,ps in T:
                w.append(weight);groups.append(len(J))
                for j,k in ps:J.append(j);K.append(k)
        self.J=np.array(J,dtype=np.intp);self.K=np.array(K,dtype=np.intp)
        self.w=np.array(w,dtype=np.int64);self.groups=np.array(groups,dtype=np.intp)
        self.states=np.array(states,dtype=np.intp);self.live=np.array(live,dtype=np.intp)
        self.den=np.array(den,dtype=np.int64)
        self.zero=np.zeros(self.size,dtype=np.int64)
    def step(self,x,upper=False,reward=None):
        # Every intermediate nonnegative sum is at most max(x)*m*(m-1).
        # Check the arithmetic bound before any int64 multiplication or sum.
        mx=int(x.max());rw=0 if reward is None else int(reward.max());M=self.m*(self.m-1)
        assert min(int(x.min()),rw)>=0 and M*mx+M<2**63 and mx+rw+2<2**63
        v=x[self.J]+x[self.K]
        v=(np.maximum.reduceat(v,self.groups) if upper else np.minimum.reduceat(v,self.groups))*self.w
        s=np.add.reduceat(v,self.states)
        y=x.copy();y[self.live]=(s+(self.den-1 if upper else 0))//self.den
        if reward is not None:y[self.live]+=reward
        return y
    def terminal_payoff(self,payoff,upper):
        x=self.zero.copy();x[self.live]=self.scale if upper else 0
        for i,(sig,T) in enumerate(self.trans):
            if sig is None:continue
            v=Fraction(payoff(sig))*self.scale;n,d=v.numerator,v.denominator
            x[i]=(n+d-1)//d if upper else n//d
        return x
    def payoff(self,payoff,n):
        lo=self.terminal_payoff(payoff,False);hi=self.terminal_payoff(payoff,True)
        for _ in range(n):lo=self.step(lo);hi=self.step(hi,True)
        return lo,hi
    def survival(self,n):
        x=self.zero.copy();x[self.live]=self.scale
        for _ in range(n):x=self.step(x,True)
        return x
    def reward(self,clock):
        if clock=='active':lo=hi=np.full(len(self.live),self.scale,dtype=np.int64)
        else:
            numer=self.m*(self.m-1)*self.scale
            assert numer<2**63
            lo=numer//self.den;hi=(numer+self.den-1)//self.den
        return lo,hi
    def expected(self,n,clock,survival_block,full=False):
        Rlo,Rhi=self.reward(clock);rho=int(self.survival(survival_block).max())
        assert rho<self.scale, (rho,self.scale)
        # Each block contains at most B active events. Uniform maximal expected
        # block cost is bounded by B*max mean geometric wait (or B for active).
        # Sum the geometric block tail using the uniform worst-case survival.
        cap=(survival_block*int(Rhi.max())*self.scale+self.scale-rho-1)//(self.scale-rho)
        lo=self.zero.copy();hi=self.zero.copy()
        if full:
            for i,(sig,T) in enumerate(self.trans):
                if sig is None:continue
                v=planar_time(sig,clock,self.m)*self.scale
                lo[i]=v.numerator//v.denominator;hi[i]=-(-v.numerator//v.denominator)
            cap+=int(hi.max())
        hi[self.live]=cap
        for _ in range(n):lo=self.step(lo,reward=Rlo);hi=self.step(hi,True,reward=Rhi)
        return lo,hi,cap,rho

def planar_time(sig,clock,m):
    if sig[0]=='terminal':return Fraction(0)
    a,labs=sig; counts=[x+y for x,y in labs];h=sum(counts)
    if clock=='active':return Fraction(h*h-sum(k*k for k in counts),2)
    # Additive voter potential f: f(0)=f(h)=0, D^2 f(k)=-(h-1)/(h-k).
    # Build f(k) for f(1)=0, then add a linear function to fix f(h)=0.
    f=[Fraction(0),Fraction(0)]
    for k in range(1,h):f.append(2*f[k]-f[k-1]-Fraction(h-1,h-k))
    d=-f[h]/h;f=[v+k*d for k,v in enumerate(f)]
    assert f[0]==f[h]==0 and all(f[k-1]-2*f[k]+f[k+1]==-Fraction(h-1,h-k) for k in range(1,h))
    assert h*f[1]==(h-1)**2
    return sum(f[k] for k in counts)*Fraction(m*(m-1),h*(h-1))

def run(m,n,trans,first):
    B=Bellman(trans,m);S=B.scale
    def fmt(L,U):return (int(L[0]),int(U[0]),int(L[first]),int(U[first]))
    print('scale',S,'rounds',n,'states',B.size,'live',len(B.live),flush=True)
    for p in sorted(set(p for sig,_ in trans if sig for p in terminal_dist(sig))):
        lo,hi=B.payoff(lambda sig:terminal_dist(sig).get(p,Fraction(0)),n)
        print('partition',p,fmt(lo,hi),flush=True)
    for a in range(1,m-1):
        lo,hi=B.payoff(lambda sig:Fraction(sig[0]==a),n)
        print('line mass',a,fmt(lo,hi),flush=True)
    for clock in ('active','global'):
        lo,hi,cap,rho=B.expected(n,clock,100)
        print('first split time',clock,fmt(lo,hi),'cap',cap,'rho',rho,flush=True)
        lo,hi,cap,rho=B.expected(n,clock,100,full=True)
        print('full absorption time',clock,fmt(lo,hi),'cap',cap,'rho',rho,flush=True)
    print('max survival after',n,'active steps',int(B.survival(n).max()),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('m',type=int);p.add_argument('--rounds',type=int,default=1000);a=p.parse_args()
    states,ix,trans=graph(a.m);first=ix[canonical(((1,)*a.m,1,0))];run(a.m,a.rounds,trans,first)
