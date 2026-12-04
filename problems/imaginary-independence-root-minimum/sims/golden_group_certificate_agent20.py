"""LP proposes certificates; acceptance uses only exact Python integer arithmetic."""
import numpy as np
from scipy.optimize import linprog
import time

def cert_bound(M,t,c,res):
    # First row all ones. Repair rounded dual by reducing its intercept.
    for scale in (10**6,10**9,10**12):
        q=[int(round(float(x)*scale)) for x in res]
        bound=sum(abs(q[k])*int(np.max(np.abs(M[k]))) for k in range(len(q)))+scale*int(np.max(np.abs(c)))
        if bound<2**62:
            excess=int(np.max(np.asarray(q,dtype=np.int64)@M-scale*c))
        else:
            excess=max(sum(q[k]*int(M[k,i]) for k in range(len(q)))-scale*int(c[i]) for i in range(M.shape[1]))
        q[0]-=max(0,excess)
        num=sum(q[k]*int(t[k]) for k in range(len(q)))
        yield q,scale,num

def make_bound(M,t,c,z):
    best=None
    for q,S,num in cert_bound(M,t,c,z.eqlin.marginals):
        if best is None or num*best[1]>best[2]*S:best=(q,S,num)
    q,S,num=best
    return [q,S],-(-num//S)

def farkas(M,t):
    z=linprog(-t.astype(float),A_ub=M.T,b_ub=np.zeros(M.shape[1]),bounds=[(-1,1)]*M.shape[0],method='highs')
    if not z.success:return None
    for q,S,num in cert_bound(M,t,np.zeros(M.shape[1],int),z.x):
        if num>0:return ['F',q]
    return None

def group_candidates(M,baseV,x):
    n=M.shape[1];seen={tuple(row) for row in M}
    directions=[(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1),(5,0,-2,0),(0,3,0,-1),(5,-2,-2,1),(3,3,-1,-1),(8,0,-3,0),(0,8,0,-3)]
    for g in directions:
        y=np.array(g,dtype=np.int64)@baseV;vals=np.unique(y);inds=np.argsort(np.diff(vals))[::-1][:6]
        for i in inds:
            h=int(vals[i]);c=(y<=h).astype(np.int64);key=tuple(c)
            if key in seen:continue
            seen.add(key)
            yield [list(g),h],c,abs(float(c@x)-round(float(c@x)))
    for j in np.argsort(np.abs(x-np.rint(x)))[::-1]:
        if abs(x[j]-round(x[j]))<1e-7:break
        c=np.zeros(n,dtype=np.int64);c[j]=1
        if tuple(c) not in seen:yield ['I',int(j)],c,abs(x[j]-round(x[j]))

def solve(V,t0,maxnodes=300,limit=15):
    V=np.asarray(V,dtype=np.int64);t0=np.asarray(t0,dtype=np.int64);M0=np.vstack([np.ones(V.shape[1],dtype=np.int64),V]);nodes=0;start=time.monotonic()
    def dfs(M,t,depth):
        nonlocal nodes
        nodes+=1
        if nodes>maxnodes or time.monotonic()-start>limit:return None
        z=linprog(np.zeros(M.shape[1]),A_eq=M,b_eq=t,bounds=(0,None),method='highs')
        if not z.success:return farkas(M,t)
        xr=np.rint(z.x).astype(np.int64)
        if np.all(M@xr==t) and np.all(xr>=0):return ['W',xr.tolist()]
        candidates=list(group_candidates(M,V,z.x));candidates.sort(key=lambda a:a[2],reverse=True)
        best=None
        for spec,c,f in candidates[:36]:
            lo=linprog(c,A_eq=M,b_eq=t,bounds=(0,None),method='highs')
            hi=linprog(-c,A_eq=M,b_eq=t,bounds=(0,None),method='highs')
            if not lo.success or not hi.success:continue
            L,l=make_bound(M,t,c,lo);H,neg_h=make_bound(M,t,-c,hi);h=-neg_h
            l=max(0,l);h=min(int(t[0]),h)
            if l>h:return ['B',spec,L,H,[]]
            if abs(lo.fun+hi.fun)<1e-8 and abs(lo.fun-round(lo.fun))<1e-8:continue
            score=(h-l,-f)
            if best is None or score<best[0]:best=(score,spec,c,L,H,l,h)
            if h==l:break
        if best is None:return None
        _,spec,c,L,H,l,h=best;children=[]
        for k in range(l,h+1):
            child=dfs(np.vstack([M,c]),np.r_[t,k],depth+1)
            if child is None:return None
            if child[0]=='W':return child
            children.append(child)
        return ['B',spec,L,H,children]
    result=dfs(M0,t0,0)
    return result,nodes,time.monotonic()-start

def verify(V,t,tree):
    """Check all inequalities, integer intervals and children, without solver calls."""
    V=[tuple(map(int,v)) for v in V];t=tuple(map(int,t));M=[(1,*v) for v in V];n=len(V)
    def dot(a,b):return sum(x*y for x,y in zip(a,b))
    def ints(a):return all(type(x) is int for x in a)
    def rec(M,t,T):
        if T[0]=='F':
            q=T[1];return len(q)==len(t) and ints(q) and all(dot(q,m)<=0 for m in M) and dot(q,t)>0
        if T[0]!='B':return False
        _,spec,L,H,children=T
        if spec[0]=='I':
            assert type(spec[1]) is int and 0<=spec[1]<n
            c=[int(i==spec[1]) for i in range(n)]
        else:
            g,h=spec;assert len(g)==4 and ints(g) and type(h) is int
            c=[int(dot(g,v)<=h) for v in V]
        def bound(cert,sign):
            q,S=cert;assert type(S) is int and S>0 and len(q)==len(t) and ints(q)
            assert all(dot(q,m)<=S*sign*ci for m,ci in zip(M,c))
            return -(-dot(q,t)//S)
        l=max(0,bound(L,1));h=min(t[0],-bound(H,-1))
        assert len(children)==max(0,h-l+1)
        return all(rec([(*m,ci) for m,ci in zip(M,c)],(*t,k),child) for k,child in zip(range(l,h+1),children))
    return rec(M,t,tree)
