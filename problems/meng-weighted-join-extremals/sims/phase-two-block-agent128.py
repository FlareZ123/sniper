#!/usr/bin/env python3
"""Exact threshold census for an order-two first block, adapted from A83.
Floating-point values only propose rational brackets, which are checked exactly.
"""
from fractions import Fraction as Q
from math import isqrt
import argparse,time
try: import numpy as np
except ImportError: np=None
DEN=1<<50
K=10
# t=tau/sqrt(2*b); transition cell endpoints have denominator 65536.
DATA={3:([3],[]),4:([4],[]),5:([4,5],[(4892,4893)]),7:([6,5],[(34693,34694)]),8:([7,6],[(18783,18784)]),9:([8,7,6],[(8866,8867),(42216,42217)]),10:([8,7],[(23977,23978)]),11:([9,8],[(15454,15455)]),12:([10,9,8],[(10154,10155),(32783,32784)]),13:([11,10,9],[(6264,6265),(19772,19773)]),14:([12,11,10],[(2583,2584),(13650,13651)]),15:([12,11,10],[(9836,9837),(27779,27780)]),16:([13,12,11],[(7113,7114),(17324,17325)]),17:([14,13,12],[(4969,4970),(12413,12414)])}
def code(k):return (1<<(k-1))-1

def coronal(n,h,z,d):
    if z<=0:return None
    p,q=d,z
    for _ in range(n-1):
        if h&1:
            den=z*q-d*p
            if den<=0:return None
            p,q=(z+2*d)*p+d*q,den
        else:p,q=z*p+d*q,z*q
        h>>=1
    return p,q

def root_upper(b,h,small,mode,x,z,d=DEN):
    if z<=0:return False
    if mode=='i':
        zn,zd=z*x.denominator,d*x.numerator
        gp,gq=x.denominator**2,2*b*x.numerator**2
    else:
        zn,zd=z,d
        gp,gq=x.numerator**2,2*b*x.denominator**2
    if zn<=small*zd:return False
    c=coronal(b,h,zn,zd)
    if c is None:return False
    p,q=c
    return gp*2*zd*p<=gq*(zn-small*zd)*q

def rho_bracket(b,h):
    if h==0:return Q(0),Q(0)
    lo,hi=0,b*DEN
    while hi-lo>2:
        m=(lo+hi)//2
        if coronal(b,h,m,DEN) is None:lo=m
        else:hi=m
    return Q(lo,DEN),Q(hi,DEN)

