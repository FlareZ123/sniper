#!/usr/bin/env python3
"""Exact degree-8/9 squared-variable hyperbolicity and finite prism check.

Dependencies: sympy, numpy. All arithmetic affecting a certificate is integer
or rational (numpy object arrays). No floating-point root tests.
"""
from fractions import Fraction as Fr
from math import comb, gcd, lcm, prod
import itertools
import numpy as np
import sympy as sp

x, X, R, U, V, s, b, c, ell = sp.symbols("x X R U V s b c ell")

def depressed(q):
    Q = q+1
    if q == 8:
        return (-7*R/12-14*X**2/27,
                -19*R*X/54+U/9-64*X**3/729,
                7*R**2/2880-37*R*X**2/1620+29*U*X/540-V/240+35*X**4/2187)
    assert q == 9
    return (-21*R/20-129*X**2/200,
            -3*R*X/5+U/3-X**3/10,
            7*R**2/320-3*R*X**2/8000+91*U*X/600-3*V/80+4641*X**4/160000)

def check_symbol(q):
    Q=q+1
    S=[-X, R-X**2/Q, -X**3/Q**2+3*X*R/Q+U,
       -X**4/Q**3+6*X**2*R/Q**2+4*X*U/Q+V]
    L=[sp.bernoulli(2*j)/(2*j*sp.factorial(2*j))*S[j-1]
       for j in range(1,5)]
    E=[sp.Integer(1)]
    for k in range(1,5):
        E.append(sp.expand(sum(j*L[j-1]*E[k-j] for j in range(1,k+1))/k))
    F=sum(prod(range(q-2*k+1,q+1))*E[k]*x**(4-k) for k in range(5))
    a=sp.Poly(F,x).all_coeffs()[1]
    p,h,j=depressed(q)
    assert sp.expand(F.subs(x,x-a/4)-x**4-p*x**2-h*x-j)==0

def disc_poly(q,sgn,endpoint=None):
    """Integer-scaled discriminant, with X,s,b nonnegative, s signed."""
    Q=q+1
    st=sgn*s
    rr=b*b+Q*s*s
    uu=3*st*b*b+2*Q*st**3-c*b**3
    if endpoint==0:
        l=c*c
    elif endpoint==1:
        l=(1+c*c)/2
    else:
        l=ell
    vv=l*b**4-4*st*c*b**3+6*st*st*b*b+3*Q*s**4
    p,h,j=[sp.expand(z.subs({R:rr,U:uu,V:vv},simultaneous=True))
           for z in depressed(q)]
    D=sp.expand(256*j**3-128*p*p*j*j+144*p*h*h*j-27*h**4+16*p**4*j-4*p**3*h*h)
    variables=(X,s,b,c) if endpoint is not None else (X,s,b,c,ell)
    return sp.Poly(D,*variables).clear_denoms()[1]

