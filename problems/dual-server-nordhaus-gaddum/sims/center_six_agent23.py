#!/usr/bin/env python3
"""Exact certificate for b=6 at n=29,31,32,33,34. No numerical solver."""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache as cache
from pathlib import Path
import json, gzip
from interleaved_agent1 import dense, low, hybrid
D=10**7
@cache(None)
def C(n,k):return comb(n,k) if 0<=k<=n else 0
@cache(None)
def H(n,k,h):return Q(C(n-k,h),C(n,h))

def repair(V,x,d,o):
    """One fixed deficient color; all remaining vertices are available."""
    assert 0<=x<=V
    h=0
    while x:
        c=min(V,max(1,d-o+1))
        x-=(x*c+V-1)//V;V-=1;h+=1
    return h

def trace_bound(n,d,A,m,t,union):
    """Two preselected/paid references; all other traces pairwise intersect.
    m = reference neighborhood size; t = minimum nonreference trace size;
    union = lower bound on reference-pair coverage outside the pair.
    """
    M=n-2
    z=min(M-t,M-union)
    best=t+2+repair(M-t,z,d,t)
    for r in range(1,m):
        s=m-r;V=M-m
        z=V*(H(m,r,t)+H(m,s,t));x=z.numerator//z.denominator
        best=min(best,m+2+repair(V,x,d,max(r,s)))
    return best

def center_threshold(n,d,A):
    # Singleton-common pair P has degree sum >= A in a counterexample.
    # Its outside union is at least max(2d,A)-3.
    for m in range(max(3,d-2),n-2):
        if any(trace_bound(n,d,A,m,t,max(2*d,A)-3)>A for t in range(2,m)):
            return m+2
    return n

def anchor_seed(n,d,A):
    # R has triple-common property, so its reference traces intersect.
    # The reference vertex itself is always served by a split of its neighborhood.
    M=n-2
    for t in range(2,d):
        best=t+2+repair(M-t,min(M-t,M-4),d,t)
        for r in range(1,d):
            s=d-r;V=M-d-1
            z=V*(H(d,r,t)+H(d,s,t));x=z.numerator//z.denominator
            best=min(best,d+2+repair(V,x,d,max(r,s)))
        if best>A:return False
    return True

def alloc_ok(sizes,v,A,e=0):
    *a,u=v
    assert len(a)==2*(len(sizes)-1) and u in (0,1)
    assert min(a)>=0 and all(a[2*i]+a[2*i+1]<=m for i,m in enumerate(sizes[:-1]))
    assert sum(a)+u<=A-e
    assert e or sum(a[::2])+u>0 and sum(a[1::2])>0

def cost(sizes,g,hs,a,v):
    *al,u=v
    if g==len(sizes)-1:
        if u:return Q(1)
        r=sum(al[2*i] for i in range(len(sizes)-2));s=sum(al[2*i+1] for i in range(len(sizes)-2))
        if r and s:return Q(0)
        return Q(1,2) if a and (r or s) else Q(1)
    k=al[2*g]+al[2*g+1];m=sizes[g]
    if k==m:return Q(1)
    R=B=Z=Q(1)
    for i,h in enumerate(hs):
        N=sizes[i]-int(i==g);r,s=al[2*i:2*i+2]
        R*=H(N,r,h);B*=H(N,s,h);Z*=H(N,r+s,h)
    if g<len(sizes)-2 and u:R=Z=Q(0)
    f=(R+B)/2 if a else R+B-Z
    return Q(k,m)+Q(m-k,m)*f

def cross(g,hs,i,j):return hs[j] if g==i else -hs[i] if g==j else 0

