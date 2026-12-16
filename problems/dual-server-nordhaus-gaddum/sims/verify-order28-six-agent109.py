#!/usr/bin/env python3
"""Exact replay of the 284 remaining n=28, b=6 singleton-profile rows.
No numerical solver, external package, or graph enumeration is needed.
The graph-to-profile implications are proved in order28-six-closure-agent109.md.
"""
from fractions import Fraction as F
from itertools import product, combinations
from functools import lru_cache
from math import comb
from pathlib import Path
import base64, gzip, json, sys

A=13; n=28
C={5:12,6:12,7:14}
K={5:3,6:2,7:3}
PAIRS=tuple(combinations(range(4),2))

@lru_cache(None)
def H(N,k,h):
    assert 0<=k<=N and 0<=h<=N
    return F(comb(N-k,h),comb(N,h)) if N-k>=h else F(0)

def profiles(d,k,l):
    c=C[d]; q=A-d; M=(k,d-k,l,n-d-1-l)
    for g,m in enumerate(M):
        if not m: continue
        for hs in product(*(range(v+1-int(i==g)) for i,v in enumerate(M))):
            h=hs[0]+hs[1]; j=hs[2]+hs[3]; deg=h+j+int(g<2)
            if h<1 or deg<d: continue
            if (g in (0,2)) != (deg>=c): continue
            if deg==d and hs[0]+hs[2]<k: continue
            if h==1:
                if hs[0]!=1 or j<q-1: continue
                if g<2 and j<q: continue
                if j==q-1 and hs[3]: continue
            weak=h==1 and j==q-1
            ctr=g==0
            canW=ctr and j>=2*q and h>=2 and hs[2]>=q-1
            special=h==1 and g>=2 and j==q and hs[3]>0
            caps=(int(weak)-2*int(canW),
                  int(h==1 and g>=2)-(min(j,1) if j<=q else j)*int(ctr),
                  int(h==1 and g<2)-h*int(ctr),
                  int(special)-j*int(ctr and j>=q+1),
                  int(special and hs[2]==0)-j*int(ctr and j>=q+3))
            cross=tuple(hs[b]*int(g==a)-hs[a]*int(g==b) for a,b in PAIRS)
            yield g,hs,cross,caps

def cost(M,g,hs,a):
    a0,r,b=a; m=M[g]; s=tuple(x+y for x,y in zip(r,b))
    if s[g]==m: return F(1)
    R=B=Z=F(1)
    for i,mi in enumerate(M):
        N=mi-int(i==g)
        R*=H(N,r[i],hs[i]); B*=H(N,b[i],hs[i]); Z*=H(N,s[i],hs[i])
    if a0 and g<2: R=Z=F(0)
    return F(s[g],m)+F(m-s[g],m)*(R+B-Z)

def ucost(a):
    u,r,b=a
    return int(bool(u or not(r[0]+r[1]) or not(b[0]+b[1])))

def check(cert):
    d,k,l=map(cert.__getitem__,('d','k','l'))
    assert cert['n']==n and cert['A']==A
    assert d in C and K[d]<=k<=d and 0<=l<n-d
    M=(k,d-k,l,n-d-1-l); D=cert['denom']; assert type(D)==int and D>0
    ws=cert['weights']; assert ws and sum(w for a,w in ws)==D
    theta=cert['theta']; lam=cert['lambda']; assert len(theta)==6 and len(lam) in (4,5)
    lam=lam+[0]*(5-len(lam)); assert all(type(v)==int for v in theta+lam) and min(lam)>=0
    for a,w in ws:
        assert type(w)==int and w>0 and len(a)==3
        u,r,b=a; assert type(u)==int and u in (0,1) and len(r)==len(b)==4
        assert sum(r)+u>0 and sum(b)>0 and sum(r)+sum(b)+u<=A
        assert all(type(x)==type(y)==int and 0<=x and 0<=y and x+y<=m for x,y,m in zip(r,b,M))
    maxima=[None]*4; count=0
    for g,hs,cross,caps in profiles(d,k,l):
        v=sum(cost(M,g,hs,a)*w for a,w in ws)+sum(x*y for x,y in zip(cross,theta))-sum(x*y for x,y in zip(caps,lam))
        if maxima[g] is None or v>maxima[g]: maxima[g]=v
        count+=1
    assert all(maxima[g] is not None for g,m in enumerate(M) if m)
    bound=(sum(ucost(a)*w for a,w in ws)+sum(m*v for m,v in zip(M,maxima) if m))/D
    assert bound<A+1,(d,k,l,bound)
    return bound,count

def main(root):
    seen=set(); worst=(F(0),None); count=0
    for d in C:
        data=json.loads(gzip.decompress(base64.b64decode((root/f'order28-six-cert-d{d}.json.gz.b64').read_text())))
        local=0
        for cert in data:
            row=tuple(cert[p] for p in ('d','k','l')); assert row[0]==d and row not in seen; seen.add(row)
            bound,np=check(cert); count+=np; local+=1
            if bound>worst[0]: worst=(bound,row)
        assert local==(d-K[d]+1)*(n-d)
        print('degree',d,'rows',local,'PASS',flush=True)
    expected={(d,k,l) for d in C for k in range(K[d],d+1) for l in range(n-d)}
    assert seen==expected and len(seen)==284
    print('PASS',len(seen),'rows;',count,'profiles; max',worst[0],float(worst[0]),'at',worst[1])

if __name__=='__main__':
    main(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).parent)
