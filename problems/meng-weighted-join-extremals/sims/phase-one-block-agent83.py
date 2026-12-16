#!/usr/bin/env python3
"""Exact all-weight certificates for order-one first block.
Floating point is used only to propose rational root brackets; every bound
and every interval decision is checked with Python integer/Fraction arithmetic.
"""
from fractions import Fraction as Q
from math import isqrt
import argparse, time
try:
    import numpy as np
except ImportError:
    np = None

BITS = 52
DEN = 1 << BITS
K = 18
# Proposed transitions in dimensionless internal t=τ/sqrt(b).
# These dyadic cells are checked, not assumed; outside them the full census
# certifies the listed winner. k=b is represented by code zero.
# (successive clique sizes, t0, w0, transition cells in t=τ/sqrt(b)).
# Each cell and each tail cutoff is independently checked below.
DATA = {
    2: ([2], Q(1,16), Q(1,8), []),
    3: ([3,2], Q(1,32), Q(1,8), [(Q(75,128),Q(19,32))]),
    4: ([3], Q(1,64), Q(1,16), []),
    5: ([4], Q(1,64), Q(1,64), []),
    6: ([5,4], Q(1,128), Q(1,16), [(Q(69,128),Q(35,64))]),
    7: ([6,5], Q(1,128), Q(1,32), [(Q(59,256),Q(15,64))]),
    8: ([7,6], Q(1,128), Q(1,128), [(Q(919,32768),Q(3677,131072))]),
    9: ([7,6], Q(1,128), Q(1,32), [(Q(115,256),Q(117,256))]),
    10: ([8,7], Q(1,256), Q(1,32), [(Q(63,256),Q(1,4))]),
    11: ([9,8], Q(1,256), Q(1,256), [(Q(37,256),Q(75,512))]),
    12: ([10,9,8], Q(1,256), Q(1,64), [(Q(157,2048),Q(315,4096)),(Q(25,64),Q(51,128))]),
    13: ([10,9], Q(1,256), Q(1,64), [(Q(59,256),Q(15,64))]),
    14: ([11,10], Q(1,256), Q(1,256), [(Q(5,32),Q(81,512))]),
    15: ([12,11,10], Q(1,256), Q(1,256), [(Q(873,8192),Q(6985,65536)),(Q(23375,65536),Q(1461,4096))]),
    16: ([13,12,11], Q(1,256), Q(1,256), [(Q(2265,32768),Q(4531,65536)),(Q(14383,65536),Q(899,4096))]),
}

def code_for_k(b,k): return 0 if k==b else (1<<(k-1))-1

def coronal(n, code, znum, zden):
    """Numerator/denominator for 1^T(zI-A)^-1 1 if z>rho(A).
    None if z<=rho(A), certified by the Schur pivots of construction."""
    if znum <= 0: return None
    p,q = zden,znum
    for _ in range(n-1):
        if code & 1:
            den = znum*q-zden*p
            if den <= 0: return None
            p,q = (znum+2*zden)*p+zden*q,den
        else:
            p,q = znum*p+zden*q,znum*q
        code >>= 1
    return p,q

def root_upper(b, code, mode, x, zn, zd=DEN):
    """True iff zn/zd >= largest eigenvalue (for x>0)."""
    if zn <= 0: return False
    if mode=='i':
        # z_norm = z/x, gamma²=1/(b*x²).
        n,d = zn*x.denominator, zd*x.numerator
        gp,gq = x.denominator*x.denominator, b*x.numerator*x.numerator
    else:
        n,d = zn,zd
        gp,gq = x.numerator*x.numerator, b*x.denominator*x.denominator
    h = coronal(b,code,n,d)
    if h is None: return False
    p,q = h
    # Order-one coronal is d/n.
    return gp*d*p <= gq*n*q

def rho_bracket(b,code,approx=None):
    if code == 0: return Q(0),Q(0)
    if approx is None:lo,hi=0,(b-1)*DEN+1
    else:
        m=int(approx*DEN);delta=8;lo=max(0,m-delta);hi=m+delta
        while lo and coronal(b,code,lo,DEN) is not None:
            delta*=2;lo=max(0,m-delta)
        while coronal(b,code,hi,DEN) is None:
            delta*=2;hi=m+delta
    assert coronal(b,code,lo,DEN) is None and coronal(b,code,hi,DEN) is not None
    while hi-lo>16:
        m=(lo+hi)//2
        if coronal(b,code,m,DEN) is not None:hi=m
        else:lo=m
    return Q(lo,DEN),Q(hi,DEN)

def adjacency(b,code):
    A=[[0]*b for _ in range(b)]
    for i in range(1,b):
        if (code>>(i-1))&1:
            for j in range(i):A[i][j]=A[j][i]=1
    return A