def basic(n,e,q,d,theta,lam,mix):
    M=n-e;p=M-d-1;A=(n-1)//2;sizes=(d,p,1);c=center_threshold(n,d,A) if q==1 else 0
    assert sum(w for w,_ in mix)==D and all(w>0 for w,_ in mix)
    for w,v in mix:alloc_ok(sizes,v,A,e)
    ls=dict(lam);assert len(ls)==len(lam) and set(ls)<={'anchor','centerW','centerT'} and all(w>=0 for w in ls.values())
    assert not ls.get('anchor',0) or e==2
    assert not (ls.get('centerW',0) or ls.get('centerT',0)) or q==1 and e==0
    def terms(g,h,j,a):
        deg=h+j+int(g==0);hi=deg>=c
        return (sum(w*cost(sizes,g,(h,j),a,v) for w,v in mix)
                +theta*cross(g,(h,j),0,1)+ls.get('anchor',0)*a
                +ls.get('centerW',0)*(int(g==0 and hi)*j-int(g==1 and h==1))
                +ls.get('centerT',0)*(int(g==0 and hi)*h-int(g==0 and h==1)))/D
    out=[]
    for g,m in enumerate(sizes):
        if not m:continue
        vals=[]
        for a in range(2 if e else 1):
            if g==2:vals.append(terms(g,d,0,a));continue
            for h in range(q,d-int(g==0)+1):
                md=max(d,A-d if q==1 and h==1 and not e else 0)
                for j in range(max(0,md-h-int(g==0)),p-int(g==1)+1):vals.append(terms(g,h,j,a))
        assert vals
        out.append(m*max(vals))
    v=e+sum(out)-Q(4*ls.get('anchor',0),D)
    assert v<A+1,(n,e,q,d,v,A)
    return v

def high(n,d,c,k,theta,mix):
    A=(n-1)//2;sizes=(k,d-k,n-d-1,1);p=sizes[2]
    assert c==center_threshold(n,d,A) and 0<=k<=d
    assert sum(w for w,_ in mix)==D and all(w>0 for w,_ in mix)
    for w,v in mix:alloc_ok(sizes,v,A)
    allowed={f'cross{i}{j}' for i in range(3) for j in range(i+1,3)}
    assert set(theta)<=allowed
    def terms(g,hs):
        return (sum(w*cost(sizes,g,hs,0,v) for w,v in mix)
                +sum(theta.get(f'cross{i}{j}',0)*cross(g,hs,i,j) for i in range(3) for j in range(i+1,3)))/D
    out=[]
    for g,m in enumerate(sizes):
        if not m:continue
        if g==3:out.append(terms(g,(k,d-k,0)));continue
        vals=[]
        for h1 in range(k+1-int(g==0)):
            for h2 in range(d-k+1-int(g==1)):
                h=h1+h2
                if not h or h==1 and h1!=1:continue
                lo=max(d,A-d if h==1 else 0,c if g==0 else 0)-h-int(g!=2)
                hi=p-int(g==2)
                if g==1:hi=min(hi,c-2-h)
                for j in range(max(0,lo),hi+1):vals.append(terms(g,(h1,h2,j)))
        assert vals,(n,d,c,k,g)
        out.append(m*max(vals))
    v=sum(out)
    assert v<A+1,(n,d,c,k,v,A)
    return v

def verify():
    data=json.loads(gzip.open(Path(__file__).with_name('center_six_witnesses.json.gz'),'rt').read())
    B={tuple(row[:4]):row[4:] for row in data['basic']}
    S={tuple(row[:4]):row[4:] for row in data['high']}
    assert len(B)==len(data['basic']) and len(S)==len(data['high'])
    usedB=set();usedS=set()
    for n in (29,31,32,33,34):
        A=(n-1)//2;nb=ns=0
        for e,q in ((0,2),(2,2),(0,1)):
            M=n-e
            for d in range(q+1,M):
                if dense(M,e,4 if e else 0,d,A):continue
                if q==2 and (low(M,e,4 if e else 0,d,q,A) or hybrid(M,e,d,q,A)):continue
                if e and anchor_seed(n,d,A):continue
                key=(n,e,q,d)
                if key in B:
                    basic(*key,*B[key]);usedB.add(key);nb+=1;continue
                assert q==1 and not e,key
                c=center_threshold(n,d,A)
                for k in range(d+1):
                    key=(n,d,c,k)
                    assert key in S,key
                    high(*key,*S[key]);usedS.add(key);ns+=1
        print('PASS b=6 n=',n,'basic',nb,'high',ns,flush=True)
    print('used',len(usedB),'of',len(B),'basic;',len(usedS),'of',len(S),'high')
    # Every active witness is checked. A superseded basic row can be removed.
    assert usedS==set(S)
    return usedB,usedS
if __name__=='__main__':verify()
