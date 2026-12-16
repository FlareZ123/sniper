#!/usr/bin/env python3
"""Exact interval plus binary-series exclusion; no finite-field covering input."""
from collections import Counter
M,A=1089,241
N=800
MASK=(1<<N)-1

def terms(y,z,i,j):
    w=121-y-z
    x=[(0,-241,-1),(0,0,-1),(0,1210,1),(0,969,1),(-241,-482,1),(-241,969,-1),(-1451,-1451,1),(-1451,-482,-1)]
    def arm(w,i):
        u=-A if i else -M-w-A
        s=1 if i else -1
        return [(0,0,s),(u,u,-s)]
    def leaf(s,w):
        return s+[(m-M-w,e-M-w,-c) for m,e,c in s]
    t=Counter()
    for mx,ex,cx in leaf(x,w):
      for my,ey,cy in leaf(arm(y,i),121):
       for mz,ez,cz in arm(z,j):
        e=ex+ey+ez;c=cx*cy*cz
        ds=[2*M-1+mx,2*M-1+my,4*M-3+mx+my+mz]
        for k,d in enumerate(ds):
            assert d
            if d<0: e-=d;c=-c;ds[k]=-d
        t[e,tuple(sorted(ds))]+=c
    return {k:v for k,v in t.items() if v}

def norm(t):
    v=min(e for e,ds in t);q=0
    for (e,ds),c in t.items():
        if c%2==0 or e-v>=N:continue
        r=1<<(e-v)
        for d in ds:
            while d<N:
                r=(r^(r<<d))&MASK;d*=2
        q^=r
    assert q&1
    return v,q

def coeff(y,z):
    x=[norm(terms(y,z,i,j)) for i,j in [(0,0),(1,0),(0,1),(1,1)]]
    assert [v for v,q in x]==[-4352,-4473+y,-4110+y+z,-3869]
    return [q for v,q in x]

def decode(target,base,w,L,n=None):
    if n is None:n=w+A
    mask=(1<<n)-1
    target&=mask;base&=mask
    es=[]
    while base!=target:
        t=base^target;e=(t&-t).bit_length()-1
        assert e>0
        if e<=w:return 'low',es+[e]
        es.append(e)
        if sum(es)>L:return 'over',es
        base=(base^(base<<e))&mask
    if sum(es)!=L:return 'mass',es
    if w+121 not in es:return 'missing',es
    return 'candidate',es