def walks(b,code,kmax):
    A=adjacency(b,code);neighbors=[[j for j in range(b) if A[i][j]] for i in range(b)]
    v=[1]*b;w=[Q(1)]
    for _ in range(kmax):
        v=[sum(v[j] for j in row) for row in neighbors]
        w.append(Q(sum(v),b))
    return w

def taylor(b,code,kmax=K):
    D=4*b;S0=walks(b,code,kmax);scaled=[S0[i]*D**i for i in range(kmax+1)]
    assert all(v.denominator==1 for v in scaled)
    S=[v.numerator for v in scaled];Z=[Q(1),S0[1]/2]
    for k in range(2,kmax+1):
        Y=[1]
        for n in range(1,k+1):
            a,r=divmod(sum(((3-k)*i-2*n)*S[i]*Y[n-i] for i in range(1,n+1)),2*n)
            assert r==0
            Y.append(a)
        Z.append(Q(Y[k],(1-k)*D**k))
    return Z

class Census:
    def __init__(self,b):
        self.b=b;self.mask=(1<<(b-1))-1;self.reps=list(range(1<<(b-2)))
        self.nroots=self.mask+1
        self.nchecks=0;self.intervals=0;self.maxdepth=0;self.points=0
        self.cache={};self.onecache={}
        if np is not None:
            self.A=np.zeros((self.nroots,b+1,b+1),dtype=float)
            for code in range(self.nroots):self.A[code,1:,1:]=adjacency(b,code)
            self.J=np.zeros((b+1,b+1),dtype=float)
            self.J[0,1:]=self.J[1:,0]=1/np.sqrt(b)
    def bracket(self,code,mode,x,approx=None):
        if approx is None:
            lo,hi=0,(self.b+2)*DEN
        else:
            n=int(approx*DEN);delta=8;lo=max(0,n-delta);hi=n+delta
            while lo>0 and root_upper(self.b,code,mode,x,lo):
                delta*=2;lo=max(0,n-delta)
            while not root_upper(self.b,code,mode,x,hi):
                delta*=2;hi=n+delta
        assert not root_upper(self.b,code,mode,x,lo)
        assert root_upper(self.b,code,mode,x,hi)
        # A small certified width is sufficient; avoid unnecessary bisection.
        while hi-lo>16:
            m=(lo+hi)//2
            if root_upper(self.b,code,mode,x,m):hi=m
            else:lo=m
        self.nchecks+=2
        return lo,hi
    def eval(self,mode,x):
        assert 0<x<=1
        key=mode,x
        if key in self.cache:return self.cache[key]
        if np is None:approx=[None]*self.nroots
        else:
            t=float(x)
            mat=t*self.A+self.J if mode=='i' else self.A+t*self.J
            approx=np.linalg.eigvalsh(mat)[:,-1]
        upper=[]
        for h,a in enumerate(approx):
            if a is None: hi=self.bracket(h,mode,x)[1]
            else:
                n=int(a*DEN);delta=8;hi=n+delta
                while not root_upper(self.b,h,mode,x,hi):
                    delta*=2;hi=n+delta
                self.nchecks+=1
            upper.append(hi)
        vals=[upper[h]+upper[self.mask^h] for h in self.reps]
        self.cache[key]=vals;self.points+=1
        return vals
    def ev1(self,mode,x,h):
        key=mode,x,h
        if key not in self.onecache:
            if np is not None:
                t=float(x);mat=t*self.A[[h,self.mask^h]]+self.J if mode=='i' else self.A[[h,self.mask^h]]+t*self.J
                app=np.linalg.eigvalsh(mat)[:,-1]
            else:app=[None,None]
            p,q=self.bracket(h,mode,x,app[0]),self.bracket(self.mask^h,mode,x,app[1])
            self.onecache[key]=(p[0]+q[0],p[1]+q[1])
        return self.onecache[key]
    def small_tail(self,k,T):
        winner=code_for_k(self.b,k);coeffs={}
        for h in self.reps:
            u,v=taylor(self.b,h),taylor(self.b,self.mask^h)
            coeffs[h]=[x+y for x,y in zip(u,v)]
        wins=coeffs[winner];diffs=[]
        for h,cc in coeffs.items():
            if h==winner:continue
            delta=[a-b for a,b in zip(wins,cc)]
            m=next((i for i,v in enumerate(delta) if v),None)
            assert m is not None and m>=2 and delta[m]>0,(self.b,winner,h,m,delta)
            diffs.append((m,delta))
        R=Q(1,4*(self.b-1));assert 0<T<R
        tail=(T/R)**(K+1)/(1-T/R)
        assert all(delta[m] > sum(max(-delta[j],0)*T**(j-m) for j in range(m+1,K+1)) + tail/T**m for m,delta in diffs)
        print('  small tail',T,'highest tie order',max((m for m,_ in diffs),default=0),flush=True)
        return T
    def large_tail(self,k,W):
        b=self.b;winner=code_for_k(b,k)
        # Leading tied split size exists for b=3m+2 (b>=5).
        tied=[]
        if b%3==2 and b>=5:
            tied=[code_for_k(b,k-1)]
        if b==2:return Q(1,8)
        ap=[None]*self.nroots if np is None else np.linalg.eigvalsh(self.A[:,1:,1:])[:,-1]
        radii=[rho_bracket(b,h,ap[h]) for h in range(self.nroots)]
        vals=[(radii[h][0]+radii[self.mask^h][0],radii[h][1]+radii[self.mask^h][1]) for h in self.reps]
        lower=vals[winner][0]
        gaps=[lower-vals[h][1] for h in self.reps if h!=winner and h not in tied]
        assert all(g>0 for g in gaps),(b,winner,min(gaps,default=0))
        assert W>0 and all(2*W<g for g in gaps)
        if tied:
            # Both split maxima have integer unweighted Perron roots.
            # Clique K_k plus isolates has radius k-1; complement split
            # clique size l=b-k and independent size k, radius mu.
            def second(j):
                l=b-j;disc=(l-1)**2+4*l*j;z=isqrt(disc)
                assert z*z==disc and (l-1+z)%2==0
                mu=(l-1+z)//2
                # normalized cross w/sqrt(b): coefficient is (sum v)^2/(b*rho).
                S=Q(l*(mu+j)**2,mu*mu+l*j)
                return Q(j,b*(j-1))+S/(b*mu), j-1+mu
            d1,L1=second(k);d2,L2=second(k-1)
            assert L1==L2 and d1>d2
            R=Q(1,4)
            assert W<R and (W/R)**4/(1-W/R)<(d1-d2)*W*W
        print('  large tail',W,'leading ties',len(tied),flush=True)
        return W
    def check_interval(self,mode,L,R,win,allowed=()):
        M=(L+R)/2
        l,r=self.eval(mode,L),self.eval(mode,R)
        wm=self.ev1(mode,M,win)[0]
        wl=2*wm-r[win];wr=2*wm-l[win]
        # Convex lower lines from middle and opposite endpoint; upper chord
        # for each competitor. Check both endpoints and midpoint.
        for h in self.reps:
            if h==win or h in allowed:continue
            if not (wl>l[h] and 2*wm>l[h]+r[h] and wr>r[h]):return False
        self.intervals+=1
        return True
    def cover(self,mode,L,R,win,depth=0):
        assert L<R and depth<40,(self.b,mode,L,R,win,depth)
        self.maxdepth=max(self.maxdepth,depth)
        if self.check_interval(mode,L,R,win):return
        M=(L+R)/2
        self.cover(mode,L,M,win,depth+1);self.cover(mode,M,R,win,depth+1)
    def crossing(self,left,right,L,R):
        h=(R-L)/2;assert 0<L-h<L<R<R+h<=1
        fl,gl=self.ev1('i',L,left),self.ev1('i',L,right)
        fr,gr=self.ev1('i',R,left),self.ev1('i',R,right)
        assert fl[0]>gl[1] and gr[0]>fr[1]
        rr=self.ev1('i',R+h,left);ll=self.ev1('i',L-h,right)
        assert rr[1]-fr[0]<gl[0]-ll[1]
        assert self.check_interval('i',L,R,left,(right,))
        print('  crossing',L,R,flush=True)
    def run(self,stage=None):
        start=time.monotonic();ks,t0,w0,cells=DATA[self.b]
        codes=[code_for_k(self.b,k) for k in ks]
        print('b',self.b,'representatives',len(self.reps),'sizes',ks,'stage',stage,flush=True)
        if len(self.reps)==1:
            print('PASS trivial unique complement class');return
        assert len(cells)+1==len(codes)
        if stage in (None,'tails'):
            self.small_tail(ks[0],t0);self.large_tail(ks[-1],w0)
        if stage=='tails':return
        L=t0
        for i,(l,r) in enumerate(cells):
            assert L<l<r
            if stage in (None,'cells'):self.crossing(codes[i],codes[i+1],l,r)
            if stage in (None,'i'+str(i)):self.cover('i',L,l,codes[i])
            L=r
        if stage in (None,'last'):self.cover('i',L,Q(1),codes[-1])
        if stage in (None,'cross'):self.cover('c',w0,Q(1),codes[-1])
        print('PASS b',self.b,'stage',stage,'intervals',self.intervals,'points',self.points,'root_endpoint_checks',self.nchecks,'maxdepth',self.maxdepth,'seconds',round(time.monotonic()-start,3),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('bmin',type=int);ap.add_argument('bmax',type=int,nargs='?');ap.add_argument('--stage',choices=['tails','cells','i0','i1','last','cross']);args=ap.parse_args()
    for b in range(args.bmin,(args.bmax or args.bmin)+1):Census(b).run(args.stage)
