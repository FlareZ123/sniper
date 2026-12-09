"""Finite two-colour recurrence certificate for all-order W5 extensions."""
import numpy as np
import sys
from functools import lru_cache
from collections import defaultdict
from gt6_badprime_edge82 import P,N,idx,mul,cert

def cycles(g):
    seen=set();c=[]
    for i in range(6):
        if i not in seen:
            t=[];j=i
            while j not in seen:seen.add(j);t.append(j);j=g[j]
            c.append(tuple(sorted(t)))
    return tuple(c)
INV={g:tuple(g.index(i) for i in range(6)) for g in P}
IDX=np.array([[idx[mul(x,INV[g])] for x in P] for g in P])
CS={g:cycles(g) for g in P}

@lru_cache(None)
def poly(mask):
    B={i for i in range(6) if mask>>i&1};groups=defaultdict(list)
    for i,g in enumerate(P):
        if any(g[j] not in B for j in B):continue
        a=sum(set(c)<=B for c in CS[g]);b=len(CS[g])-a;groups[a,b].append(i)
    assert groups[mask.bit_count(),6-mask.bit_count()]==[idx[tuple(range(6))]]
    return dict(groups)

def act(X,gs,p):
    out=np.zeros_like(X,dtype=np.int32)
    for g in gs:out+=X[:,IDX[g]]
    return (out%p).astype(np.int16)

def complement(A,p):
    # Reduced echelon basis of A and the quotient map K[S6] -> K[S6]/A.
    X=A.copy().astype(np.int16);piv=[];r=0
    for j in range(X.shape[1]):
        q=np.flatnonzero(X[r:,j])
        if not len(q):continue
        q=q[0]+r;X[[r,q]]=X[[q,r]];X[r]=X[r]*pow(int(X[r,j]),-1,p)%p
        sel=np.arange(len(X))!=r;X[sel]=(X[sel]-X[sel,j:j+1]*X[r:r+1])%p
        piv.append(j);r+=1
        if r==len(X):break
    assert r==76
    free=sorted(set(range(X.shape[1]))-set(piv))
    Q=np.zeros((len(free),X.shape[1]),np.int16)
    Q[:,piv]=-X[:,free].T%p;Q[np.arange(len(free)),free]=1
    assert np.all(A.astype(np.int32)@Q.T.astype(np.int32)%p==0)
    return Q

def run(p):
    A,H,D,E=cert(p)
    V=(D.astype(np.int32)@A.astype(np.int32)%p).astype(np.int16)
    zero=np.zeros_like(V)
    @lru_cache(None)
    def val(u,v):
        if u+v<5:return zero
        if u+v==5:return (-1 if u%2 else 1)*V%p
        if u>=6:ds,dt,M=6,0,63
        elif v>=6:ds,dt,M=0,6,0
        else:ds=u;dt=6-ds;M=(1<<ds)-1
        return (-sum((act(val(u-ds+a,v-dt+b),gs,p)
            for (a,b),gs in poly(M).items() if (a,b)!=(ds,dt)),np.zeros_like(V)))%p
    # Outside the 6x6 base grid, the two central monic recurrences preserve A.
    Q=complement(A,p).astype(np.int32)
    for u in range(6):
        for v in range(6):
            assert np.all(val(u,v).astype(np.int32)@Q.T%p==0),(p,u,v)
    checks=0
    for mask in range(64):
        s=mask.bit_count();t=6-s
        if s in (0,6):continue # defining coordinate recurrences
        for i in range(6):
            for j in range(6):
                X=sum((act(val(i+a,j+b),gs,p) for (a,b),gs in poly(mask).items()),np.zeros_like(V))%p
                assert not X.any(),(p,mask,i,j)
                checks+=1
    assert checks==2232
    print('PASS p=%d Ddim=%d, 36 base memberships and %d mixed recurrence checks'%(p,len(D),checks),flush=True)
if __name__=='__main__':
    for p in ([int(sys.argv[1])] if len(sys.argv)>1 else [2,3,5]):run(p)
