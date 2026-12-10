#!/usr/bin/env python3
"""Independent exact enumeration of abstract cross tensors for (2,4,r), r=3,4.
Run: python3 rank2_basis27.py cases.txt; g++ -O3 -std=c++17 rank2_basis27.cpp -o rank2; ./rank2 cases.txt.
Requires numpy, uses only integer arithmetic modulo 5. No finite ranges are skipped.
"""
import itertools as it
import sys
from collections import Counter
import numpy as np


def solve(A,b,n):
    m=np.array([list(x)+[y] for x,y in zip(A,b)],dtype=np.int16).reshape((-1,n+1))%5
    piv=[]; t=0
    for j in range(n):
        q=np.flatnonzero(m[t:,j])
        if not len(q): continue
        q=t+q[0]; m[[q,t]]=m[[t,q]];m[t]=(m[t]*pow(int(m[t,j]),-1,5))%5
        h=np.flatnonzero(m[:,j]);h=h[h!=t];m[h]=(m[h]-m[h,j,None]*m[t])%5
        piv.append(j);t+=1
        if t==len(m): break
    if np.any(m[t:,-1]): return None
    free=[j for j in range(n) if j not in piv]; x=np.zeros(n,dtype=np.int16);x[piv]=m[:t,-1]; U=np.zeros((len(free),n),dtype=np.int16)
    for i,j in enumerate(free):U[i,j]=1;U[i,piv]=-m[:t,j]%5
    return x,U


def normalize(row,r):
    for J in it.combinations(range(4),r):
        M=np.array([row[i] for i in J],dtype=np.int16).T
        if len(solve(M,[0]*r,r)[1])==0:
            return tuple(tuple(solve(M,x,r)[0].tolist()) for x in row)
    return None


def local_ok(row,r):
    if len(set(row))<3:return False
    if any(v!=w and all((v[i]*w[j]-v[j]*w[i])%5==0 for i,j in it.combinations(range(r),2)) for v,w in it.combinations(row,2)):return False
    triples=list(it.combinations_with_replacement(range(r),3));m=[]
    for J in it.combinations(range(4),3):
        a,b,c=(row[j] for j in J);z=[0]*len(triples)
        for i,j,k in it.product(range(r),repeat=3):z[triples.index(tuple(sorted((i,j,k))))]+=a[i]*b[j]*c[k]
        m.append(z)
    return solve(m,[1]*4,len(triples)) is not None


def local_types(r):
    E=list(map(tuple,np.eye(r,dtype=np.int16)));V=[x for x in it.product(range(5),repeat=r) if any(x)];rows=set()
    # Any row has an independent r-subset; choose it as basis and enumerate the other positions.
    for J in it.combinations(range(4),r):
        for rest in it.product(V,repeat=4-r):
            v=iter(rest); row=tuple(E[J.index(i)] if i in J else next(v) for i in range(4))
            if local_ok(row,r):rows.add(normalize(row,r))
    return sorted(rows)


def cross(A,B,C):
    n=len(A[0])*len(B[0])*len(C[0]);
    def mon(i,j,k):return np.einsum('a,b,c->abc',A[i],B[j],C[k]).reshape(-1)%5
    R=[];b=[]
    for i,j in it.product(range(4),repeat=2):R.append(mon(i,j,i^j));b.append(1)
    for j,k in it.product(range(4),repeat=2):R.append(sum(mon(h,j^h,k^h) for h in range(4))%5);b.append(2)
    return solve(R,b,n)


def main(path):
    arows=local_types(2);cs=local_types(3);assert len(arows)==288 and len(cs)==134
    A=[a for a in arows if a==min(normalize(tuple(a[i] for i in p),2) for p in it.permutations(range(4)))];assert len(A)==20
    E4=np.eye(4,dtype=np.int16); total=Counter()
    with open(path,'w') as f:
        for r,rows in [(3,cs),(4,[tuple(map(tuple,E4))])]:
            for a,c in it.product(A,rows):
                s=cross(np.array(a),E4,np.array(c))
                if s is None:total[r,'inconsistent']+=1;continue
                x,U=s;total[r,len(U)]+=1
                for v in it.product(range(5),repeat=len(U)):
                    K=(x+np.array(v,dtype=np.int16)@U)%5
                    f.write(' '.join(map(str,[r,*np.array(a).reshape(-1),*np.array(c).reshape(-1),*K]))+'\n')
    print('abstract systems',sorted(total.items(),key=str));print('cross assignments', {r:sum(v*5**k for (rr,k),v in total.items() if rr==r and isinstance(k,int)) for r in (3,4)})

if __name__=='__main__':main(sys.argv[1])
