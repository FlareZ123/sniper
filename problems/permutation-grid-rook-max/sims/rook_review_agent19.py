#!/usr/bin/env python3
"""Independent exact lower-bound certificate for Lewis--Won Conj. 3.14.
NumPy/SciPy propose a witness; all certificate conditions and log bounds
are integer-checked. No use of prior author/checker code.
"""
import argparse
import math
from collections import Counter
from functools import lru_cache
import numpy as np
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_bipartite_matching, connected_components, maximum_flow


def incidence(w):
    n=len(w)
    assert sorted(w)==list(range(n))
    inv=np.argsort(w).tolist()
    # Enumerate literal maximal row and column white intervals.
    H=[(i,l,r) for i in range(n) for l,r in [(0,w[i]),(w[i]+1,n)] if l<r]
    V=[(j,l,r) for j in range(n) for l,r in [(0,inv[j]),(inv[j]+1,n)] if l<r]
    down={(i,j):b for b,(j,l,r) in enumerate(V) for i in range(l,r)}
    edges=[(a,down[i,j]) for a,(i,l,r) in enumerate(H) for j in range(l,r)]
    N=2*n-2
    assert len(H)==len(V)==N and len(edges)==len(set(edges))==n*(n-1)
    return N,edges


def proposal(w,K=100000,bethe=False):
    N,edges=incidence(w)
    r,c=np.array(edges,dtype=np.int64).T
    A=csr_matrix((np.ones(len(r)),(r,c)),shape=(N,N))
    # Relabel columns by a perfect matching; alternating SCCs retain
    # all edges usable in perfect matchings. Only final feasibility matters.
    mate=maximum_bipartite_matching(A,perm_type='column')
    assert sorted(mate.tolist())==list(range(N))
    labels=connected_components(A[:,mate],connection='strong')[1]
    keep=labels[r]==labels[np.argsort(mate)[c]]
    r,c=r[keep],c[keep]
    v=np.ones(len(r))
    def sums(idx,a): return np.bincount(idx,weights=a,minlength=N)
    for _ in range(1200):
        v/=sums(r,v)[r]
        v/=sums(c,v)[c]
    if bethe:
        for _ in range(40):
            base=1/np.maximum(1-v,1e-10)
            # Preserve approximate row/column scaling through each update.
            for k in range(120):
                base/=sums(r,base)[r]
                base/=sums(c,base)[c]
            v=base
    # Strictly downward rounding. Unit capacities on residual edges
    # avoid concentrating a rounding correction into a few entries.
    v/=max(1.0,float(sums(r,v).max()),float(sums(c,v).max()))
    z=np.floor(K*v).astype(np.int64)
    def totals(idx,z):
        out=np.zeros(N,dtype=np.int64);np.add.at(out,idx,z);return out
    R=K-totals(r,z);C=K-totals(c,z)
    assert R.min()>=0 and C.min()>=0 and int(R.sum())==int(C.sum())
    src=2*N; sink=src+1
    rr=np.concatenate((np.full(N,src),r,np.arange(N)+N))
    cc=np.concatenate((np.arange(N),c+N,np.full(N,sink)))
    for cap in (1,2,5,20,K):
        flow=maximum_flow(csr_matrix((np.concatenate((R,np.full(len(r),cap),C)),(rr,cc)),shape=(sink+1,sink+1)),src,sink)
        if flow.flow_value==int(R.sum()):break
    assert flow.flow_value==int(R.sum())
    z+=np.asarray(flow.flow[r,c+N]).ravel()
    # Independent Python-integer validation, including support.
    support=set(edges);rows=[0]*N;cols=[0]*N;h=Counter();seen=set()
    for a,b,t in zip(r,c,z):
        a,b,t=int(a),int(b),int(t)
        assert (a,b) in support and (a,b) not in seen and 0<=t<=K
        seen.add((a,b));rows[a]+=t;cols[b]+=t
        if t:h[t]+=1
    assert rows==cols==[K]*N and sum(t*v for t,v in h.items())==N*K
    return h,len(edges),len(seen),cap,int(R.sum())


def layered(n):
    # Surjection counts T(m,k), recurrence T(m,k)=k(T(m-1,k)+T(m-1,k-1)).
    T=[1]; results=[]
    for m in range(1,n//2+1):
        T=[0]+[k*((T[k] if k<len(T) else 0)+T[k-1]) for k in range(1,m+1)]
        results.append(sum((T[k]*k**(n-2*m))**2 for k in range(1,m+1)))
    return max(results),results.index(max(results))+1

# Integer enclosure of natural logs via a fixed-point atanh series.
# ln(x)=k ln 2+ln(x/2**k), each argument in [1,2].
S=10**14
TERMS=18

def ceildiv(x,y):return -(-x//y)

def unit(a,b):
    assert b<=a<=2*b
    u,v=a-b,a+b
    # Iteratively maintain a fixed-point interval for t^(2j+1).
    l=S*u//v;h=ceildiv(S*u,v)
    low=high=0
    for j in range(TERMS):
        low+=2*l//(2*j+1);high+=ceildiv(2*h,2*j+1)
        l=l*u*u//(v*v);h=ceildiv(h*u*u,v*v)
    # Remainder <= 2*t^(2J+1)/(2J+1)/(1-t*t).
    high+=ceildiv(2*h*v*v,(2*TERMS+1)*(v*v-u*u))
    return low,high

LN2=unit(2,1)
@lru_cache(maxsize=None)
def logs(x):
    assert x>0
    k=x.bit_length()-1
    l,h=unit(x,1<<k)
    return k*LN2[0]+l,k*LN2[1]+h


def gap(n,K,h):
    N=2*n-2;L,m=layered(n)
    E=sum(count*t*(logs(K)[0]-logs(t)[1]) for t,count in h.items() if t<K)
    V=E+K*(sum(logs(i)[0] for i in range(1,N+1))-N*logs(N)[1]-logs(L)[1])
    B=E+sum(count*(K-t)*(logs(K-t)[0]-logs(K)[1]) for t,count in h.items() if t<K)-K*logs(L)[1]
    return m,len(str(L)),E,V,B


def run(n,a,K,bethe=False):
    assert math.gcd(n,a)==1
    h,all_edges,used,cap,fill=proposal([i*a%n for i in range(n)],K,bethe)
    m,digits,E,V,B=gap(n,K,h)
    print(dict(n=n,multiplier=a,K=K,edges=all_edges,support=used,rounding_capacity=cap,flow=fill,positive_edges=sum(h.values()),layer_max_m=m,layer_digits=digits,entropy_lower_scaled=E,vdw_gap_scaled=V,bethe_gap_scaled=B,scale=S*K),flush=True)
    return V,B

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int,nargs='?',default=601);p.add_argument('a',type=int,nargs='?',default=137);p.add_argument('--K',type=int,default=100000);p.add_argument('--bethe',action='store_true');args=p.parse_args()
    V,B=run(args.n,args.a,args.K,args.bethe)
    if (args.n,args.a)==(601,137):assert V>90*S*args.K
    if (args.n,args.a)==(268,111) and args.bethe:assert B>0
