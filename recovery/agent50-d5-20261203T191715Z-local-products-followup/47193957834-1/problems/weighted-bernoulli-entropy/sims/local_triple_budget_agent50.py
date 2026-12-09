#!/usr/bin/env python3
"""Exact fixed-point interval certificate for local triple curvature budgets.
Only integer arithmetic, with directed rounding; see associated proof.
Usage: python triple_certificate.py [max_total_support <= 12]
"""
from itertools import product, combinations
from functools import lru_cache
from math import comb
import sys
B=100
S=1<<B
class I:
    __slots__=('l','u')
    def __init__(self,l,u=None,raw=False):
        if raw:self.l=l;self.u=l if u is None else u
        else:self.l=l*S;self.u=(l if u is None else u)*S
    @staticmethod
    def rat(a,b):
        assert b>0
        return I(a*S//b,-(-a*S//b),True)
    def __add__(a,b):
        if not isinstance(b,I):b=I(b)
        return I(a.l+b.l,a.u+b.u,True)
    __radd__=__add__
    def __neg__(a):return I(-a.u,-a.l,True)
    def __sub__(a,b):return a+-b if isinstance(b,I) else a+(-b)
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if not isinstance(b,I):
            return I(a.l*b,a.u*b,True) if b>=0 else I(a.u*b,a.l*b,True)
        z=[a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u]
        return I(min(z)//S,-(-max(z)//S),True)
    __rmul__=__mul__
    def __truediv__(a,b):
        if not isinstance(b,I):
            if b<0:return -a/(-b)
            assert b>0
            return I(a.l//b,-(-a.u//b),True)
        assert b.l>0,(a.l,a.u,b.l,b.u)
        z=[(a.l*S,b.l),(a.l*S,b.u),(a.u*S,b.l),(a.u*S,b.u)]
        return I(min(x//y for x,y in z),max(-(-x//y) for x,y in z),True)
    def __pow__(a,n):
        if n<0:return I(1)/(a**(-n))
        if n==0:return I(1)
        # Monotone nonnegative intervals; general multiplication remains safe.
        if a.l>=0:
            den=S**(n-1)
            return I(a.l**n//den,-(-a.u**n//den),True)
        if a.u<=0:
            v=(-a)**n
            return -v if n%2 else v
        if n%2:
            den=S**(n-1)
            return I(a.l**n//den,-(-a.u**n//den),True)
        den=S**(n-1)
        return I(0,-(-max(-a.l,a.u)**n//den),True)
    def absmax(a):return max(abs(a.l),abs(a.u))
    def __repr__(a):return f'[{a.l/S:.9g},{a.u/S:.9g}]'

# 2 atanh(z), 0<=z<=1/3; 40 terms and tail <2^-120.
def logunit(z):
    z2=z*z; power=z; out=I(0)
    for j in range(40):
        out+=power/(2*j+1);power=power*z2
    return 2*out+I(0,1,True)
LN2=logunit(I.rat(1,3))
@lru_cache(maxsize=200000)
def logpoint(v):
    assert v>0
    k=v.bit_length()-1-B;base=1<<(v.bit_length()-1)
    return logunit(I.rat(v-base,v+base))+k*LN2

def log(a):
    assert a.l>0
    return I(logpoint(a.l).l,logpoint(a.u).u,True)

def signatures(H):
    for h in range(3,H+1):
        for h1 in range(1,h-1):
            for h2 in range(h1,h-h1):
                h3=h-h1-h2
                if h3<h2:continue
                hs=(h1,h2,h3)
                for ss in product(*(range(-v+2,v+1,2) for v in hs)):
                    if h1==h2 and ss[0]>ss[1] or h2==h3 and ss[1]>ss[2]:continue
                    m=tuple(sum(ss)-2*s for s in ss)
                    pairs=[]
                    for i,j in combinations(range(3),2):
                        hR=hs[i]+hs[j];d=ss[i]-ss[j]
                        pairs.append((hR,tuple(sorted(((hR+d)//2,(hR-d)//2)))))
                    triples=[(h,tuple(sorted((h+a*v)//2 for v in m))) for a in (1,-1)]
                    assert all(1<=k<hh for hh,ks in pairs+triples for k in ks)
                    # K=2 sum pair - sum triple pair merges + sum triple merges
                    terms={}
                    def add(sig,coef):
                        hh,ks=sig;ks=tuple(sorted(ks));ks=min(ks,tuple(sorted(hh-k for k in ks))) if False else ks
                        key=(hh,ks);terms[key]=terms.get(key,0)+coef
                    for sig in pairs:add(sig,2)
                    for hh,ks in triples:
                        add((hh,ks),1)
                        for i,j in combinations(range(3),2):add((hh,(ks[i],ks[j])),-1)
                    yield (hs,ss),tuple(sorted((sig,c) for sig,c in terms.items() if c))

def falling(k,j):
    z=1
    for a in range(j):z*=k-a
    return z

def monomial(h,k,p,q,j):
    ans=I(0)
    for a in range(j+1):
        b=j-a
        if a>k or b>h-k:continue
        coef=comb(j,a)*falling(k,a)*falling(h-k,b)*(-1)**b*(1<<h)
        ans+=coef*(p**(k-a))*(q**(h-k-b))
    return ans

@lru_cache(maxsize=300000)
def N_direct(sig,l,u):
    h,ks=sig;p=I(l,u,True);q=1-p;t=p*q
    r=p/q;k0=min(ks);ds=[k-k0 for k in ks]
    rr=[r**d for d in ds];P=sum(rr,I(0));P=I(max(P.l,S),P.u,True)
    lp=log(P);lr=log(r)
    ans=I(0)
    for k,d in zip(ks,ds):
        ans-=t*monomial(h,k,p,q,2)*(lp-d*lr)
    a=monomial(h,k0,p,q,0)
    for i,j in combinations(range(len(ks)),2):
        d=ks[i]-ks[j]
        if d:ans+=d*d*a*rr[i]*rr[j]/(t*P)
    return ans

# G'', G''', G'''' using x log x derivatives; near the centre all masses are bounded away from zero.
def g_derivs(xs,order):
    x,x1,x2=xs[:3];ln=log(x)+1
    d2=x2*ln+(x1**2)/x
    if order==0:return d2,I(0),I(0)
    x3=xs[3]
    d3=x3*ln+3*x1*x2/x-(x1**3)/(x**2)
    if order==1:return d2,d3,I(0)
    x4=xs[4]
    d4=x4*ln+4*x1*x3/x+3*(x2**2)/x-6*(x1**2)*x2/(x**2)+2*(x1**4)/(x**3)
    return d2,d3,d4
@lru_cache(maxsize=200000)
def N_derivative(sig,l,u,order):
    h,ks=sig;p=I(l,u,True);q=1-p;t=p*q;tp=q-p
    rows=[[monomial(h,k,p,q,j) for j in range(order+3)] for k in ks]
    total=[sum(col,I(0)) for col in zip(*rows)]
    ds=g_derivs(total,order)
    for row in rows:
        zs=g_derivs(row,order);ds=tuple(a-b for a,b in zip(ds,zs))
    if order==1:return -tp*ds[0]-t*ds[1]
    if order==2:return 2*ds[0]-2*tp*ds[1]-t*ds[2]
    return -t*ds[0]

def K(terms,l,u,order=0):
    if order==0:return sum((c*N_direct(sig,l,u) for sig,c in terms),I(0))
    return sum((c*N_derivative(sig,l,u,order) for sig,c in terms),I(0))

def certify(H):
    # Endpoint p<=2^-34: analytic uniform |K(p)|<3 (H<=12).
    assert H<=12
    p0=S>>34;mid=S//2
    # Verify K(center)>3 for each shape and deduplicate signatures.
    shapes=list(signatures(H));by={t:s for s,t in shapes};shapes=list((s,t) for t,s in by.items())
    print('H',H,'distinct signatures',len(shapes),flush=True)
    counts=[0,0,0]; maxnodes=0;worst=10**100
    # For each shape, recursively certify direct inequality. Near centre use K''<0,
    # or K'>=0 (K increasing), certified on a connected terminal interval.
    for idx,(shape,terms) in enumerate(shapes):
        center=K(terms,mid,mid);assert center.l>3*S,(shape,center)
        # Choose central interval, verifying K''<0 on each subinterval;
        # fallback to half width if needed. Symmetry gives K'(1/2)=0.
        width=S>>7
        while True:
            lo=mid-width;stack=[(lo,mid)];ok=True;nn=0
            while stack:
                a,b=stack.pop();nn+=1
                z=K(terms,a,b,2)
                if z.u<0:continue
                if b-a<=width//256:
                    ok=False;break
                m=(a+b)//2;stack.extend([(a,m),(m,b)])
            if ok:counts[0]+=nn;break
            width//=2
            assert width>=S>>18,(shape,'central failure')
        # Adaptive direct / midpoint + derivative bound (when p>=1/4).
        stack=[(p0,mid-width)];nodes=0
        while stack:
            a,b=stack.pop();nodes+=1
            z=K(terms,a,b)
            if z.u<center.l:counts[1]+=1;continue
            if a>=S//4:
                m=(a+b)//2;zm=K(terms,m,m);zd=K(terms,a,b,1)
                if zm.u+(-(-zd.absmax()*max(m-a,b-m)//S))<center.l:
                    counts[2]+=1;continue
            assert b-a>S>>50,(shape,'interval failure',I(a,b,True),z,center)
            m=(a+b)//2;stack.extend([(a,m),(m,b)])
        maxnodes=max(maxnodes,nodes)
        if idx%20==0 or idx+1==len(shapes):
            print('progress',idx+1,'/',len(shapes),'counts',counts,'maxnodes',maxnodes,flush=True)
    print('PASS',H,len(shapes),counts,'maxnodes',maxnodes,flush=True)
if __name__=='__main__':certify(int(sys.argv[1]) if len(sys.argv)>1 else 8)