def bern_from_terms(terms,fixed,lo,hi):
    """Set one of X,s,b=1; other two in [0,1]; c in [lo,hi].
    Return a common positive integer multiple of tensor Bernstein coeffs."""
    free=[j for j in range(3) if j!=fixed]
    dct={}
    for mon,co in terms:
        i,j=(mon[k] for k in free); h=mon[3]
        for k in range(h+1):
            e=(i,j,k)
            dct[e]=dct.get(e,0)+Fr(co)*comb(h,k)*(hi-lo)**k*lo**(h-k)
    ns=tuple(max(e[k] for e in dct) for k in range(3))
    scales=[lcm(*(comb(n,j) for j in range(n+1))) for n in ns]
    den=lcm(*(z.denominator for z in dct.values()))
    arr=np.zeros(tuple(n+1 for n in ns),dtype=object)
    for e,co in dct.items():
        arr[e]=int(co*den)
    for axis,n in enumerate(ns):
        a=np.moveaxis(arr,axis,0)
        dst=np.empty_like(a)
        for i in range(n+1):
            dst[i]=sum(a[j]*comb(i,j)*(scales[axis]//comb(n,j))
                       for j in range(i+1))
        arr=np.moveaxis(dst,0,axis)
    return arr

def split_bern(a,ax):
    """Exact midpoint de Casteljau; common positive scale 2^degree."""
    src=np.moveaxis(a,ax,0)
    n=src.shape[0]-1
    left=np.empty_like(src); right=np.empty_like(src)
    left[0]=src[0]*2**n; right[n]=src[n]*2**n
    for j in range(1,n+1):
        src=src[:-1]+src[1:]
        left[j]=src[0]*2**(n-j);right[n-j]=src[-1]*2**(n-j)
    return np.moveaxis(left,0,ax),np.moveaxis(right,0,ax)

def cert(a,cap=100000,depthmax=32):
    stack=[(a,(0,0,0))]; leaves=nodes=depth=0
    while stack:
        b,d=stack.pop()
        nodes+=1
        if nodes>cap:
            return False,nodes,leaves,depth
        if min(b.flat)>0:
            leaves+=1;depth=max(depth,sum(d));continue
        corners=[b[tuple(0 if i==0 else b.shape[k]-1 for k,i in enumerate(inds))]
                 for inds in itertools.product((0,1),repeat=3)]
        if min(corners)<=0 or sum(d)>depthmax:
            return False,nodes,leaves,depth
        ax=min(range(3),key=lambda j:d[j])
        l,r=split_bern(b,ax)
        dd=tuple(d[j]+(j==ax) for j in range(3))
        stack.extend([(l,dd),(r,dd)])
    return True,nodes,leaves,depth

def lower_const(cmin):
    """Rational unit-circle lower bound on normalized fourth moment."""
    if cmin<Fr(3,4):
        return Fr(0)
    def pair(j):
        z=Fr(j,1000)
        return (1-z*z)/(1+z*z), 2*z/(1+z*z)
    lo,hi=0,414
    if sum(a**3 for a in pair(hi))>cmin:
        return Fr(0)
    while lo<hi:
        mid=(lo+hi)//2
        if sum(a**3 for a in pair(mid))<=cmin:
            hi=mid
        else:
            lo=mid+1
    a,b0=pair(lo)
    assert a>=b0>=0 and a*a+b0*b0==1 and a**3+b0**3<=cmin
    return a**4

def const_terms(GD,value):
    terms={}
    for mon,co in GD.terms():
        e=mon[:4]
        terms[e]=terms.get(e,0)+Fr(int(co))*value**mon[4]
    return list(terms.items())

def check_adaptive(D,G,lo,hi,depth=0):
    z=cert(bern_from_terms(D.terms(),2,lo,hi))
    if z[0]:
        return [(lo,hi,"c2",z)]
    L=lower_const(lo)
    if L:
        z=cert(bern_from_terms(const_terms(G,L),2,lo,hi))
        if z[0]:
            return [(lo,hi,L,z)]
    assert depth<12,(lo,hi,L,z)
    mid=(lo+hi)/2
    return check_adaptive(D,G,lo,mid,depth+1)+check_adaptive(D,G,mid,hi,depth+1)

def check_discriminants(q):
    calls=leaves=nodes=maxdep=0
    refined=[]
    for end in (0,1):
        for sg in (1,-1):
            D=disc_poly(q,sg,end)
            for fixed in range(3):
                if end==0 and sg==-1 and fixed==2:
                    a=cert(bern_from_terms(D.terms(),2,Fr(-1),Fr(13,16)))
                    assert a[0]
                    refined=check_adaptive(D,disc_poly(q,sg),Fr(13,16),Fr(1))
                    ars=[a]+[z for _,_,_,z in refined]
                else:
                    a=cert(bern_from_terms(D.terms(),fixed,Fr(-1),Fr(1)))
                    assert a[0]
                    ars=[a]
                for a in ars:
                    calls+=1;nodes+=a[1];leaves+=a[2];maxdep=max(maxdep,a[3])
    return calls,nodes,leaves,maxdep,len(refined),sum(v!="c2" for _,_,v,_ in refined)

def partitions(n,top):
    if n==0:
        yield ()
    else:
        for j in range(min(n,top),0,-1):
            for tail in partitions(n-j,j):
                yield (j,)+tail

def e_dp(k,aa,q,m):
    """Direct bounded-composition coefficient; independent of moving differences."""
    z=k*m
    dp=[0]*(z+1);dp[0]=1
    for a in (*aa,*([k]*(q+1))):
        cap=a*m
        run=0
        nxt=[0]*(z+1)
        for j in range(z+1):
            run+=dp[j]
            if j>cap:
                run-=dp[j-cap-1]
            nxt[j]=run
        dp=nxt
    return dp[-1]

def numerator(k,aa,q):
    d=len(aa)+q; n=d+1
    E=[e_dp(k,aa,q,m) for m in range(d+1)]
    H=[sum((-1)**j*comb(n,j)*E[i-j] for j in range(i+1)) for i in range(d+1)]
    while len(H)>1 and H[-1]==0:
        H.pop()
    assert H[0]==1 and min(H)>=0
    return H

def trim(a):
    while a and a[-1]==0:
        a.pop()
    return a

def primitive(a):
    g=0
    for z in a:
        g=gcd(g,z)
    return [v//g for v in a] if g>1 else a

def neg_rem(a,b):
    """Negative rational remainder up to positive scaling."""
    a=a[:];sg=1 if b[-1]>0 else -1
    lc=abs(b[-1])
    while len(a)>=len(b):
        k=len(a)-len(b); c=sg*a[-1]
        a=[lc*v for v in a]
        for j,v in enumerate(b):
            a[k+j]-=c*v
        trim(a)
        a=primitive(a)
    return [-v for v in a]

def verify_sturm(H):
    if len(H)==1:
        return True
    p=primitive(H);q=primitive([i*H[i] for i in range(1,len(H))])
    S=[p,q]
    while len(q)>1:
        r=neg_rem(p,q)
        if not r:
            return False
        p,q=q,r;S.append(q)
    def variations(seq):
        signs=[1 if a>0 else -1 for a in seq if a]
        return sum(a!=b for a,b in zip(signs,signs[1:]))
    return variations([p[-1]*(-1)**(len(p)-1) for p in S])-variations([p[0] for p in S])==len(H)-1

def verify_profiles(q):
    counts=degrees=0
    for k in range(1,2*(q+1)):
        for C in range(k+1):
            if 2*k-C>=2*(q+1):
                continue
            for aa in partitions(C,k-1):
                H=numerator(k,aa,q)
                assert verify_sturm(H),(q,k,aa,H)
                counts+=1;degrees+=len(H)-1
    return counts,degrees

if __name__=="__main__":
    for q in (8,9):
        check_symbol(q)
        d=check_discriminants(q)
        print("q",q,"certificate calls/nodes/leaves/depth/refined/stronger",d,flush=True)
        assert d=={8:(41,1623,832,17,29,26),9:(40,1222,631,11,28,25)}[q]
        p=verify_profiles(q)
        print("q",q,"profiles/total degree",p,flush=True)
        assert p=={8:(2616,32488),9:(4701,65335)}[q]
