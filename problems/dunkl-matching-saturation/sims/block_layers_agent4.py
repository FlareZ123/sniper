#!/usr/bin/env python3
"""Exact GF(2) block common-support layer ranks; standard library only."""
from functools import lru_cache
import argparse
@lru_cache(None)
def partitions(n,lo=1):
    if n==0:return ((),)
    return tuple((i,)+p for i in range(lo,n+1) for p in partitions(n-i,i))
@lru_cache(None)
def parts3(n):
    return tuple((a,b,n-a-b) for a in range(n,-1,-1) for b in range(min(a,n-a),-1,-1) if 0<=n-a-b<=b)
def odds(lo,hi):return (hi+1)//2-lo//2
@lru_cache(None)
def kostka(lam,m):
    if not m:return int(sum(lam)==0)
    if sum(lam)!=sum(m):return 0
    a,b,d=lam
    return sum(kostka(mu,m[:-1]) for mu in parts3(sum(lam)-m[-1]) if a>=mu[0]>=b>=mu[1]>=d>=mu[2])
@lru_cache(None)
def rawdef(m):
    return sum(odds(b,a)*odds(d,b)*odds(0,d)*kostka((a,b,d),m) for a,b,d in parts3(sum(m)))
def defect(m):
    big=[i for i,x in enumerate(m) if x>=2];ans=0
    for mask in range(1<<len(big)):
        v=list(m)
        for b,i in enumerate(big):
            if mask>>b&1:v[i]-=2
        ans+=(-1)**mask.bit_count()*rawdef(tuple(v))
    return ans
def full_image(m):
    a={0:1}
    for z in m+m:
        b={}
        for h,v in a.items():
            for i in range(min(z,h)+1):
                k=h+z-2*i;b[k]=b.get(k,0)+v
        a=b
    return a.get(0,0)
@lru_cache(None)
def ncm(t):
    if not t:return ((),)
    out=[]
    for b in range(1,len(t),2):
        if t[0]==t[b]:continue
        for l in ncm(t[1:b]):
            for r in ncm(t[b+1:]):out.append(((t[0],t[b]),)+l+r)
    return tuple(out)
def bounded(m,total):
    if not m:
        if total==0:yield ()
        return
    for x in range(max(0,total-sum(m[1:])),min(m[0],total)+1):
        for d in bounded(m[1:],total-x):yield (x,)+d
def coeff(M,bases):
    v={0}
    for a,b in M:
        v={x+bases[a] for x in v}^{x+bases[b] for x in v}
    return v
def rankadd(v,piv):
    while v:
        x=v.bit_length()-1
        if x in piv:v^=piv[x]
        else:piv[x]=v;return
def layer(m,j):
    k=sum(m)
    if j==0:return 1
    if 2*j==k:
        t=tuple(i for i,d in enumerate(m) for _ in range(d))
        return len(ncm(t))**2
    bases=[1]
    for a in m[:-1]:bases.append(bases[-1]*(a+1))
    # Block-ballot projection is injective on the block image of P_j.
    def profiles(i,h,jleft,code):
        if i==len(m):
            if jleft==0:yield code
            return
        for z in range(min(m[i],h,jleft)+1):
            yield from profiles(i+1,h+m[i]-2*z,jleft-z,code+z*bases[i])
    rows={z:i for i,z in enumerate(profiles(0,0,j,0))}
    n=len(rows);piv={}
    for d in bounded(m,2*j):
        if max(d)>j:continue
        t=tuple(i for i,z in enumerate(d) for _ in range(z))
        fs=[tuple(rows[z] for z in coeff(M,bases) if z in rows) for M in ncm(t)]
        gs=[sum(1<<b for b in f) for f in fs]
        for f in fs:
            shifts=[a*n for a in f]
            for g in gs:
                x=0
                for sh in shifts:x|=g<<sh
                rankadd(x,piv)
    return len(piv)
def check(m):
    expected=full_image(m)-defect(m)
    r=[layer(m,j) for j in range(sum(m)//2+1)]
    assert sum(r)==expected,(m,r,expected)
    return r
def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--max-k',type=int,default=10)
    ap.add_argument('--min-k',type=int,default=1)
    ap.add_argument('--all',action='store_true')
    ap.add_argument('--cap-six',action='store_true')
    ap.add_argument('--one',nargs='+',type=int)
    a=ap.parse_args()
    if a.one:
        m=tuple(sorted(a.one));print(m,check(m));return
    count=0
    for k in range(a.min_k,a.max_k+1):
        for m in partitions(k):
            if not a.all and (len(m)<=4 or m[-1]>sum(m[:-1])):continue
            r=check(m);count+=1
            print(k,m,r,sum(r),flush=True)
    if a.cap_six and a.max_k<12:
        for m in partitions(12):
            if len(m)>4 and m[-1]==6:
                r=check(m);count+=1
                print(12,m,r,sum(r),flush=True)
    print('PASS cases',count,flush=True)
if __name__=='__main__':main()