def taylor(b,h,small):
    ne=[[] for _ in range(b)]
    for i in range(1,b):
        if h>>(i-1)&1:
            for j in range(i):ne[i].append(j);ne[j].append(i)
    v=[1]*b;w=[b]
    for _ in range(K):
        v=[sum(v[j] for j in row) for row in ne];w.append(sum(v))
    if small:
        for i in range(1,K+1):w[i]+=w[i-1]
    D=4*b;S=[w[i]*D**i//b for i in range(K+1)]
    assert all(w[i]*D**i%b==0 for i in range(K+1))
    Z=[Q(1),Q(w[1],2*b)]
    for k in range(2,K+1):
        Y=[1]
        for n in range(1,k+1):
            v,r=divmod(sum(((3-k)*i-2*n)*S[i]*Y[n-i] for i in range(1,n+1)),2*n)
            assert r==0
            Y.append(v)
        Z.append(Q(Y[k],(1-k)*D**k))
    return Z

class Census:
    def __init__(self,b):
        self.b=b;self.mask=(1<<(b-1))-1;self.reps=list(range(self.mask+1))
        self.cache={};self.onecache={};self.nchecks=0;self.intervals=0;self.maxdepth=0
        if np is not None:
            self.A=np.zeros((len(self.reps),b+2,b+2));h=np.arange(len(self.reps))
            for i in range(1,b):
                self.A[:,i+2,2:i+2]=self.A[:,2:i+2,i+2]=((h>>(i-1))&1)[:,None]
            self.B=np.zeros_like(self.A);self.B[:,2:,2:]=1-self.A[:,2:,2:]-np.eye(b)
            self.B[:,0,1]=self.B[:,1,0]=1
            self.J=np.zeros((b+2,b+2));self.J[:2,2:]=self.J[2:,:2]=1/np.sqrt(2*b)
    def bracket(self,h,small,mode,x,approx=None,upper_only=False):
        def test(z):
            self.nchecks+=1
            return root_upper(self.b,h,small,mode,x,z)
        if approx is None:lo,hi=0,(self.b+2)*DEN
        else:
            n=int(approx*DEN);delta=8;hi=n+delta
            while not test(hi):delta*=2;hi=n+delta
            if upper_only:return hi
            delta=8;lo=max(0,n-delta)
            while lo>0 and test(lo):delta*=2;lo=max(0,n-delta)
        assert not test(lo) and test(hi)
        while hi-lo>16:
            m=(lo+hi)//2
            if test(m):hi=m
            else:lo=m
        return hi if upper_only else (lo,hi)
    def approx(self,mode,x,indices):
        if np is None:return [None]*len(indices),[None]*len(indices)
        t=float(x);A=self.A[indices];B=self.B[indices]
        return (np.linalg.eigvalsh(t*A+self.J if mode=='i' else A+t*self.J)[:,-1],
                np.linalg.eigvalsh(t*B+self.J if mode=='i' else B+t*self.J)[:,-1])
    def eval(self,mode,x):
        assert 0<x<=1
        key=mode,x
        if key in self.cache:return self.cache[key]
        A,B=self.approx(mode,x,self.reps)
        vals=[self.bracket(h,0,mode,x,A[h],True)+self.bracket(self.mask^h,1,mode,x,B[h],True) for h in self.reps]
        self.cache[key]=vals
        return vals
    def ev1(self,mode,x,h):
        key=mode,x,h
        if key not in self.onecache:
            A,B=self.approx(mode,x,[h]);p=self.bracket(h,0,mode,x,A[0]);q=self.bracket(self.mask^h,1,mode,x,B[0]);self.onecache[key]=(p[0]+q[0],p[1]+q[1])
        return self.onecache[key]
    def small_tail(self,win):
        b=self.b
        def coeff(h):return [x+y for x,y in zip(taylor(b,h,0),taylor(b,self.mask^h,1))]
        wins=coeff(win);diffs=[]
        for h in self.reps:
            if h==win:continue
            delta=[a-b for a,b in zip(wins,coeff(h))]
            m=next((i for i,v in enumerate(delta) if v),None)
            assert m is not None and m>=2 and delta[m]>0,(b,h,m,delta)
            diffs.append((m,delta))
        R=Q(1,4*(b-1));T=Q(1,32)
        while T>=R or not all(delta[m]>sum(max(-delta[j],0)*T**(j-m) for j in range(m+1,K+1))+(T/R)**(K+1)/(1-T/R)/T**m for m,delta in diffs):T/=2
        print('  small tail',T,'highest tie',max(m for m,_ in diffs),flush=True)
        return T
    def second_bound(self,h):
        b=self.b
        if h==self.mask:return Q(1)+Q(1,b-1),Q(1)+Q(1,b-1)
        for k in range(3,b):
            l=b-k;v=code(k)
            if h not in [v,self.mask^v]:continue
            disc=(l-1)**2+4*l*k;s=isqrt(disc*DEN**2)
            lo=Q(l-1,2)+Q(s,2*DEN);hi=Q(l-1,2)+Q(s+(s*s<disc*DEN**2),2*DEN)
            assert min(k-1,lo)>=2
            Slo=l*(lo+k)**2/(hi**2+l*k);Shi=l*(hi+k)**2/(lo**2+l*k)
            if h==v:return (Q(k,k-1)+Slo/(hi-1))/b,(Q(k,k-1)+Shi/(lo-1))/b
            return (Q(k,k-2)+Slo/hi)/b,(Q(k,k-2)+Shi/lo)/b
        raise AssertionError(('not split tie',b,h))
    def large_tail(self,win):
        b=self.b;rr=[rho_bracket(b,h) for h in self.reps]
        vals=[(rr[h][0]+max(Q(1),rr[self.mask^h][0]),rr[h][1]+max(Q(1),rr[self.mask^h][1])) for h in self.reps]
        low=vals[win][0];gaps=[];tied=[]
        def lead(h):
            if h==self.mask:return ('rat',b)
            for k in range(3,b):
                if h in [code(k),self.mask^code(k)]:
                    l=b-k;d=(l-1)**2+4*l*k;r=isqrt(d)
                    if r*r==d:return ('rat',Q(2*(k-1)+l-1+r,2))
                    return ('rad',Q(2*(k-1)+l-1,2),d)
            raise AssertionError(('bad leading tie',h))
        for h in self.reps:
            if h==win:continue
            gap=low-vals[h][1]
            if gap>0:gaps.append(gap)
            else:
                assert lead(h)==lead(win),(b,win,h,vals[h],vals[win])
                tied.append(h)
        W=Q(1,32)
        while any(2*W>=g for g in gaps):W/=2
        if tied:
            wl=self.second_bound(win)[0];g2=[wl-self.second_bound(h)[1] for h in tied]
            assert all(g>0 for g in g2),(b,win,tied,g2)
            while any((4*W)**4/(1-4*W)>=g*W**2 for g in g2):W/=2
        print('  large tail',W,'leading ties',tied,flush=True)
        return W
    def check_interval(self,mode,L,R,win,allowed=()):
        M=(L+R)/2;l,r=self.eval(mode,L),self.eval(mode,R);wm=self.ev1(mode,M,win)[0]
        wl=2*wm-r[win];wr=2*wm-l[win]
        for h in self.reps:
            if h==win or h in allowed:continue
            if not (wl>l[h] and 2*wm>l[h]+r[h] and wr>r[h]):return False
        self.intervals+=1;return True
    def cover(self,mode,L,R,win,depth=0):
        assert L<R and depth<45,(self.b,mode,L,R,win,depth)
        self.maxdepth=max(self.maxdepth,depth)
        if self.check_interval(mode,L,R,win):return
        M=(L+R)/2;self.cover(mode,L,M,win,depth+1);self.cover(mode,M,R,win,depth+1)
    def crossing(self,left,right,L,R):
        h=(R-L)/2;assert 0<L-h<L<R<R+h<=1
        fl,gl=self.ev1('i',L,left),self.ev1('i',L,right);fr,gr=self.ev1('i',R,left),self.ev1('i',R,right)
        assert fl[0]>gl[1] and gr[0]>fr[1],(self.b,'endpoints',L,R,fl,gl,fr,gr)
        rr=self.ev1('i',R+h,left);ll=self.ev1('i',L-h,right)
        assert rr[1]-fr[0]<gl[0]-ll[1],(self.b,'derivative',L,R)
        assert self.check_interval('i',L,R,left,(right,)),(self.b,'third candidate',L,R)
        print('  unique crossing',L,R,flush=True)
    def run(self,stage=None):
        start=time.monotonic();ks,cells=DATA[self.b];wins=list(map(code,ks));cells=[(Q(l,65536),Q(r,65536)) for l,r in cells]
        print('b',self.b,'codes',len(self.reps),'sizes',ks,flush=True)
        T=self.small_tail(wins[0]);W=self.large_tail(wins[-1]);L=T
        if stage=='tails':return
        for i,(l,r) in enumerate(cells):
            assert L<l<r
            self.crossing(wins[i],wins[i+1],l,r);self.cover('i',L,l,wins[i]);L=r
        self.cover('i',L,Q(1),wins[-1]);self.cover('c',W,Q(1),wins[-1])
        print('PASS b',self.b,'intervals',self.intervals,'points',len(self.cache),'root endpoint checks',self.nchecks,'depth',self.maxdepth,'seconds',round(time.monotonic()-start,2),flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('bmin',type=int);ap.add_argument('bmax',type=int,nargs='?');ap.add_argument('--stage',choices=['tails']);args=ap.parse_args()
    for b in sorted(DATA):
        if args.bmin<=b<=(args.bmax or args.bmin):Census(b).run(args.stage)
