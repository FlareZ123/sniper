#!/usr/bin/env python3
"""Exact certificate for the n=30,b=6 singleton-center occupancy refinement.
No numerical solver, external library or other repository file required.
"""
from fractions import Fraction
from math import comb
from functools import lru_cache
import base64, gzip, json
D=10**9

@lru_cache(None)
def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

@lru_cache(None)
def H(n,k,h):
    return Fraction(C(n-k,h),C(n,h))

def repair(V,x,d,o):
    h=0
    while x:
        c=min(V,max(1,d-o+1))
        x-=(x*c+V-1)//V
        V-=1
        h+=1
    return h

def tb(n,d,A,m,t,U):
    M=n-2
    best=t+2+repair(M-t,min(M-t,M-U),d,t)
    for r in range(1,m):
        s=m-r
        V=M-m
        z=V*(H(m,r,t)+H(m,s,t))
        best=min(best,m+2+repair(V,z.numerator//z.denominator,d,max(r,s)))
    return best

def get_c(n,d,A):
    for m in range(max(3,d-2),n-2):
        if any(tb(n,d,A,m,t,max(2*d,A)-3)>A for t in range(2,m)):
            return m+2
    return n

def profiles(n,d,c,k):
    sizes=(k,d-k,n-d-1)
    ps=[]
    for g,m in enumerate(sizes):
        if not m:continue
        for h1 in range(k+1-int(g==0)):
            for h2 in range(d-k+1-int(g==1)):
                h=h1+h2
                if not h or h==1 and h1!=1:continue
                lo=max(d,14-d if h==1 else 0,c if g==0 else 0)-h-int(g!=2)
                hi=sizes[2]-int(g==2)
                if g==1:hi=min(hi,c-2-h)
                for j in range(max(0,lo),hi+1):
                    ps.append((g,h1,h2,j))
    return sizes,ps

def wsplit_profiles(n,d,c,l):
    q=14-d
    sizes=(d,l,n-d-1-l)
    ps=[]
    for g,m in enumerate(sizes):
        if not m:continue
        for h in range(d+1-int(g==0)):
            if not h:continue
            for j1 in range(sizes[1]+1-int(g==1)):
                for j2 in range(sizes[2]+1-int(g==2)):
                    deg=h+j1+j2+int(g==0)
                    if deg<max(d,q if h==1 else 0,c if g!=2 else 0):continue
                    if g==2 and deg>=c:continue
                    if g==2 and deg==d and j2:continue
                    ps.append((g,h,j1,j2))
    return sizes,ps

def exact_check(row):
    mode,d,k,mix,theta,lam=row
    c=get_c(30,d,14)
    q=14-d
    if mode=="W":
        sizes,ps=wsplit_profiles(30,d,c,k)
    else:
        sizes,ps=profiles(30,d,c,k)
    assert sum(w for w,_ in mix)==D and min(w for w,_ in mix)>0
    assert len(theta)==3 and len(lam)==(1 if mode=="T" else 2) and min(lam)>=0
    ref=0
    for w,a in mix:
        assert len(a)==7 and a[-1] in (0,1) and min(a)>=0
        assert all(a[2*i]+a[2*i+1]<=m for i,m in enumerate(sizes))
        assert sum(a)<=14 and sum(a[:6:2])+a[-1]>0 and sum(a[1:6:2])>0
        rT=a[0] if mode=="W" else a[0]+a[2]
        sT=a[1] if mode=="W" else a[1]+a[3]
        ref+=w*int(a[-1] or not (rT and sT))
    out=[None]*3
    for g,*hs in ps:
        m=sizes[g]
        j=hs[1]+hs[2] if mode=="W" else hs[2]
        h=hs[0] if mode=="W" else hs[0]+hs[1]
        weak=int(h==1 and j<q)
        cap=weak-int(g==0)*(1+int(j>=2*q))
        if mode=="W":caps=[cap,int(g!=0 and h==1)-int(g==0)*(1 if j<=q else j)]
        elif mode=="A":caps=[cap,j*(int(g==2 and h+j==d)-int(g==2 and h+j>=c))]
        else:caps=[cap]
        t=0
        for w,a in mix:
            sel=a[2*g]+a[2*g+1]
            if sel==m:t+=w;continue
            R=B=Z=Fraction(1)
            for i,z in enumerate(hs):
                N=sizes[i]-int(i==g)
                r,s=a[2*i:2*i+2]
                R*=H(N,r,z)
                B*=H(N,s,z)
                Z*=H(N,r+s,z)
            if (g==0 if mode=="W" else g<2) and a[-1]:
                R=Z=Fraction(0)
            t+=w*(Fraction(sel,m)+Fraction(m-sel,m)*(R+B-Z))
        t+=sum(theta[a]*(hs[j] if g==i else -hs[i] if g==j else 0) for a,(i,j) in enumerate([(0,1),(0,2),(1,2)]))
        t-=sum(l*v for l,v in zip(lam,caps))
        if out[g] is None or t>out[g]:out[g]=t
    assert all(x is not None for x,m in zip(out,sizes) if m)
    val=(Fraction(ref)+sum(m*x for m,x in zip(sizes,out) if m))/D
    assert val<15,(row[:3],val,float(val))
    return val

# Gzip/base64-encoded JSON array of 67 rows: mode,d,k,mixture,cross-incidence
# coefficients, nonnegative occupancy coefficients. Weights have denominator D.
# Each mixture element is [weight,[r0,b0,r1,b1,r2,b2,reference_red]].
WITNESSES = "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"

def main():
    rows=json.loads(gzip.decompress(base64.b64decode(WITNESSES)))
    keys={("T",d,k) for d in (5,6,7) for k in range(d)}-{("T",5,0)}
    keys|={("A",7,7)}
    keys|={("W",d,k) for d in (5,6) for k in range(30-d)}
    assert len(rows)==len(keys)==67
    assert {tuple(row[:3]) for row in rows}==keys
    assert [get_c(30,d,14) for d in (5,6,7)]==[12,12,15]
    # d=5,k=0: every nonreference trace is at least two; T degrees <12
    # force at most 11-2-1=8 W-neighbors per T vertex.
    assert 5*8 < (30-5-1)*2
    vals=[exact_check(row) for row in rows]
    print("PASS n=30,b=6, singleton global common minimum 1, d=5,6,7")
    print("67 rational witnesses,",sum(len(row[3]) for row in rows),"allocations")
    print("maximum strict bound",max(vals),"< 15")
if __name__=="__main__":
    main()
