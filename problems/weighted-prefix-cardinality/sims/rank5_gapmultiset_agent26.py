"""Exact refined trimmed-core occupancy for all single-candidate extensions."""
import itertools, math, functools
from collections import Counter
import numpy as np

@functools.lru_cache(None)
def partitions(n,low=1):
    if n==0:return ((),)
    return tuple((g,)+tail for g in range(low,n+1) for tail in partitions(n-g,g))

@functools.lru_cache(None)
def profiles(T):
    P=tuple(p for t in range(T+1) for p in partitions(t))
    return P,{p:i for i,p in enumerate(P)}

@functools.lru_cache(None)
def wordinfo(w):
    l=len(w)-len(w.lstrip('b'));r=len(w)-len(w.rstrip('b'))
    a=w.count('a');h=tuple(sorted(len(v) for v in w.strip('b').split('a')[1:-1] if v))
    assert sum(h)==w.count('b')-l-r
    return a,l,r,h

@functools.lru_cache(None)
def shifts(T,h,g):
    P,ix=profiles(T);u=[];v=[]
    q=h+((g,) if g else ())
    s=sum(q)
    for i,p in enumerate(P):
        if sum(p)+s<=T:
            u.append(i);v.append(ix[tuple(sorted(p+q))])
    return np.array(u,dtype=np.intp),np.array(v,dtype=np.intp)

def counts(base,ws,I=12,T=7):
    P,ix=profiles(T);N=len(ws);K=len(P)
    B=[wordinfo(w) for w in base if 'a' in w];W=[wordinfo(w) for w in ws]
    R=max(r for _,_,r,_ in B+W)
    # Batch 0 is base, batch k+1 is base plus candidate k.
    D=np.zeros((N+1,I+1,R+1,K),dtype=np.int64)
    for a,l,r,h in B:
        if a<=I and sum(h)<=T:D[:,a,r,ix[h]]+=1
    for k,(a,l,r,h) in enumerate(W,1):
        if a<=I and sum(h)<=T:D[k,a,r,ix[h]]+=1
    C=np.zeros_like(D)
    # Increasing a-count is a topological ordering (every positive factor adds a's).
    for i in range(1,I+1):
        for a,l,r,h in B:
            if i<=a:continue
            for g in range(l,T-sum(h)+1):
                u,v=shifts(T,h,g)
                D[:,i,r,v]+=C[:,i-a,min(R,g-l),u]
        for k,(a,l,r,h) in enumerate(W,1):
            if i<=a:continue
            for g in range(l,T-sum(h)+1):
                u,v=shifts(T,h,g)
                D[k,i,r,v]+=C[k,i-a,min(R,g-l),u]
        C[:,i,:,:]=np.cumsum(D[:,i,:,:],axis=1)
    return C[:,:,R,:]

def rows(base,ws,I=12,T=7):
    P,_=profiles(T);D=counts(base,ws,I,T)
    C=D[0];A=D[1:]-C
    assert np.all(A>=0)
    for i in range(1,I+1):
        for j,p in enumerate(P):
            m=len(p)
            if m>i-1:cap=0
            else:
                cap=math.factorial(i-1)//math.factorial(i-1-m)
                for n in Counter(p).values():cap//=math.factorial(n)
            rhs=cap-int(C[i,j]);row=A[:,i,j]
            assert rhs>=0 and np.all(row<=rhs),(base,i,p,rhs)
            if int(row.sum())>rhs:yield row,rhs,('gapmultiset',i,p)

if __name__=='__main__':
    from rank5_repeated_occupancy_agent26 import ROOTS,decode,pool,full_counts
    import time
    for root in [1,2,3,4,7,10]:
        base=list(map(decode,ROOTS[root][0]));ws,_=pool(base);t=time.monotonic()
        C=counts(base,ws,12,7);P,_=profiles(7)
        for j,w in enumerate([None]+ws):
            cc=full_counts(base+([w] if w else []),12,7)[2]
            for i in range(1,13):
                for v in range(8):
                    assert cc[i,v]==sum(C[j,i,k] for k,p in enumerate(P) if sum(p)==v)
        rr=list(rows(base,ws,12,7));print(root,len(ws),len(rr),time.monotonic()-t,flush=True)
