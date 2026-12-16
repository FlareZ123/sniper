#!/usr/bin/env python3
"""Exact histogram dual certificates for sextic stability. Discovery uses SciPy only to propose cuts."""
from degree6_106 import *
import json, base64, zlib

def model(n,m,r,e):
    t=n-r;M=m-e;H=t*r-M;W=M-t
    counts=exterior_counts(t,r,e)
    if counts is None:return None
    L,U=counts;D=[0]+[W*C(t-1,j-1) for j in range(1,r+1)];S=[0]+[H*C(t-1,j-1)//j for j in range(1,r+1)]
    X=[(j,h) for j in range(1,min(r,t)+1) for h in range(r-j+1)]
    Y=[(k,d) for k in range(1,r+1) for d in range(min(t-1,r-k+e)+1)]
    N=len(X)+len(Y);cap=[U[j] for j,h in X]+[C(r,k) for k,d in Y]
    def row(x=lambda j,h:0,y=lambda k,d:0):return [x(j,h) for j,h in X]+[y(k,d) for k,d in Y]
    A=[row(lambda j,h:C(h,k-j)) for k in range(3,r+1)]
    B=[];b=[];E=[];d=[]
    def le(a,z): B.append(a);b.append(z)
    def eq(a,z): E.append(a);d.append(z)
    for j in range(1,min(r,t)+1):
        a=row(lambda k,h:int(j==k))
        if L[j]==U[j]:eq(a,L[j])
        else:le(a,U[j]);le([-v for v in a],-L[j])
        a=row(lambda k,h:h*(k==j))
        if j==1:eq(a,H)
        else:le(a,S[j]);le(row(lambda k,h:(r-j-h)*(k==j)),D[j])
    for k in range(1,r+1):eq(row(y=lambda l,d:int(k==l)),C(r,k))
    for j in range(1,min(r,t)):
        for h0 in range(r-j+1):le(row(lambda k,h:((j+1)*(k==j+1)-(t-j)*(k==j))*(h>=h0)),0)
    for k in range(1,r):
        for d0 in range(t):le(row(y=lambda l,d:((k+1)*(l==k+1)-(r-k)*(l==k))*(d>=d0)),0)
    for j in range(1,min(r,t)+1):
        for k in range(1,r+1):
            up=row(lambda l,h:C(h,k)*(l==j),lambda l,d:-C(d,j)*(l==k))
            if j==1 or e==0:eq(up,0)
            else:
                le(up,0)
                le(row(lambda l,h:-C(h,k)*(l==j),lambda l,d:max(0,C(d,j)-e*C(d-2,j-2))*(l==k)),0)
    # Clique moments for each family of exterior induced subgraphs on the
    # common nonneighbors of a fixed k-subset of the independent core.
    # Sum Cauchy-Schwarz over the disjoint union, using order cap t or t-1.
    # For q_j/q_(j-1) use rational tangent a/b: (b q_j-a q_(j-1))^2>=0.
    for k in range(r+1):
        ncap=t if k==0 else t-1
        for j in range(2,min(r-k,t)+1):
            prev=row(lambda l,h:C(h,k)*(l==j-1))
            mid=row(lambda l,h:C(h,k)*(l==j))
            nxt=row(lambda l,h:C(h,k)*(l==j+1))
            slopes={(a,b) for b in range(1,7) for a in range(1,ncap*b//j+1) if gcd(a,b)==1}
            for a,b0 in sorted(slopes):
                le([2*j*j*a*b0*y-j*j*a*a*x-(j*j-1)*b0*b0*z-ncap*b0*b0*y for x,y,z in zip(prev,mid,nxt)],0)
    # Explicit bounds ensure finite support even for rounded LP duals.
    for i,c in enumerate(cap):
        z=[0]*N;z[i]=1;le(z,c)
    return A,B,b,E,d,cap

def certify(n,m,r,e,cert,data):
    A,B,b,E,d,cap=data;lam,u,v=cert
    assert len(lam)==len(A) and len(u)==len(B) and len(v)==len(E)
    assert all(type(z)==int for z in lam+u+v) and any(lam) and min(u)>=0
    delta=[max(0,sum(x*a[i] for x,a in zip(lam,A))-sum(x*a[i] for x,a in zip(u,B))-sum(x*a[i] for x,a in zip(v,E))) for i in range(len(cap))]
    bound=sum(x*C(r,k) for k,x in enumerate(lam,3))+sum(x*y for x,y in zip(u,b))+sum(x*y for x,y in zip(v,d))+sum(x*y for x,y in zip(delta,cap))
    g=0
    for z in lam:g=gcd(g,z)
    return tuple(z//g for z in lam),bound//g

def discover(n,m,r,e,target,data):
    import numpy as np
    from scipy.optimize import linprog
    A,B,b,E,d,cap=data;N=len(cap);K=len(A)
    BB=np.concatenate((np.array(B),np.zeros((len(B),2*K))),axis=1)
    EE=np.concatenate((np.array(E),np.zeros((len(E),2*K))),axis=1)
    EA=np.concatenate((np.array(A),np.eye(K),-np.eye(K)),axis=1)
    sol=linprog([0]*N+[1]*(2*K),A_ub=BB,b_ub=b,A_eq=np.concatenate((EE,EA)),b_eq=d+[target[k]-C(r,k) for k in range(3,r+1)],bounds=(0,None),method='highs')
    if not sol.success:return None,('SOLVER',sol.message)
    if sol.fun<1e-8:return None,('LP_FEASIBLE',sol.fun)
    lam=sol.eqlin.marginals[-K:];u=-sol.ineqlin.marginals;v=-sol.eqlin.marginals[:-K]
    for scale in [100,10000,1000000,1000000000]:
        cert=[[int(round(z*scale)) for z in lam],[max(0,int(round(z*scale))) for z in u],[int(round(z*scale)) for z in v]]
        cut=certify(n,m,r,e,cert,data)
        if sum(x*y for x,y in zip(cut[0],target[3:]))>cut[1]:return cert,cut
    return None,('ROUNDING',sol.fun)

def tighall(n,r,lo,hi,paircuts,cuts):
    while True:
        prev=lo[:],hi[:]
        if not tighten(n,r,lo,hi,paircuts):return False
        for lam,b in cuts:
            terms=[p*(lo[k] if p>0 else hi[k]) for k,p in enumerate(lam,3)]
            s=sum(terms)
            if s>b:return False
            for k,(p,x) in enumerate(zip(lam,terms),3):
                if p>0:hi[k]=min(hi[k],(b-s+x)//p)
                elif p<0:lo[k]=max(lo[k],ceildiv(b-s+x,p))
                if lo[k]>hi[k]:return False
        if prev==(lo,hi):return True

def solve_dual(n,m,r,e,certs,propose=True,limit=1000000):
    problem_data=problem(n,m,r,e)
    if problem_data is None:return 0,0,None,certs
    lo,hi,paircuts=problem_data
    data=None;cuts=[]
    if certs:
        data=model(n,m,r,e);cuts=[certify(n,m,r,e,c,data) for c in certs]
    stack=[(lo,hi)];nodes=stable=0
    while stack:
        lo,hi=stack.pop();nodes+=1
        if nodes>limit:return nodes,stable,('LIMIT',),certs
        if not tighall(n,r,lo,hi,paircuts,cuts):continue
        if corners(tuple(lo),tuple(hi)):stable+=1;continue
        cand=[k for k in range(3,r+1) if lo[k]<hi[k]]
        if not cand:
            if not propose:return nodes,stable,('UNRESOLVED',tuple(lo)),certs
            if data is None:data=model(n,m,r,e)
            cert,cut=discover(n,m,r,e,lo,data)
            if cert is None:return nodes,stable,(cut,tuple(lo)),certs
            cuts.append(cut);certs.append(cert);continue
        k=max(cand,key=lambda j:((hi[j]-lo[j])*10**7//max(1,hi[j]),hi[j]-lo[j],j))
        mid=(lo[k]+hi[k])//2;l=lo.copy();h=hi.copy();l[k]=mid+1;h[k]=mid
        stack.append((l,hi.copy()));stack.append((lo,h))
    return nodes,stable,None,certs

def main():
    import argparse
    if not __debug__:raise RuntimeError('Assertions must be enabled')
    p=argparse.ArgumentParser();p.add_argument('--r',type=int,default=6);p.add_argument('--min-m',type=int,default=31);p.add_argument('--max-m',type=int,default=31);p.add_argument('--nmin',type=int,default=13);p.add_argument('--nmax',type=int,default=50);p.add_argument('--certs',default='degree6_certs.json');p.add_argument('--replay',action='store_true');p.add_argument('--stop',action='store_true');a=p.parse_args()
    try:
        raw=open(a.certs,'rb').read()
        out=json.loads(zlib.decompress(base64.b64decode(raw)) if a.certs.endswith('.b64') else raw)
    except FileNotFoundError:
        if a.replay:raise
        out={}
    def save():
        raw=json.dumps(out,separators=(',',':'),sort_keys=True).encode()
        if a.certs.endswith('.b64'):raw=base64.b64encode(zlib.compress(raw,9))+b'\n'
        open(a.certs,'wb').write(raw)
    r=a.r;total=[0,0,0,0];bad=0;start=time.time()
    for m in range(a.min_m,a.max_m+1):
        ms=[0,0,0,0];mb=0
        for n in range(a.nmin,min(m+1,a.nmax)+1):
            t=n-r
            if t<1 or 2*r*(C(n,2)-m)>(r-1)*n*n:continue
            for e in range(min(C(t,2),m-max(t,r))+1):
                key=f'{n},{m},{r},{e}';certs=out.get(key,[])
                nodes,stable,fail,certs=solve_dual(n,m,r,e,certs,not a.replay)
                if certs:out[key]=certs
                row=[1,nodes,stable,len(certs)];ms=[x+y for x,y in zip(ms,row)];total=[x+y for x,y in zip(total,row)]
                if fail is not None:
                    print('FAIL',key,fail,flush=True);bad+=1;mb+=1
                    if a.stop:
                        if not a.replay:save()
                        return 1
        print('M',m,'CELLS NODES STABLE DUALS',*ms,'BAD',mb,flush=True)
        if not a.replay:save()
    print('TOTAL',*total,'BAD',bad,'TIME',time.time()-start,flush=True)
    return bool(bad)
if __name__=='__main__':raise SystemExit(main())
