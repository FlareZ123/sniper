"""Finite certificates beyond h=4 for Bhattacharjee 9.1.
Uses analytic cutoff trace_cut_exact91.py; exact p-adic products and orbit sums.
D=2*h, E=aq, W=bq, P=p^W. No use of float for any certification.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from math import gcd,isqrt,log2
from array import array
import json,sys,time,warnings
from trace_cut_disc91 import all_ranges


def vp(n,p):
    assert n>0
    v=0
    while n%p==0:n//=p;v+=1
    return v


def prime_divs(n):
    r=[];d=2
    while d*d<=n:
        if n%d==0:
            r.append(d)
            while n%d==0:n//=d
        d+=1
    if n>1:r.append(n)
    return r


def orbits(p,D):
    a=set(range(1,2*D,2));O=[]
    while a:
        x=min(a);y=x;orb=[]
        while y not in orb:
            orb.append(y);a.discard(y);y=y*p%(2*D)
        assert y==x and len(orb)%2==0
        O.append(orb)
    return O


def poly_mul(a,b,g,mod):
    f=len(g)-1
    c=[0]*(2*f-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                c[i+j]+=x*y
    for k in range(2*f-2,f-1,-1):
        t=c[k]%mod
        if t:
            for j in range(f):c[k-f+j]-=t*g[j]
    return tuple(x%mod for x in c[:f])


def poly_pow(a,n,g,mod):
    out=(1,)+(0,)*(len(g)-2)
    while n:
        if n&1:out=poly_mul(out,a,g,mod)
        a=poly_mul(a,a,g,mod);n>>=1
    return out


def poly_gcd(a,b,p):
    a=list(a);b=list(b)
    def trim(c):
        while c and not c[-1]%p:c.pop()
        return c
    a=trim(a);b=trim(b)
    while b:
        inv=pow(b[-1],-1,p)
        while len(a)>=len(b):
            c=a[-1]*inv%p;s=len(a)-len(b)
            for i,t in enumerate(b):a[s+i]=(a[s+i]-c*t)%p
            trim(a)
        a,b=b,a
    return tuple(t*pow(a[-1],-1,p)%p for t in a) if a else ()


class Moments:
    def __init__(self,p,D,g=None):
        self.p=p;self.D=D;self.O=orbits(p,D);self.M=0
        if g is None:
            # This factor-finding step is not trusted by the certificate:
            # exact order and scalar checks are done below in polynomial arithmetic.
            import sympy as sp
            from sympy.utilities.exceptions import SymPyDeprecationWarning
            x=sp.Symbol('x')
            with warnings.catch_warnings():
                warnings.simplefilter('ignore',SymPyDeprecationWarning)
                factors=sp.factor_list(sp.Poly(sp.cyclotomic_poly(2*D,x),x,modulus=p))[1]
            g=tuple(int(c)%p for c in factors[0][0].all_coeffs()[::-1])
        self.g=tuple(g);f=len(g)-1
        assert f>=1 and g[-1]==1 and pow(p,f,2*D)==1
        self.x=(0,1)+(0,)*(f-2) if f>=2 else ((-g[0])%p,)
        one=(1,)+(0,)*(f-1)
        assert poly_pow(self.x,2*D,g,p)==one
        # All residual roots must have exact order 2D; check coprimality.
        for l in prime_divs(2*D):
            a=list(poly_pow(self.x,2*D//l,g,p));a[0]=(a[0]-1)%p
            assert poly_gcd(g,a,p)==(1,)

    def ensure(self,M):
        if M<=self.M:return
        M=max(M,self.M*2,16)
        p,D,g=self.p,self.D,self.g;mod=p**M;f=len(g)-1
        x=(0,1)+(0,)*(f-2) if f>=2 else ((-g[0])%mod,)
        z=poly_pow(x,p**(f*(M-1)),g,mod)
        one=(1,)+(0,)*(f-1);powers=[one]
        for _ in range(1,2*D+1):powers.append(poly_mul(powers[-1],z,g,mod))
        assert powers[-1]==one
        self.a=[]
        for j in range(2*D):
            row=[]
            for O in self.O:
                c=[sum(powers[(-i*j)%(2*D)][k] for i in O)%mod for k in range(f)]
                assert not any(c[1:]),(p,D,j,O,c)
                row.append(c[0])
            self.a.append(row)
        self.M=M

@lru_cache(maxsize=12)
def unit_prefix(p,M):
    mod=p**M
    if mod>2000000:return None
    a=array('I',[1])*(mod+1)
    for r in range(mod):a[r+1]=a[r]*(r if r%p else 1)%mod
    assert a[-1]==mod-1
    return a


def units_interval(t,n,p,M):
    mod=p**M;t%=mod
    cycles,r=divmod(n,mod);out=-1 if cycles%2 else 1
    a=unit_prefix(p,M)
    if a is None:
        for k in range(t,t+r):
            if k%p:out=out*(k%mod)%mod
        return out%mod
    e=t+r
    if e<=mod:return out*a[e]*pow(a[t],-1,mod)%mod
    return out*a[-1]*pow(a[t],-1,mod)*a[e-mod]%mod


def ap_vunit(s,D,n,p,M):
    if n==0:return 0,1
    mod=p**M;r0=(-s*pow(D,-1,p))%p
    k=0 if r0>=n else 1+(n-1-r0)//p
    u=pow(D,n-k,mod)*units_interval(s*pow(D,-1,mod),n,p,M)%mod
    if k==0:return 0,u
    v,z=ap_vunit((s+D*r0)//p,D,k,p,M)
    return k+v,u*z%mod


def bin_vunit(E,j,D,p,M):
    N=E*j-1;mod=p**M
    vn,un=ap_vunit(D+j,D,N,p,M);vd,ud=ap_vunit(D,D,N,p,M)
    return vn-vd,un*pow(ud,-1,mod)%mod

@lru_cache(maxsize=4096)
def residue_table(p,D,j):
    a=[];w=p
    # Bound much greater than all enumerated N*D+j; extend if required.
    while w<10**16:
        r=(-j*pow(D,-1,w))%w
        if r:a.append((w,r))
        w*=p
    return a


def vbin(E,j,D,p):
    N=E*j-1;limit=D*N+j
    assert limit<10**16
    return sum(N%w>=r for w,r in residue_table(p,D,j) if w<=limit)


class RowProducts:
    """Use monotone AP prefixes at high precision instead of recomputing
    long products for each E.  Low precision uses the independently exact
    recursive unit-cycle algorithm.  Precision buckets are only optimization.
    """
    def __init__(self,D,p):
        self.D=D;self.p=p;self.state={}
    def get(self,E,j,M,vb):
        p,D=self.p,self.D
        cap=max(4,1<<(M-1).bit_length());mod=p**cap
        key=(j,cap);N=E*j-1
        n,un,ud,v=self.state.get(key,(0,1,1,0))
        assert n<=N
        if N-n>200 and mod<=2000000:
            vn,un=ap_vunit(D+j,D,N,p,cap);vd,ud=ap_vunit(D,D,N,p,cap)
            v=vn-vd
        else:
            for r in range(n+1,N+1):
                a=D*r+j;b=r
                while a%p==0:a//=p;v+=1
                while b%p==0:b//=p;v-=1
                un=un*a%mod;ud=ud*(D*b)%mod
        assert vb==v,(p,D,E,j,vb,v)
        self.state[key]=(N,un,ud,v)
        mm=p**M
        return (un%mm)*pow(ud%mm,-1,mm)%mm

def log_values(E,W,p,D,M,mom,products):
    mom.ensure(M);mod=p**M;L=vp(E,p);s=len(mom.O);out=[0]*s
    for j in range(1,2*M+1):
        t=vp(j,p)
        if W*(j-1)-t>=M:continue
        row=mom.a[j%(2*D)]
        if not any(a%mod for a in row):continue
        vb=vbin(E,j,D,p);shift=W*(j-1)+vb-L-t
        assert shift>=0
        if shift>=M:continue
        m=M-shift;mm=p**m
        unit=products.get(E,j,m,vb)
        coef=unit*pow(D*(j//p**t),-1,mm)*p**shift
        if j%2==0:coef=-coef
        for i,a in enumerate(row):out[i]=(out[i]+coef*a)%mod
    return out


def subsets(vals,sizes,phases,mod,d):
    out=[(0,0,0)]
    for v,r,z in zip(vals,sizes,phases):
        out += [((x+v)%mod,y+r,(w+z)%d) for x,y,w in out]
    return out


def unresolved(vals,mod,D,E,O,allowed):
    # allowed is a bitmask of actual factor sizes r; exclude empty and full.
    sizes=list(map(len,O));ph=[E*sum(o)%(2*D) for o in O];s=len(O)
    if s<=7:
        return any(x==0 and z==0 and ((allowed>>r)&1) for x,r,z in subsets(vals,sizes,ph,mod,2*D))
    k=s//2
    left=subsets(vals[:k],sizes[:k],ph[:k],mod,2*D)
    right=subsets(vals[k:],sizes[k:],ph[k:],mod,2*D)
    tab={}
    for x,r,z in left:
        key=(x,z);tab[key]=tab.get(key,0)|(1<<r)
    for x,r,z in right:
        bits=tab.get(((-x)%mod,(-z)%(2*D)),0)
        if (bits<<r)&allowed:return True
    return False


def verify_row(D,p,W,Emin,cuts,g=None,verbose=False):
    mom=Moments(p,D,g);O=mom.O;ns=len(O);products=RowProducts(D,p)
    # All possible union sizes (excluding trivial cases), and trace cutoffs.
    sizes=1
    for o in O:sizes|=sizes<<len(o)
    sizes &= (1<<D)-2
    valid=[r for r in range(2,D,2) if sizes>>r&1 and min(r,D-r) in cuts]
    Emax=max((cuts[min(r,D-r)] for r in valid),default=Emin)
    if not valid:return dict(p=p,W=W,Emin=Emin,Emax=Emax,orbits=[len(o) for o in O],g=mom.g,count=0,precision={},bad=[])
    cnt=0;bad=[];hist=Counter();started=time.time()
    M0=max(4,3+int(ns/log2(p)))
    for E in range(Emin,Emax):
        g0=gcd(E,W)
        while g0%p==0:g0//=p
        if g0!=1:continue # gcd(E,W)=q must be a p-power
        allowed=sum(1<<r for r in valid if E<cuts[min(r,D-r)])
        if not allowed:continue
        # initial constant check alone can eliminate all unions for this E
        if not unresolved([0]*ns,1,D,E,O,allowed):continue
        cnt+=1
        for M in sorted(set([M0,M0+2,M0+5,M0+9,20,28,40,64,96,128,192,256,384])):
            vals=log_values(E,W,p,D,M,mom,products)
            if not unresolved(vals,p**M,D,E,O,allowed):
                hist[M]+=1;break
        else:
            bad.append(E)
            print('UNRESOLVED',D,p,W,E,'orbits',list(map(len,O)),flush=True)
            if len(bad)>=10:break
    if verbose and cnt:print('row',D,p,W,'E',Emin,Emax,'n',cnt,'hist',dict(hist),'bad',bad,'secs',round(time.time()-started,2),flush=True)
    return dict(p=p,W=W,Emin=Emin,Emax=Emax,orbits=[len(o) for o in O],g=mom.g,count=cnt,precision=dict(hist),bad=bad)


def main():
    import argparse
    pa=argparse.ArgumentParser();pa.add_argument('--hmin',type=int,default=5);pa.add_argument('--hmax',type=int,default=10);pa.add_argument('--output');pa.add_argument('--verbose',action='store_true');pa.add_argument('--prime',type=int);pa.add_argument('--W',type=int);args=pa.parse_args()
    res={};start=time.time()
    for h in range(args.hmin,args.hmax+1):
        rows=[];t=time.time();count=0;bad=[]
        for p,W,Emin,cuts in all_ranges(2*h):
            if args.prime is not None and p!=args.prime or args.W is not None and W!=args.W:continue
            row=verify_row(2*h,p,W,Emin,cuts,verbose=args.verbose);rows.append(row);count+=row['count'];bad.extend((p,W,E) for E in row['bad'])
        res[h]=dict(rows=rows,count=count,bad=bad)
        print('h',h,'count',count,'bad',bad,'secs',round(time.time()-t,2),'total',round(time.time()-start,2),flush=True)
        if args.output:json.dump(res,open(args.output,'w'),indent=2)
if __name__=='__main__':main()