from bisect import bisect_left,bisect_right
from collections import Counter
from functools import lru_cache
import argparse,time,json
SCALE=1<<80;ONE=(SCALE,SCALE)
def ceildiv(x,y):return -((-x)//y)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    p=[x*y for x in a for y in b];return min(p)//SCALE,ceildiv(max(p),SCALE)
def div(a,b):
    assert b[0]>0 or b[1]<0
    return min(SCALE*x//y for x in a for y in b),max(ceildiv(SCALE*x,y) for x in a for y in b)
def abshi(a):return max(abs(a[0]),abs(a[1]))
def abslo(a):return 0 if a[0]<=0<=a[1] else min(abs(a[0]),abs(a[1]))
def prep():
    l,h=SCALE,2*SCALE;target=2*SCALE**M
    while h-l>1:
        t=(l+h)//2
        if t**M<=target:l=t
        else:h=t
    assert l**M<=target<h**M
    p={0:ONE}
    for i in range(1,6001):p[i]=mul(p[i-1],(l,h))
    for i in range(1,6001):p[-i]=div(ONE,p[i])
    inv={i:div(ONE,sub(ONE,p[i])) for i in range(1,6001)}
    return p,inv

def realcoef(ts,p,inv):
    a=(0,0)
    for (e,ds),c in ts.items():
        x=p[e]
        for d in ds:x=mul(x,inv[d])
        x=(min(c*x[0],c*x[1]),max(c*x[0],c*x[1]))
        a=add(a,x)
    return a

def ranges(p):
    out={}
    for w in range(1,120):
        base=div(sub(p[M+w+A],ONE),sub(p[A],ONE))
        ratios={s:div(sub(ONE,p[-w-s]),sub(p[M-s],ONE)) for s in range(1,A)}
        assert all(0<a<=b<SCALE for a,b in ratios.values())
        h=mul(base,ratios[121]);ss=[i for i in range(1,A) if i!=121]
        rs=[ratios[s] for s in ss];low=[x[0] for x in rs];high=[x[1] for x in rs]
        assert low==sorted(low) and high==sorted(high)
        bounds={1:h[1]};x=h
        for k in range(2,7):x=mul(x,rs[-(k-1)]);bounds[k]=x[1]
        out[w]=(ss,rs,low,high,h,bounds)
    return out

def feasible(w,remaining,start):
    # all exponents start..w+240, mandatory w+121 if not passed
    m=w+121
    if start<=m:remaining-=m
    return remaining>=0 and ((DPS[w][min(start,w+241)]>>remaining)&1)

DPS={}
for w in range(1,120):
    d={w+241:1}
    for e in range(w+240,w,-1):d[e]=d[e+1] if e==w+121 else d[e+1]|(d[e+1]<<e)
    DPS[w]=d


# If a+B*t+(C+D*t)*u=0 and |u|<=bound, then the candidate absolute value of t must
# meet the interval obtained from |a+B*t|<=bound*(|C|+|D|*T_k).
def candidates(w,cs,bound,data,kset):
    a,b,c,d=cs;ss,rs,low,high,h,bounds=data[w]
    for k in kset:
        B=neg(b) if k%2 else b
        E=ceildiv(bound*(abshi(c)+ceildiv(abshi(d)*bounds[k],SCALE)),SCALE)
        if abslo(B)==0:
            if abslo(a)>E+ceildiv(abshi(B)*bounds[k],SCALE):continue
            lo,hi=0,bounds[k]
        else:
            lo,hi=div((-E-a[1],E-a[0]),B)
            lo=max(0,lo);hi=min(bounds[k],hi)
        if lo>hi:continue
        if k==1:
            if h[0]<=hi and h[1]>=lo:yield (121,)
        elif k==2:
            l,u=div((lo,hi),h)
            for i in range(bisect_left(high,l),bisect_right(low,u)):yield (121,ss[i])
        elif k==3:
            for i,r in enumerate(rs):
                l,u=div((lo,hi),mul(h,r))
                for j in range(bisect_left(high,l,i+1),bisect_right(low,u,i+1)):
                    yield (121,ss[i],ss[j])

# Compute a sum of two unit Laurent series with known absolute precision:
# q bits modulo T^N, and v gives the valuation. Returns normalized
# unit and number of remaining known coefficients; zero result means v>=base+N.
def add_series(v1,q1,v2,q2):
    v=min(v1,v2)
    q=((q1<<(v1-v))^(q2<<(v2-v)))&MASK
    if q==0:return v+N,0,0
    e=(q&-q).bit_length()-1
    return v+e,q>>e,N-e

def prod(q,exps):
    for e in exps:q=(q^(q<<e))&MASK
    return q

def recover(y,z,side,S,us):
    w,ww=(y,z) if side==0 else (z,y)
    a,b,c,d=us
    va,vb,vc,vd=-4352,-4473+y,-4110+y+z,-3869
    if side==1:b,c=c,b;vb,vc=vc,vb
    es=[w+s for s in S];L=sum(es)
    vn,qn,pn=add_series(va,prod(a,[A]),vb-L,prod(b,es))
    vden,qd,pd=add_series(vc,prod(c,[A]),vd-L,prod(d,es))
    # The short numerator cannot vanish under the mandatory weight/sum
    # conditions. For side z, screen its necessary mass bound first.
    if qn==0:raise AssertionError(('numerator precision',y,z,side,S))
    Llong=vden-vn
    upper=(844 if side==0 else 481-y)
    if Llong>upper:return 'large-sum'
    if Llong<121+ww:return 'small-sum'
    if not qd:raise AssertionError(('denominator precision',y,z,side,S))
    if not feasible(ww,Llong,ww+1):return 'sum-infeasible'
    n=ww+A
    assert min(pn,pd)>=n
    target=prod(qn,[A]);res,es2=decode(target,qd,ww,Llong)
    if res!='candidate':return res
    if len(es2)<(3 if side==0 else 4):return 'other-short'
    raise AssertionError(('unexcluded',y,z,side,S,es2,Llong))

def check(lo,hi):
    p,inv=prep();r=ranges(p);ct=Counter();worst=(0,None);start=time.time()
    for y in range(lo,hi+1):
      for z in range(1,121-y):
        ts=[terms(y,z,i,j) for i,j in [(0,0),(1,0),(0,1),(1,1)]]
        a,b,c,d=[realcoef(t,p,inv) for t in ts]
        ty,tz=r[y][-1][4],r[z][-1][4]
        rhs=ceildiv(abshi(b)*ty,SCALE)+ceildiv(abshi(c)*tz,SCALE)+ceildiv(abshi(d)*ty*tz,SCALE*SCALE)
        assert a[1]<0 and rhs<abslo(a)
        worst=max(worst,(ceildiv(rhs*10**6,abslo(a)),(y,z)),key=lambda t:t[0])
        us=coeff(y,z)
        # Large mass bounds, checked independently of real filter.
        assert decode(us[1]^(us[1]<<A),us[3],z,604-y)[0]!='candidate'
        assert decode(us[2]^(us[2]<<A),us[3],y,241-y-z)[0]!='candidate'
        for side,w,ww,cs,ks,other_min in [(0,y,z,(a,b,c,d),(1,2,3),3),(1,z,y,(a,c,b,d),(3,),4)]:
            for S in candidates(w,cs,r[ww][-1][other_min],r,ks):
                L=sum(w+s for s in S)
                if side==1 and L<min(604-y,484+y+z):
                    why='z-low'
                elif (side==0 and L>=482-y) or (side==1 and L>=845):
                    why='large-short'
                else:
                    why=recover(y,z,side,S,us)
                ct[side,len(S),why]+=1
        ct['pairs']+=1
      if y%10==0 or y==lo:print('completed y',y,flush=True)
    print(json.dumps({'counts':[[list(k) if isinstance(k,tuple) else k,v] for k,v in sorted(ct.items(),key=lambda x:str(x[0]))],'worst':worst,'total_candidates':sum(v for k,v in ct.items() if isinstance(k,tuple))},sort_keys=True))
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--lo',type=int,default=1);p.add_argument('--hi',type=int,default=119);args=p.parse_args();check(args.lo,args.hi)
