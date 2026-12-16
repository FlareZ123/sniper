#!/usr/bin/env python3
# Exact character-column verifier and exploratory separating-weight generator.
import itertools as it, math, sys, json, time
from collections import Counter, defaultdict
from functools import lru_cache
import numpy as np
from scipy.optimize import linprog
from RankTen2248Verify53 import cases, profiles
N=1024; E=32

def multi(ds,degree):
    if not ds:
        yield ()
    else:
        for k in range(min(ds[0],degree)+1):
            for tail in multi(ds[1:],degree-k): yield (k,)+tail
@lru_cache(None)
def K(n,j,w):
    return sum((-1)**i*math.comb(w,i)*math.comb(n-w,j-i) for i in range(max(0,j-n+w),min(j,w)+1))

def cols(a,b,p,img):
    k=max(p)+1; t=sum(j%2 for j in p); R=E+t-k*k+k%2
    if R<0: return [],[],[]
    cs=Counter(p); lev=sorted(cs); ds=(k-1,a-k,b-k)+tuple(cs[j]-(j==k-1) for j in lev)
    Z=defaultdict(list)
    for w in it.product(*(range(s+1) for s in ds[3:])):
        z=E-2*sum(j*i for j,i in zip(lev,w)); n=sum(i for j,i in zip(lev,w) if j%2)
        if n%2:continue
        tau=t-2*n
        Z[z].append((w,tau))
    out=[]
    for c,aa,bb in it.product(*(range(s+1) for s in ds[:3])):
        u=a-2*(c+aa);v=b-2*(c+bb); z=u*v
        # All full-span exclusions independently justified for (22,48).
        if (a,b)==(22,48) and (abs(u)==a or abs(v)==b):continue
        cell=((c+aa)%2)+2*((c+bb)%2)
        if cell not in img:continue
        C=k-2*c
        for w,tau in Z.get(z,()):
            G=z+tau-C*C+k%2
            if abs(G)>R:continue
            out.append((c,aa,bb)+w)
    return ds,lev,out

