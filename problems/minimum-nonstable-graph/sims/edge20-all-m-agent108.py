#!/usr/bin/env python3
"""Exact coefficient-box exclusion for connected graphs, 13<=n<=21,m<=20.
All accepting inequalities and Routh signs use arbitrary-precision integers.
SciPy (optional --discover) proposes duals; exact checkcert alone accepts them.
The --certs path uses plain JSON or zlib-compressed JSON encoded in Base64.
"""
from math import comb
from functools import lru_cache
from time import monotonic
import sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def upperroot(P,Q,k,ub):
    # max z<=ub with P*z**k <= Q
    lo=0;hi=ub
    while lo<hi:
        z=(lo+hi+1)//2
        if P*z**k<=Q:lo=z
        else:hi=z-1
    return lo

def lower(n,k,c,p):
    if p==0:return 0
    x=k*k*c*c-n*p*c;y=(k*k-1)*p
    return max(0,(x+y-1)//y)

@lru_cache(None)
def upper(n,r,k,c):
    u=min(C(r,k+1)*n**(k+1)//r**(k+1),(n-k)*c//(k+1))
    return upperroot(C(r,k)**(k+1),C(r,k+1)**k*c**(k+1),k,u)

def stable(p):
    p=p[::-1];d=len(p)-1
    u=p[::2]+[0]*(d+1);v=p[1::2]+[0]*(d+1)
    if min(u[0],v[0])<=0:return False
    for i in range(2,d+1):
        w=[v[0]*u[j+1]-u[0]*v[j+1] for j in range((d+1)//2+1)]
        if w[0]<=0:return False
        u,v=v,w+[0]
    return True

def corners(lo,hi):
    for i in range(4):
        p=[hi[j] if ((i>>(j%2))&1)^(j//2%2) else lo[j] for j in range(len(lo))]
        if not stable(p):return False
    return True

def mixed(n,r,m,e,lo,hi):
    t=n-r;M=m-e;W=M-t;H=r*t-M
    l=[1,t,C(t,2)-e]+[max(0,C(t,j)-e*C(t-2,j-2)) for j in range(3,min(r,t)+1)]
    u=[1,t,C(t,2)-e]+[C(t,j) for j in range(3,min(r,t)+1)]
    if len(l)<r+1:l += [0]*(r+1-len(l));u += [0]*(r+1-len(u))
    for j in range(2,min(r,t)):
        l[j+1]=max(l[j+1],lower(t,j,l[j],u[j-1]));u[j+1]=min(u[j+1],(t-j)*u[j]//(j+1))
    for k in range(3,r+1):
        a=C(r,k);b=a
        for j in range(1,min(k,t)+1):
            L=l[j];U=u[j];R=r-j;D=W*C(t-1,j-1)
            if L>0:
                z=min(D,L*R);d,s=divmod(z,L)
                a+=(L-s)*C(R-d,k-j)+s*C(R-d-1,k-j)
            # max convex binomial with sum h <= S; allocate full R and remainder
            S=min(H*C(t-1,j-1)//j,U*R)
            if k==j:b+=U
            elif R>0:
                q,s=divmod(S,R);b+=q*C(R,k-j)+C(s,k-j)
        lo[k]=max(lo[k],a);hi[k]=min(hi[k],b)
    return all(x<=y for x,y in zip(lo,hi))

def tighten(n,r,lo,hi):
    while True:
        prev=lo[:],hi[:]
        for k in range(2,r):
            lo[k+1]=max(lo[k+1],lower(n,k,lo[k],hi[k-1]))
            hi[k+1]=min(hi[k+1],upper(n,r,k,hi[k]),C(r,k+1)+(n-k)*(hi[k]-C(r,k))//k)
            if lo[k+1]>hi[k+1]:return False
            L,H=lo[k],hi[k]
            while L<H:
                z=(L+H)//2
                if upper(n,r,k,z)>=lo[k+1]:H=z
                else:L=z+1
            lo[k]=L
            if upper(n,r,k,L)<lo[k+1]:return False
            L,H=lo[k],hi[k]
            while L<H:
                z=(L+H+1)//2
                if lower(n,k,z,hi[k-1])<=hi[k+1]:L=z
                else:H=z-1
            hi[k]=L
            if lower(n,k,L,hi[k-1])>hi[k+1]:return False
        if prev==(lo,hi):return True

def run(n,r,m,e,maxnodes=30000):
    lo=[C(r,k) for k in range(r+1)];hi=[C(r,k)*n**k//r**k for k in range(r+1)]
    lo[0]=hi[0]=1;lo[1]=hi[1]=n;lo[2]=hi[2]=C(n,2)-m
    if r*r*lo[2]>C(r,2)*n*n:return 0,0,None
    if not mixed(n,r,m,e,lo,hi):return 0,0,None
    q=[(lo,hi)];steps=0;good=0
    while q and steps<maxnodes:
        lo,hi=q.pop();steps+=1
        if not tighten(n,r,lo,hi):continue
        if corners(lo,hi):good+=1;continue
        j=max(range(3,r+1),key=lambda j:(hi[j]-lo[j])/(lo[j]+1));
        if lo[j]==hi[j]:return steps,good,lo
        a=(lo[j]+hi[j])//2;l=lo[:];h=hi[:];l[j]=a+1;h[j]=a
        q.extend([(l,hi),(lo,h)])
    return steps,good,'incomplete' if q else None

from math import gcd
from fractions import Fraction

def exterior(n,r,m,e):
    t=n-r;M=m-e;W=M-t;H=r*t-M
    l=[1,t,C(t,2)-e]+[max(0,C(t,j)-e*C(t-2,j-2)) for j in range(3,min(r,t)+1)]
    u=[1,t,C(t,2)-e]+[C(t,j) for j in range(3,min(r,t)+1)]
    if len(l)<r+1:l += [0]*(r+1-len(l));u += [0]*(r+1-len(u))
    for j in range(2,min(r,t)):
        l[j+1]=max(l[j+1],lower(t,j,l[j],u[j-1]));u[j+1]=min(u[j+1],(t-j)*u[j]//(j+1))
    return t,M,W,H,l,u

@lru_cache(None)
def scalar_bound(f,L,U,D,S,j):
    R=len(f)-1
    if U==0:return 0
    if R==0:return max(L*f[0],U*f[0])
    # j=1 exact DP; also tighter for N fixed and exact aggregate h
    if j==1:
        dp={0:0}
        for _ in range(L):
            nd={}
            for s,x in dp.items():
                for h,y in enumerate(f):
                    if s+h<=S:nd[s+h]=max(nd.get(s+h,-10**30),x+y)
            dp=nd
        return dp[S]
    # all valid N have R*N-D<=S
    U=min(U,(S+D)//R)
    if L>U:raise ValueError((f,L,U,D,S,j))
    # upper envelope f(h)<= (a+b*h)/d, evaluate piecewise-linear max at integer endpoints and breakpoint
    slopes={(0,1)}
    for i in range(R):
      for h in range(i+1,R+1):
        p=f[h]-f[i];q=h-i;g=gcd(p,q);slopes.add((p//g,q//g))
    best=10**30
    for p,q in slopes:
        a=max(q*v-p*h for h,v in enumerate(f))
        cut=S if p>=0 else D
        nn=cut//R
        Nset={L,U,max(L,min(U,nn)),max(L,min(U,nn+1))}
        val=max(a*N+p*(min(S,R*N) if p>=0 else max(0,R*N-D)) for N in Nset)//q
        best=min(best,val)
    return best

def makecuts(n,r,m,e,pmax=3):
    t,M,W,H,l,u=exterior(n,r,m,e)
    cuts=[]
    for k in range(3,r+1):
      for z in range(k+1,r+1):
        for p in range(-pmax,pmax+1):
          for q in range(-pmax,pmax+1):
            if p*q>=0 or gcd(p,q)!=1:continue
            v=p*C(r,k)+q*C(r,z)
            for j in range(1,min(z,t)+1):
                f=tuple(p*C(h,k-j)+q*C(h,z-j) for h in range(r-j+1))
                D=W*C(t-1,j-1);S=H*C(t-1,j-1)//j
                v+=scalar_bound(f,l[j],u[j],D,S,j)
            cuts.append((k,z,p,q,v))
    return cuts

def tighcut(n,r,lo,hi,cuts):
    while True:
        prev=lo[:],hi[:]
        if not tighten(n,r,lo,hi):return False
        for k,z,p,q,b in cuts:
            x=p*(lo[k] if p>0 else hi[k]);y=q*(lo[z] if q>0 else hi[z])
            if x+y>b:return False
            if p>0:hi[k]=min(hi[k],(b-y)//p)
            else:lo[k]=max(lo[k],-((b-y)//(-p)))
            if q>0:hi[z]=min(hi[z],(b-x)//q)
            else:lo[z]=max(lo[z],-((b-x)//(-q)))
            if lo[k]>hi[k] or lo[z]>hi[z]:return False
        if prev==(lo,hi):return True

def runcuts(n,r,m,e,maxnodes=300000,pmax=3):
    lo=[C(r,k) for k in range(r+1)];hi=[C(r,k)*n**k//r**k for k in range(r+1)]
    lo[0]=hi[0]=1;lo[1]=hi[1]=n;lo[2]=hi[2]=C(n,2)-m
    if r*r*lo[2]>C(r,2)*n*n:return 0,0,None
    if not mixed(n,r,m,e,lo,hi):return 0,0,None
    cuts=makecuts(n,r,m,e,pmax)
    q=[(lo,hi)];steps=0;good=0
    while q and steps<maxnodes:
        lo,hi=q.pop();steps+=1
        if not tighcut(n,r,lo,hi,cuts):continue
        if corners(lo,hi):good+=1;continue
        j=max(range(3,r+1),key=lambda j:(hi[j]-lo[j])/(lo[j]+1));
        if lo[j]==hi[j]:return steps,good,lo
        a=(lo[j]+hi[j])//2;l=lo[:];h=hi[:];l[j]=a+1;h[j]=a
        q.extend([(l,hi),(lo,h)])
    return steps,good,'incomplete' if q else None

import json,os

def model(n,r,m,e):
    t,M,W,H,l,u=exterior(n,r,m,e)
    xv=[(j,h) for j in range(1,min(r,t)+1) for h in range(r-j+1)]
    yv=[(k,d) for k in range(1,r+1) for d in range(min(t-1,r-k+e)+1)]
    size=len(xv)+len(yv)
    A=[[C(h,k-j) for j,h in xv]+[0]*len(yv) for k in range(3,r+1)]
    B=[];b=[];E=[];d=[]
    U=[u[j] for j,h in xv]+[C(r,k) for k,h in yv]
    def row(x=lambda j,h:0,y=lambda k,d:0):return [x(j,h) for j,h in xv]+[y(k,d) for k,d in yv]
    def le(a,z): B.append(a);b.append(z)
    def eq(a,z): E.append(a);d.append(z)
    for k in range(1,min(r,t)+1):
        a=row(lambda j,h:int(j==k))
        if l[k]==u[k]:eq(a,l[k])
        else:le(a,u[k]);le([-x for x in a],-l[k])
        if k==1:eq(row(lambda j,h:h*(j==1)),H)
        else:
            le(row(lambda j,h:h*(j==k)),H*C(t-1,k-1)//k)
            le(row(lambda j,h:(r-j-h)*(j==k)),W*C(t-1,k-1))
    for l0 in range(1,r+1):
        eq(row(y=lambda k,h:int(k==l0)),C(r,l0))
    for k in range(1,min(r,t)):
        for h0 in range(r-k):
            le(row(lambda j,h: ((k+1)*(j==k+1)-(t-k)*(j==k))*(h>=h0)),0)
    for k in range(1,r):
        for h0 in range(t):
            le(row(y=lambda j,h: ((k+1)*(j==k+1)-(r-k)*(j==k))*(h>=h0)),0)
    for j0 in range(1,min(r,t)+1):
        for k0 in range(1,r+1):
            up=row(lambda j,h:C(h,k0)*(j==j0),lambda k,d:-C(d,j0)*(k==k0))
            if j0==1 or e==0:eq(up,0)
            else:
                le(up,0)
                le(row(lambda j,h:-C(h,k0)*(j==j0),lambda k,d:max(0,C(d,j0)-e*C(d-2,j0-2))*(k==k0)),0)
    # individual upper bounds also explicitly given to the LP solver, via B rows
    for i,ui in enumerate(U):
        z=[0]*size;z[i]=1;le(z,ui)
    return A,B,b,E,d,U

def checkcert(n,r,m,e,cert,data=None):
    A,B,b,E,d,U=model(n,r,m,e) if data is None else data
    lam,u,v=cert
    assert len(lam)==len(A) and len(u)==len(B) and len(v)==len(E)
    assert all(type(z)==int for z in lam+u+v) and any(lam) and min(u)>=0
    delta=[max(0,sum(x*a[i] for x,a in zip(lam,A))-sum(x*a[i] for x,a in zip(u,B))-sum(x*a[i] for x,a in zip(v,E))) for i in range(len(U))]
    bound=sum(x*C(r,k) for k,x in enumerate(lam,3))+sum(x*y for x,y in zip(u,b))+sum(x*y for x,y in zip(v,d))+sum(x*y for x,y in zip(delta,U))
    g=0
    for x in lam:g=gcd(g,x)
    return tuple(x//g for x in lam),bound//g

def getcert(n,r,m,e,target,data=None):
    import numpy as np
    from scipy.optimize import linprog
    A,B,b,E,d,U=model(n,r,m,e) if data is None else data
    N=len(U);K=len(A)
    zeros=lambda n:np.zeros((n,2*K),dtype=int)
    BB=np.concatenate((np.array(B),zeros(len(B))),axis=1)
    EE=np.concatenate((np.array(E),zeros(len(E))),axis=1)
    EA=np.concatenate((np.array(A),np.eye(K,dtype=int),-np.eye(K,dtype=int)),axis=1)
    Eall=np.concatenate((EE,EA),axis=0)
    dd=d+[target[k]-C(r,k) for k in range(3,r+1)]
    sol=linprog([0]*N+[1]*(2*K),A_ub=BB,b_ub=b,A_eq=Eall,b_eq=dd,bounds=(0,None),method='highs')
    if not sol.success: return None,('solver',sol.message)
    if sol.fun<1e-8:return None,('LP-feasible',sol.fun)
    a=sol.eqlin.marginals[-K:];u=-sol.ineqlin.marginals;v=-sol.eqlin.marginals[:-K]
    for scale in [1000,1000000,1000000000]:
        cert=[[int(round(z*scale)) for z in a],[max(0,int(round(z*scale))) for z in u],[int(round(z*scale)) for z in v]]
        cut=checkcert(n,r,m,e,cert,(A,B,b,E,d,U))
        if sum(x*y for x,y in zip(cut[0],target[3:]))>cut[1]:return cert,cut
    return None,('rounding',sol.fun)

def tighall(n,r,lo,hi,paircuts,cuts):
    while True:
        prev=lo[:],hi[:]
        if not tighcut(n,r,lo,hi,paircuts):return False
        for lam,b in cuts:
            terms=[p*(lo[k] if p>0 else hi[k]) for k,p in enumerate(lam,3)]
            s=sum(terms)
            if s>b:return False
            for k,(p,x) in enumerate(zip(lam,terms),3):
                if p>0:hi[k]=min(hi[k],(b-s+x)//p)
                elif p<0:lo[k]=max(lo[k],-((b-s+x)//(-p)))
                if lo[k]>hi[k]:return False
        if prev==(lo,hi):return True

def runlp(n,r,m,e,certs=None,maxnodes=3000000,pmax=3,discover=True,maxcert=200):
    lo=[C(r,k) for k in range(r+1)];hi=[C(r,k)*n**k//r**k for k in range(r+1)]
    lo[0]=hi[0]=1;lo[1]=hi[1]=n;lo[2]=hi[2]=C(n,2)-m
    if r*r*lo[2]>C(r,2)*n*n:return 0,0,None,[]
    if not mixed(n,r,m,e,lo,hi):return 0,0,None,[]
    paircuts=makecuts(n,r,m,e,pmax)
    data=model(n,r,m,e)
    if certs is None:certs=[]
    cuts=[checkcert(n,r,m,e,c,data) for c in certs]
    q=[(lo,hi)];steps=0;good=0
    while q and steps<maxnodes:
        lo,hi=q.pop();steps+=1
        if not tighall(n,r,lo,hi,paircuts,cuts):continue
        if corners(lo,hi):good+=1;continue
        j=max(range(3,r+1),key=lambda j:(hi[j]-lo[j])/(lo[j]+1));
        if lo[j]==hi[j]:
            if not discover or len(certs)>=maxcert:return steps,good,lo,certs
            cert,cut=getcert(n,r,m,e,lo,data)
            if cert is None:return steps,good,(lo,cut),certs
            certs.append(cert);cuts.append(cut)
            # no need to restart: previously certified boxes still stable;
            # current singleton is rigorously excluded by this exact cut.
            continue
        a=(lo[j]+hi[j])//2;l=lo[:];h=hi[:];l[j]=a+1;h[j]=a
        q.extend([(l,hi),(lo,h)])
    return steps,good,'incomplete' if q else None,certs


def loadcerts(path):
    import base64,zlib
    raw=open(path,'rb').read()
    if path.endswith('.b64'):
        raw=zlib.decompress(base64.b64decode(raw))
    obj=json.loads(raw)
    assert isinstance(obj,dict)
    return obj

def main():
    import argparse,base64,zlib,hashlib
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--rmin',type=int,required=True);p.add_argument('--rmax',type=int,required=True)
    p.add_argument('--nmin',type=int,default=13);p.add_argument('--nmax',type=int,default=21)
    p.add_argument('--certs',default=None,help='Exact precomputed JSON or .b64 compressed JSON')
    p.add_argument('--discover',action='store_true',help='Use SciPy to propose missing duals; all checked exactly')
    p.add_argument('--out',default=None,help='Write exact certificate archive (.json or .b64)')
    p.add_argument('--emit',action='store_true',help='Print compressed certificate archive in numbered chunks')
    args=p.parse_args()
    if not __debug__:raise RuntimeError('Assertions must be enabled')
    assert 13<=args.nmin<=args.nmax<=21 and 6<=args.rmin<=args.rmax<=20
    old=loadcerts(args.certs) if args.certs else {}
    out={};total=[0,0,0,0];unresolved=[]
    for r in range(args.rmin,args.rmax+1):
      for n in range(args.nmin,args.nmax+1):
        if r>=n:continue
        cnt=steps=good=nc=0
        for m in range(n-1,21):
          for e in range(min(C(n-r,2),m-max(r,n-r))+1):
            key=f'{n},{r},{m},{e}';cnt+=1
            certs=old.get(key,[])
            if certs:
              s,g,b,certs=runlp(n,r,m,e,certs=certs,discover=args.discover)
            else:
              s,g,b=run(n,r,m,e,10000)
              if b is not None:s,g,b=runcuts(n,r,m,e,30000,3)
              if b is not None:s,g,b,certs=runlp(n,r,m,e,discover=args.discover)
            if certs:out[key]=certs
            nc+=len(certs);steps+=s;good+=g
            if b is not None:
              unresolved.append((key,b));print('UNRESOLVED',key,b,flush=True)
        total=[a+b for a,b in zip(total,[cnt,steps,good,nc])]
        print(f'n={n} r={r} cells={cnt} nodes={steps} stable_boxes={good} exact_duals={nc}',flush=True)
    raw=json.dumps(out,separators=(',',':'),sort_keys=True).encode()
    packed=base64.b64encode(zlib.compress(raw,9)).decode()
    if args.out:
      with open(args.out,'wb') as f:f.write((packed+'\n').encode() if args.out.endswith('.b64') else raw+b'\n')
    print('TOTAL cells,nodes,stable_boxes,exact_duals:',total,'unresolved:',len(unresolved),flush=True)
    print('CERT_SHA256',hashlib.sha256(raw).hexdigest(),'compressed_base64_bytes',len(packed),flush=True)
    if args.emit:
      chunks=[packed[i:i+1000] for i in range(0,len(packed),1000)]
      for i,z in enumerate(chunks):print(f'CERT_CHUNK {i+1}/{len(chunks)} {z}',flush=True)
    if unresolved:raise SystemExit(1)
    print('PASS: all parameter cells in requested scope excluded by exact arithmetic',flush=True)

if __name__=='__main__':main()
