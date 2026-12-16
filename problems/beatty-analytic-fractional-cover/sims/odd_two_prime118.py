#!/usr/bin/env python3
"""Exact all-residue phase cutoff for frequencies supported on two odd primes.
Uses balanced congruent margins and real transportation cut inequalities.
All arithmetic Fraction; no numerical optimization or third-party dependency.
Complexity polynomial in the numerical frequency, not in its bit length.
"""
from fractions import Fraction as F
from itertools import product
from math import gcd, floor, ceil
import argparse


def d(x):
    z=x-floor(x)
    return min(z,1-z)


def dev_uniform(n,a):
    return F(a*(n-a),2*n)


def dev_constant(n,a,r):
    return min(a,r)-F(a*r,n)


def lines(p,q,b,k):
    """All affine cut ratios in U for total T=U-1/2+k."""
    r=(k+(p-1)//2)%p if b%p==0 else None
    s=(k+(q-1)//2)%q if b%q==0 else None
    # Linear-fractional in a/c on each constant-margin piece, so endpoints
    # suffice. For uniform margins the corresponding axis is enumerated.
    aa=range(p+1) if r is None else sorted({0,r,p})
    cc=range(q+1) if s is None else sorted({0,q-s,q})
    out={}
    for a in aa:
        ra=dev_uniform(p,a) if r is None else dev_constant(p,a,r)
        for c in cc:
            W=a*q+c*p-2*a*c
            if not W:continue
            cb=dev_uniform(q,c) if s is None else dev_constant(q,c,q-s)
            z=(F(a,p)-F(c,q))/W
            w=(F(k)-F(1,2))*z+(ra+cb)/W
            out[z]=max(out.get(z,w),w)
    return sorted(out.items())


def k_range(p,q,g):
    n=p*q
    return range(-(n-1)//2-g,(n+1)//2+1)


def base_direct(p,q,b,U):
    g=gcd(b,p*q);U=U%g
    return min(max(a*U+c for a,c in lines(p,q,b,k)) for k in k_range(p,q,g))


def append_segment(out,l,r,a,c):
    if l>=r:return
    if out and out[-1][1]==l and out[-1][2:]==(a,c):
        out[-1]=(out[-1][0],r,a,c)
    else:out.append((l,r,a,c))


def upper_envelope(ls,lo,hi):
    """Maximum of lines sorted by increasing distinct slope."""
    stack=[] # (start, slope, intercept); None is -infinity.
    for a,c in ls:
        start=None
        while stack:
            z,u,v=stack[-1]
            assert a>u
            start=(v-c)/(a-u)
            if z is None or start>z:break
            stack.pop()
        if not stack:start=None
        stack.append((start,a,c))
    out=[]
    for i,(l,a,c) in enumerate(stack):
        r=stack[i+1][0] if i+1<len(stack) else hi
        append_segment(out,lo if l is None else max(l,lo),min(r,hi),a,c)
    assert out[0][0]==lo and out[-1][1]==hi
    return out


def merge(f,g,choose_max):
    """Exact min/max of two continuous piecewise-affine functions."""
    out=[]; i=j=0
    assert f[0][0]==g[0][0] and f[-1][1]==g[-1][1]
    while i<len(f) and j<len(g):
        l1,r1,a,c=f[i];l2,r2,b,e=g[j]
        l=max(l1,l2);r=min(r1,r2)
        if l<r:
            cuts=[l,r]
            if a!=b:
                x=(e-c)/(a-b)
                if l<x<r:cuts=[l,x,r]
            for s,t in zip(cuts,cuts[1:]):
                x=(s+t)/2
                use_f=(a*x+c>=b*x+e) if choose_max else (a*x+c<=b*x+e)
                append_segment(out,s,t,a if use_f else b,c if use_f else e)
        if r1<=r2:i+=1
        if r2<=r1:j+=1
    assert out[0][0]==f[0][0] and out[-1][1]==f[-1][1]
    return out


def reduce_merge(fs,choose_max):
    while len(fs)>1:
        fs=[merge(fs[i],fs[i+1],choose_max) if i+1<len(fs) else fs[i]
            for i in range(0,len(fs),2)]
    return fs[0]


def base_envelope(p,q,b):
    g=gcd(b,p*q)
    if g==1:
        # Closed unit law proved by cuts, used as an acceleration.
        z=F(1,2*p); w=F(1,p*q)
        return [(F(0),F(1,2),-w,z),(F(1,2),F(1),w,z-w)]
    fs=[upper_envelope(lines(p,q,b,k),F(0),F(g)) for k in k_range(p,q,g)]
    return reduce_merge(fs,False)


def value(f,x):
    for l,r,a,c in f:
        if l<=x<=r:return a*x+c
    raise ValueError(x)


def shifted_piece(f,offset,h):
    out=[]
    for l,r,a,c in f:
        L=max(l,offset);R=min(r,offset+h)
        append_segment(out,L-offset,R-offset,a,c+a*offset)
    assert out[0][0]==0 and out[-1][1]==h
    return out


def cutoff(p,q,r,b):
    """Q(p*q*r,b), exact sharp closed missed-box cutoff."""
    assert 3<=p<q and r>=1
    z=r
    for a in (p,q):
        while z%a==0:z//=a
    assert z==1
    g=gcd(b,p*q);L=r//gcd(r,b//g);h=F(g,L)
    if g==1:return F(p-1,2*p)+F(1,2*p*q*L)
    f=base_envelope(p,q,b)
    total=reduce_merge([shifted_piece(f,i*h,h) for i in range(L)],True)
    t=min(min(a*l+c,a*r+c) for l,r,a,c in total)
    return F(1,2)-t


def brute_base(p,q,b,U):
    """Independent exact enumeration of *all* legal integer margin lifts.
    Intended only for p=3,q=5; does not use balance/majorization or envelopes.
    """
    S=2*p*q*U.denominator
    def choices(n,other):
        a=[]
        for i in range(n):
            v=F(U,n)+F(other*b*i,n)-F(1,2)
            f=int((v%1)*S)
            assert (v%1)*S==f
            k0=ceil((F(-other*S,2)-f)/S)
            k1=floor((F(other*S,2)-f)/S)
            a.append([f+k*S for k in range(k0,k1+1)])
        return a
    def groups(n,other,reverse):
        out={}
        for z in product(*choices(n,other)):
            total=sum(z); pref=[0]
            for x in sorted(z,reverse=reverse):pref.append(pref[-1]+x)
            out.setdefault(total,set()).add(tuple(pref))
        return out
    R=groups(p,q,True);C=groups(q,p,False)
    cuts=[(a,c,a*q+c*p-2*a*c) for a in range(p+1) for c in range(q+1)
          if a*q+c*p-2*a*c]
    bestN,bestD=1,2
    for T,rows in R.items():
        for row in rows:
            for col in C.get(T,()):
                N,D=0,1
                for a,c,W in cuts:
                    nn=row[a]-col[c];dd=S*W
                    if nn*D>N*dd:N,D=nn,dd
                    if N*bestD>=bestN*D:break
                else:
                    if N*bestD<bestN*D:bestN,bestD=N,D
    return F(bestN,bestD)


def verify():
    count=0
    for b in (1,3,5,0):
        g=gcd(b,15)
        f=base_envelope(3,5,b)
        for U in (F(0),F(1,8),F(g,3),F(g,2),F(7*g,8)):
            a=value(f,U);z=brute_base(3,5,b,U)
            assert a==z,(b,U,a,z)
            count+=1
    print('independent exact all-margin checks:',count,flush=True)
    count=0
    primes=[3,5,7,11,13,17,19,23,29,31]
    for i,p in enumerate(primes):
        for q in primes[i+1:]:
            for U in (F(0),F(1,7),F(1,4),F(1,2),F(3,4),F(6,7),F(1)):
                # preferred totals at 0<=U<=1 attain the column bound.
                a=max(s*U+c for s,c in lines(p,q,1,0))
                z=F(1,2*p)-d(U)/ (p*q)
                assert a==z,(p,q,U,a,z)
                count+=1
    print('unit closed-law cut checks:',count,flush=True)
    count=0
    for p,q in ((3,5),(3,7),(5,7),(5,11),(7,11)):
        for b in (1,p,q,0):
            g=gcd(b,p*q); f=base_envelope(p,q,b)
            for i in range(17):
                U=F(i*g,17)
                a=value(f,U);z=base_direct(p,q,b,U)
                assert a==z,(p,q,b,U,a,z)
                count+=1
    print('envelope vs direct exact cuts:',count,flush=True)
    for p,q in ((3,5),(3,7),(5,7)):
        for r in (1,p,q,p*q,p*p):
            bvals=(1,p,q,p*q,0)
            print('m',p*q*r, 'Q',[(b,str(cutoff(p,q,r,b))) for b in bvals],flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--verify',action='store_true')
    ap.add_argument('--p',type=int,default=3);ap.add_argument('--q',type=int,default=5)
    ap.add_argument('--r',type=int,default=1);ap.add_argument('--b',type=int,default=1)
    a=ap.parse_args()
    if a.verify:verify()
    else:
        Q=cutoff(a.p,a.q,a.r,a.b)
        print('Q =',Q,'alpha_* =',1/Q)