def rowdata(a,b,p,img,deg,ds,lev,columns,weighted=2):
    k=max(p)+1;t=sum(j%2 for j in p); R=E+t-k*k+k%2
    X=np.array(columns,dtype=np.int64).T
    if len(columns)==0:X=np.zeros((len(ds),0),dtype=np.int64)
    # append principal for exact subtraction
    X=np.concatenate((X,np.zeros((len(ds),1),dtype=np.int64)),axis=1)
    u=a-2*(X[0]+X[1]);v=b-2*(X[0]+X[2]);z=E-2*sum(j*X[i+3] for i,j in enumerate(lev));tau=t-2*sum(X[i+3] for i,j in enumerate(lev) if j%2)
    c=k-2*X[0]; g=z+tau-c*c+k%2
    cell=(X[0]+X[1])%2+2*((X[0]+X[2])%2)
    names=[];rows=[];rhs=[];eq=[]
    def add(name,f,target,equal):
        names.append(name); rows.append(np.asarray(f[:-1],dtype=np.int64));rhs.append(int(target-f[-1]));eq.append(equal)
    add(('count',),np.ones(X.shape[1],dtype=np.int64),N,True)
    for i in img:
        add(('cell',i),(cell==i).astype(np.int64),N//len(img),True)
    # Valid exact first/second and higher nonnegative distinct-element character moments.
    tables=[[np.array([K(n,j,w) for w in range(n+1)],dtype=np.int64)[X[i]] for j in range(min(deg,n)+1)] for i,n in enumerate(ds)]
    for m in multi(ds,deg):
        d=sum(m)
        if d==0:continue
        f=np.ones(X.shape[1],dtype=np.int64)
        for i,j in enumerate(m):
            if j:f*=tables[i][j]
        ids=[i for i,j in enumerate(m) if j]
        # disjoint within A/B three groups, or among excess-level groups.
        exact=d==1 or (d==2 and (len(ids)==1 or max(ids)<3 or min(ids)>=3))
        add(('K',)+m,f,0,exact)
        if d<=weighted:add(('G',)+m,f*g,0,False)
        # Nonnegative group-selection moments weighted by each factor's parity convolution.
        if d<=weighted and t:
            add(('AO',)+m,f*u*tau,0,False)
            add(('BO',)+m,f*v*tau,0,False)
        # subgroup moments count selections in span of XOR vectors, nonnegative.
        if d<=weighted and len(img)>1:
            for bit in (1,2,3):
                if any((bit&i).bit_count()%2 for i in img):
                    add(('sub',bit)+m,f*np.array([(bit&int(i)).bit_count()%2==0 for i in cell],dtype=np.int64),0,False)
    add(('G0',),g,0,True)
    # principal r(0) = k; nonprincipal z is UV, principal UV=ab.
    add(('R0',),u*v,N*k,True)
    for i,j in enumerate(lev):
        add(('PD',j),u*v*(ds[i+3]-2*X[i+3]),N*(j+1)*ds[i+3],True)
    # exact sum of A*O over B and B*O over A.
    add(('AO_B',),u*v*tau,N*sum(j+1 for j in p if j%2),True)
    return names,np.array(rows,dtype=np.int64),np.array(rhs,dtype=np.int64),np.array(eq,dtype=bool)

def cert(names,M,b,eq):
    # Solve exact-integer cert search using scaled reals, then round and verify.
    if M.shape[1]==0:return {"weights":[[list(names[0]),-1]]} # no columns; fix below
    sc=np.maximum(1,np.maximum(np.max(np.abs(M),axis=1),np.abs(b)/N))
    C=M/sc[:,None];d=b/sc
    # Direct dual; scale to moderate RHS. On any nonnegative histogram impossible if gap>0.
    bounds=[(-1,1) if e else (0,1) for e in eq]
    r=linprog(-d,A_ub=C.T,b_ub=np.zeros(M.shape[1]),bounds=bounds,method='highs',options={'time_limit':30.0})
    if not r.success or r.fun>=-1e-5:return None
    for scale in [10**6,10**9,10**12]:
        w=np.rint(r.x/sc*scale).astype(np.int64)
        # exact int64 when safe, otherwise object. 1e12 could overflow large K, use Python.
        wm=w.astype(object) @ M.astype(object) if max(abs(int(i)) for i in w)*max(1,int(np.max(abs(M))))*len(w)>2**62 else w@M
        hi=max(0,max(map(int,wm)))
        w[0]-=hi
        gap=sum(int(x)*int(y) for x,y in zip(w,b))
        if gap>0 and all(int(w[i])>=0 for i,e in enumerate(eq) if not e):
            assert all(int(x)<=0 for x in (w.astype(object)@M.astype(object)))
            return {'weights':[[list(n),int(v)] for n,v in zip(names,w) if v], 'gap':gap}
    return None

def run(path,first=0,last=489):
    a,b=22,48
    C=cases()
    with open(path,'w') as f:
        for idx in range(first,last):
            p,img=C[idx]
            d=4 if idx in (332,347,368) else 3
            wd=3 if idx in (332,368) else 2
            ds,lev,columns=cols(a,b,p,img)
            if not columns: raise RuntimeError(f'unexpected empty columns: {idx}')
            names,M,rhs,eq=rowdata(a,b,p,img,d,ds,lev,columns,wd)
            w=cert(names,M,rhs,eq)
            if w is None:raise RuntimeError(f'no exact certificate: {idx}')
            r={'idx':idx,'p':p,'img':img,'columns':len(columns),'status':'closed','degree':d,'weighted_degree':wd,'cert':w}
            f.write(json.dumps(r,separators=(',',':'),sort_keys=True)+'\n');f.flush()
            if idx%25==0:print('closed',idx,flush=True)
if __name__=='__main__':run(sys.argv[1],*map(int,sys.argv[2:]))
