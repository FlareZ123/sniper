#!/usr/bin/env python3
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from math import ceil,prod
P=F(632121,10**6); q=[F(1),F(3,4),F(19,27),F(175,256)]; c=q[1]*q[3]/q[2]**2
@lru_cache(None)
def path(b,marks):
    n=len(b)
    if n==0:return F(1)
    if n==1:return q[b[0]]
    best=F(0)
    for i in range(n):
        d=(i>0)+(i<n-1)
        z=q[b[i]+d]*path(b[:i],marks[:max(0,i-1)])*path(b[i+1:],marks[i+1:])
        best=max(best,z)
    for i in range(n-1):
        h=b[i]+(i>0); k=b[i+1]+(i+1<n-1)
        z=F(11,16) if marks[i] and h==k==1 else q[h]*q[k]
        z*=path(b[:i],marks[:max(0,i-1)])*path(b[i+2:],marks[i+2:])
        best=max(best,z)
    return best

def cycle(n,marks):
    best=F(0)
    for i in range(n):
        # delete singleton i, remaining sequence i+1,...,i-1
        p=tuple(marks[(i+k)%n] for k in range(1,n-1))
        best=max(best,q[3]*path((1,)*(n-1),p))
        # delete adjacent pair i,i+1, each has one earlier R neighbor
        p=tuple(marks[(i+k)%n] for k in range(2,n-1))
        best=max(best,q[2]**2*path((1,)*(n-2),p))
    return best

def marksets(n,cyc=False):
    for t in range(3):
        for S in combinations(range(n if cyc else n-1),t):
            used=set()
            for i in S:used|={i,(i+1)%n}
            if len(used)!=2*t:continue
            yield tuple(i in S for i in range(n if cyc else n-1))

maxr=17
D={}
examples={}
def add(key,v,rep):
    if key not in D or v<D[key]:D[key]=v;examples[key]=rep
for n in range(1,maxr+1):
    if n==1:
        for b in (2,3):add((1,b,0,0),q[b],((b,),()))
        continue
    for a in (1,2):
        for b in (1,2):
            bs=(a,)+(1,)*(n-2)+(b,)
            for marks in marksets(n):add((n,sum(bs),n-1,sum(marks)),path(bs,marks),(bs,marks))
    if n>=5:
        for marks in marksets(n,True):add((n,n,n,sum(marks)),cycle(n,marks),('cycle',marks))
items=sorted(D.items())
@lru_cache(None)
def part(r,b,e,t):
    if min(r,b,e,t)<0:return None
    if r==0:return (F(1),()) if b==e==t==0 else None
    if b<r or b>3*r or e>r or 2*t>r:return None
    best=None
    for (l,d,f,u),v in items:
        if l>r:break
        if d>b or f>e or u>t:continue
        res=part(r-l,b-d,e-f,t-u)
        if res is None:continue
        z=v*res[0]
        if best is None or z<best[0]:best=(z,((l,d,f,u),)+res[1])
    return best

def coarse(n,a,m):
    t=ceil(F(2,5)*max(0,m-3*a));j=ceil(F(max(0,2*n-5*a),3));r=n-a
    return q[2]**r*(q[3]/q[2])**(m-t-2*r)*c**j
for T,N in [(1,55),(2,31)]:
    failed=[]; tested=0
    for n in range(13,N+1,2):
        a0=ceil(F(3*(n+2*T),8))-T if n+2*T!=19 else ceil(F(5*(n+2*T),14))-T
        target=P**((n-1)//2)
        for a in range(a0,(n-1)//2+1):
            for m in range(n,(3*n-1)//2+1):
                if coarse(n,a,m)>=target:continue
                r=n-a; assert r<=maxr
                for b in range(2*a,3*a+1):
                    e=m-b
                    if e<T:continue
                    res=part(r,b,e,T)
                    if res is None:continue
                    tested+=1
                    if res[0]<target:
                        failed.append((n,a,m,b,e,float(res[0]/target),res[1]))
    print('T',T,'tested',tested,'failed',len(failed))
    for item in failed:print(item,'rep',[examples[k] for k in item[-1]])
print('component types',len(D),'states',part.cache_info(),path.cache_info())
