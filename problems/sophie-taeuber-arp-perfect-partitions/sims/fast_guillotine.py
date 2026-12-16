"""Exact rational support-vector guillotine search. Shapes (a,b,c,d):
0<=u<=a,0<=v<=b,c<=u+v<=a+b-d; all four coordinate extrema attained.
Canonical under D6; area in unit triangles 2ab-c^2-d^2.
"""
from fractions import Fraction as F
from math import isqrt
from functools import lru_cache
import itertools as it
import time,sys,json

@lru_cache(None)
def canonical(S):
    arr=[]
    a,b,c,d=map(F,S)
    for _ in range(6):
        arr.extend([(a,b,c,d),(b,a,c,d)])
        a,b,c,d=b,a+b-c-d,b-c,b-d
    return min(arr)
def rotate(S):
    a,b,c,d=S;return b,a+b-c-d,b-c,b-d
def area(S):
    a,b,c,d=S;return 2*a*b-c*c-d*d

def leftarea(S,x):
    a,b,c,d=S;return 2*b*x-c*c+max(c-x,0)**2-max(x-a+d,0)**2

def split(S,x):
    a,b,c,d=map(F,S)
    low=max(0,c-x);high=min(b,a+b-d-x)
    A=(x,b-low,c-low,max(0,x-a+d))
    B=(a-x,high,max(0,c-x),max(0,high-b+d))
    return canonical(A),canonical(B)

def sqrtq(x):
    if x<0:return None
    a,b=isqrt(x.numerator),isqrt(x.denominator)
    return F(a,b) if a*a==x.numerator and b*b==x.denominator else None

@lru_cache(None)
def cuts(S,k,T):
    out=[];seen=set();O=S
    for q in range(3):
        a,b,c,d=O
        xs=sorted(set((F(0),a,c,a-d)))
        ar=[leftarea(O,x) for x in xs]
        for i,(l,r) in enumerate(zip(xs,xs[1:])):
            a0,a1=ar[i:i+2]
            if a0==a1:continue
            am=leftarea(O,(l+r)/2);C=2*(a1+a0-2*am);B=a1-a0-C
            for m in range(max(1,-((-a0)//T)),min(k-1,a1//T)+1):
                target=m*T
                if C==0:s=(target-a0)/B
                else:
                    rt=sqrtq(B*B+4*C*(target-a0))
                    if rt is None:continue
                    s=(-B+rt)/(2*C)
                    if not 0<=s<=1:s=(-B-rt)/(2*C)
                if not 0<=s<=1:continue
                x=l+s*(r-l)
                A,Bp=split(O,x)
                if area(A)!=target or area(Bp)!=(k-m)*T:raise AssertionError((O,x,m,A,Bp))
                pair=tuple(sorted((A,Bp)))
                if pair in seen:continue
                seen.add(pair)
                if m<=k-m:out.append((A,Bp,m,k-m,q,x,False))
                else:out.append((Bp,A,k-m,m,q,x,True))
        O=rotate(O)
    out.sort(key=lambda t:(t[0]==t[1],abs(t[2]-t[3])))
    return tuple(out)

class Limit(Exception):pass

def solve(r,maxcalls=300000,maxsecs=3,maxsets=100000,initial=(2,2,1,1),copies=1,regions=None,target=None):
    initial=canonical(tuple(map(F,initial)));T=area(initial)/r if target is None else target;
    if regions is None:regions=[(initial,r)]*copies
    regions=[(canonical(tuple(map(F,S))),k) for S,k in regions];
    assert all(area(S)==k*T for S,k in regions);start=time.time();count=0;bad=set();cache={};leafids={};leaflist=[];produced=0
    def id_(S):
        if S not in leafids:leafids[S]=len(leaflist);leaflist.append(S)
        return leafids[S]
    def go(S,k,forbid):
        nonlocal count,produced
        count+=1
        if count>maxcalls or (count%128==0 and time.time()-start>maxsecs):raise Limit
        if k==1:
            b=1<<id_(S)
            if not (b&forbid):yield b, None
            return
        if (S,k) in bad:return
        if k<=8 and (S,k) in cache:
            for b,tree in cache[S,k]:
                if not b&forbid:yield b,tree
            return
        # All unconstrained solutions for small subregions can be reused.
        if k<=8 and forbid:
            for b,tree in go(S,k,0):
                if not b&forbid:yield b,tree
            return
        found=False;local=[];seen=set()
        for A,B,ka,kb,q,x,sw in cuts(S,k,T):
            if ka==kb==1 and A==B:continue
            if ka==1 and (1<<id_(A))&forbid:continue
            for ba,ta in go(A,ka,forbid):
                for bb,tb in go(B,kb,forbid|ba):
                    b=ba|bb
                    if k<=8:
                        if b in seen:continue
                        seen.add(b)
                    found=True;tree=(q,x,sw,ta,tb)
                    if k<=8:local.append((b,tree));produced+=1
                    if produced>maxsets:raise Limit
                    yield b,tree
        if not forbid:
            if not found:bad.add((S,k))
            if k<=8:cache[S,k]=local
    try:
        def multicopy(i,forbid):
            if i==len(regions):yield forbid,[];return
            S,k=regions[i]
            for b,tree in go(S,k,forbid):
                for bs,ts in multicopy(i+1,forbid|b):yield bs,[tree]+ts
        ans=next(multicopy(0,0),None)
        status='FOUND' if ans else 'NONE'
    except Limit:ans=None;status='LIMIT'
    ci=cuts.cache_info();ca=canonical.cache_info()
    cuts.cache_clear();canonical.cache_clear()
    return ans,status,count,len(leaflist),produced,time.time()-start,ci,ca,leaflist

def enc(obj):
    if isinstance(obj,F):return str(obj)
    raise TypeError(obj)

def run(lo,hi,maxcalls,maxsecs):
    for r in range(lo,hi+1):
        ans,status,count,nleaf,prod,t,ci,ca,L=solve(r,maxcalls,maxsecs)
        print(r,status,count,nleaf,prod,round(t,3),ci,flush=True)
        if ans:
            b,tree=ans;print('PERFECT',r,tree,flush=True)
            json.dump({'r':r,'tree':tree,'leaves':[L[i] for i in range(len(L)) if (b>>i)&1]},open('perfect-fast-guillotine.json','w'),default=enc);return
if __name__=='__main__':run(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]),float(sys.argv[4]))
