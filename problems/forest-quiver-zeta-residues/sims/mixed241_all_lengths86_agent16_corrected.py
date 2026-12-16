#!/usr/bin/env python3
"""Exact real and 2-adic certificate for the exceptional A=241 mixed tie.

Uses integer interval endpoints (scale 2**80) and binary truncated power
series.  No floating point, external solver, or heuristic screening.
See mixed241-all-lengths-agent86.md for derivation and hypotheses.
"""
from bisect import bisect_left, bisect_right
from collections import Counter
from functools import lru_cache
import argparse,json
M=1089;A=241;U=-A;X=2*M-1;Z=-1
Q=1<<80; N=800; MASK=(1<<N)-1
ONE=(Q,Q)

def ceildiv(a,b):return -((-a)//b)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mulpos(a,b):
    assert a[0]>=0 and b[0]>=0
    return a[0]*b[0]//Q,ceildiv(a[1]*b[1],Q)
def div(a,b):
    assert b[0]>0 or b[1]<0
    return min(Q*x//y for x in a for y in b),max(ceildiv(Q*x,y) for x in a for y in b)
def abshi(a):return max(abs(a[0]),abs(a[1]))
def abslo(a):return 0 if a[0]<=0<=a[1] else min(abs(a[0]),abs(a[1]))
def upmul(a,b):return ceildiv(a*b,Q)

def prepare():
    # Certified dyadic enclosure of the unique positive root of x**M=2.
    lo,hi=Q,2*Q;target=2*Q**M
    while hi-lo>1:
        m=(lo+hi)//2
        if m**M<=target:lo=m
        else:hi=m
    assert lo**M<=target<hi**M and lo>Q
    p={0:ONE}
    for i in range(1,6001):p[i]=mulpos(p[i-1],(lo,hi))
    for i in range(1,6001):p[-i]=div(ONE,p[i])
    inv={i:div(ONE,sub(p[i],ONE)) for i in range(1,6001)}
    return (lo,hi),p,inv

# A coefficient term is c*x**e / product(1-x**d), d>0.
# All coefficients have been multiplied by the common unit (1-x**969)
# and by the two singleton-leaf denominators.
def terms(wy,wz,ay,az):
    wb=121-wy-wz;bx=-M-wb;by=-M-121;vx=U-M-121;vy=U-M-wy;vz=U-M-wz
    sx=[(0,-241,-1),(0,0,-1),(0,1210,1),(0,969,1),
        (U,-482,1),(U,969,-1),(vx,vx,1),(vx,vx+969,-1)]
    sy=[(0,0,1),(U,U,-1)] if ay else [(0,0,-1),(vy,vy,1)]
    sz=[(0,0,1),(U,U,-1)] if az else [(0,0,-1),(vz,vz,1)]
    def leaf(s,b):return s+[(m+b,e+b,-c) for m,e,c in s]
    sx=leaf(sx,bx);sy=leaf(sy,by)
    t=Counter()
    for mx,ex,cx in sx:
     for my,ey,cy in sy:
      for mz,ez,cz in sz:
       e=ex+ey+ez;c=cx*cy*cz;ds=[X+mx,X+my,2*X+Z+mx+my+mz]
       for d in ds:
        assert d!=0
        if d<0:c=-c;e-=d
       t[(e,tuple(sorted(map(abs,ds))))]+=c
    return {k:v for k,v in t.items() if v}

CHOICES=((0,0),(1,0),(0,1),(1,1))
def coefficients(wy,wz):return [terms(wy,wz,*a) for a in CHOICES]

def real_coef(ts,p,inv):
    out=(0,0)
    for (e,ds),c in ts.items():
        t=p[e]
        for d in ds:
            t=mulpos(t,inv[d])
        # Exact scalar multiplication is essential: Counter may combine
        # distinct x/y assignments into coefficients of magnitude > 1.
        t=mulpos(t,(abs(c)*Q,abs(c)*Q))
        out=add(out,neg(t) if c>0 else t)
    return out

def short_data(p):
    ans={}
    for w in range(1,120):
        # |t| = base * product_{s in S} r_s, with r_s increasing in s.
        base=div(sub(p[M+w+A],ONE),sub(p[A],ONE))
        r={s:div(sub(ONE,p[-(w+s)]),sub(p[M-s],ONE)) for s in range(1,241)}
        assert all(0<a<=b<Q for a,b in r.values())
        h=mulpos(base,r[121]);ss=[s for s in range(1,241) if s!=121]
        rr=[r[s] for s in ss];low=[v[0] for v in rr];high=[v[1] for v in rr]
        assert low==sorted(low) and high==sorted(high)
        bounds={1:h[1]};t=h
        for k in range(2,7):
            t=mulpos(t,rr[-(k-1)]);bounds[k]=t[1]
        ans[w]=(ss,rr,low,high,h,bounds)
    return ans

def candidates(w,coeff,L,data):
    # a+b*t + (c+d*t)*u=0, t=(-1)**k*|t|, |u|<=L/Q.
    a,b,c,d=coeff;s,r,low,high,h,bounds=data[w]
    for k in range(1,4):
        B=neg(b) if k%2 else b
        E=upmul(L,abshi(c)+upmul(abshi(d),bounds[k]))
        if abslo(B)==0:
            if abslo(a)>E+upmul(abshi(B),bounds[k]):continue
            lo,hi=0,bounds[k]
        else:
            lo,hi=div((-E-a[1],E-a[0]),B)
            lo=max(0,lo);hi=min(bounds[k],hi)
        if lo>hi:continue
        if k==1:
            if h[0]<=hi and h[1]>=lo:yield (121,)
        elif k==2:
            l,u=div((lo,hi),h)
            for i in range(bisect_left(high,l),bisect_right(low,u)):yield (121,s[i])
        else:
            for i,v in enumerate(r):
                l,u=div((lo,hi),mulpos(h,v))
                for j in range(bisect_left(high,l,i+1),bisect_right(low,u,i+1)):
                    yield (121,s[i],s[j])

def unit(ts):
    v=min(e for e,ds in ts);bits=0
    for (e,ds),c in ts.items():
        if c%2==0 or e-v>=N:continue
        q=1<<(e-v)
        for d in ds:
            # product of (1+x**(2**j*d)) is 1/(1+x**d) mod x**N.
            while d<N:q^=q<<d;q&=MASK;d*=2
        bits^=q
    assert bits&1, 'coefficient leading cancellation'
    return v,bits

def binmul(q,d):return (q^(q<<d))&MASK

def add_series(a,b):
    v=min(a[0],b[0]);q=((a[1]<<(a[0]-v))^(b[1]<<(b[0]-v)))&MASK
    assert q, 'cancellation exceeds certified precision'
    j=(q&-q).bit_length()-1
    return v+j,q>>j,j

def recover(wy,wz,side,s,units):
    w,ww=(wy,wz) if side==0 else (wz,wy)
    a,b,c,d=units
    if side==1:b,c=c,b
    L=sum(w+i for i in s)
    def timesU(vq):return vq[0],binmul(vq[1],241)
    def timesT(vq):
        v,q=vq
        for i in s:q=binmul(q,w+i)
        return v-L,q
    # Multiply numerator and denominator by 1+x**241 before forming -N/D.
    vn,qn,jn=add_series(timesU(a),timesT(b))
    vd,qd,jd=add_series(timesU(c),timesT(d))
    Llong=vd-vn
    if Llong<121+ww:return 'bad-val'
    n=ww+241
    assert max(jn,jd)+n<=N, 'insufficient unit precision'
    mask=(1<<n)-1
    target=binmul(qn,241)&mask;prod=qd&mask;subset=[];mass=0
    # Recover the unique possible binary subset in increasing exponent order.
    while prod!=target:
        q=prod^target;j=(q&-q).bit_length()-1
        if j<=ww:return 'bad-low'
        subset.append(j-ww);mass+=j
        if mass>Llong:return 'overmass'
        prod=(prod^(prod<<j))&mask
    if 121 not in subset:return 'no121'
    if mass!=Llong:return 'badmass'
    if len(subset)<6:return 'short'
    raise AssertionError(('unexcluded candidate',wy,wz,side,s,subset,Llong))

def run(lo,hi):
    root,p,inv=prepare();data=short_data(p);counts=Counter();dominance=0;worst=0
    for wy in range(lo,hi+1):
      for wz in range(1,121-wy):
        ts=coefficients(wy,wz)
        # The four tables jointly exercise multiplicities; some tables contain
        # only unit coefficients. Check the collision across the whole tuple.
        assert any(abs(c)>1 for t in ts for c in t.values()), ('expected x/y multiplicity collision',wy,wz)
        cs=[real_coef(t,p,inv) for t in ts]
        a,b,c,d=cs;assert a[1]<0
        ty,tz=data[wy][-1][4],data[wz][-1][4]
        rhs=upmul(abshi(b),ty)+upmul(abshi(c),tz)+upmul(upmul(abshi(d),ty),tz)
        assert 2*rhs<abslo(a), ('dominance failed',wy,wz)
        worst=max(worst,ceildiv(rhs*10**6,abslo(a)));dominance+=1
        # All coefficients are nonzero and have the stated 2-adic valuations.
        us=[unit(t) for t in ts]
        assert [v for v,q in us]==[-4352,-4473+wy,-4110+wy+wz,-3869]
        for side,w,ww,coeff in [(0,wy,wz,cs),(1,wz,wy,(a,c,b,d))]:
            for s in candidates(w,coeff,data[ww][-1][6],data):
                why=recover(wy,wz,side,s,us)
                counts[(side,len(s),why)]+=1
    print(json.dumps({'wy':[lo,hi],'pairs':dominance,'root':list(root),'scale':Q,'precision':N,
        'dominance_ratio_ceiling_per_million':worst,
        'short_candidates':sum(counts.values()),'reasons':[[list(k),v] for k,v in sorted(counts.items())]},sort_keys=True))

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--lo',type=int,default=1);ap.add_argument('--hi',type=int,default=119)
    a=ap.parse_args();assert 1<=a.lo<=a.hi<=119;run(a.lo,a.hi)
