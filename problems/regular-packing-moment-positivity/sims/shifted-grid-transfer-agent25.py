#!/usr/bin/env python3
"""Exact direct/fast gap transfer for alternating prefix/suffix regular packings."""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from math import comb,prod

def moments(h,v,R,fast=True):
    m=len(h); assert len(v)==m-1
    c=tuple(v[i]+1+h[i+1] for i in range(m-1))
    D={c:1}; ans=[1]
    for _ in range(R):
        for i in range(m-1):
            if not fast:
                E=defaultdict(int)
                for a,f in D.items():
                    k=a[i]
                    for l in range(k+1):
                        b=list(a);b[i]=k-l+c[i]
                        if i:b[i-1]+=l
                        E[tuple(b)]+=f*comb(l+h[i],h[i])*comb(k-l+v[i],v[i])
            else:
                lines=defaultdict(dict);E={}
                if i==0:
                    for a,f in D.items():lines[a[1:]][a[0]]=f
                    for rest,line in lines.items():
                        M=max(line);z=[line.get(k,0) for k in range(M+1)]
                        for k in range(h[0]+1):
                            for j in range(M-1,-1,-1):z[j]+=z[j+1]
                        for j,f in enumerate(z):
                            if f:E[(j+c[0],)+rest]=f*comb(j+v[0],v[0])
                else:
                    for a,f in D.items():
                        key=a[:i-1]+(a[i-1]+a[i],)+a[i+1:]
                        lines[key][a[i-1]]=f
                    for key,line in lines.items():
                        M=key[i-1];z=[line.get(k,0) for k in range(M+1)]
                        for k in range(h[i]+1):
                            for j in range(1,M+1):z[j]+=z[j-1]
                        for j,f in enumerate(z):
                            if f:E[key[:i-1]+(j,M-j+c[i])+key[i:]]=f*comb(M-j+v[i],v[i])
            D=E
        ans.append(sum(D.values()))
    return ans

def ideals(h,v,j):
    m=len(h);nodes={(i,q):i*(j+1)+q for i in range(m) for q in range(j+1)}
    pred=[0]*len(nodes)
    def chain(a,b,k):
        x=nodes[a];y=nodes[b]
        for _ in range(k):pred.append(1<<x);x=len(pred)-1
        pred[y]|=1<<x
    for q in range(j):
        for i in range(m):
            chain((i,q),(i,q+1),h[i])
            if i<m-1:chain((i,q+1),(i+1,q),v[i])
    N=len(pred);full=(1<<N)-1
    @lru_cache(None)
    def rec(S):
        if S==full:return 1
        return sum(rec(S|(1<<i)) for i,p in enumerate(pred) if not(S>>i&1) and p&S==p)
    return rec(0)

def det(M):
    M=[list(r) for r in M];n=len(M);sign=1;prev=1
    for k in range(n-1):
        if M[k][k]==0:
            j=next((j for j in range(k+1,n) if M[j][k]),None)
            if j is None:return 0
            M[k],M[j]=M[j],M[k];sign=-sign
        p=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z=M[i][j]*p-M[i][k]*M[k][j];assert z%prev==0
                M[i][j]=z//prev
        prev=p
        for i in range(k+1,n):M[i][k]=0
    return sign*M[-1][-1]

def hausdorff(A,Lnum,Lden=1):
    z=[a*Lden**n*Lnum**(len(A)-1-n) for n,a in enumerate(A)]
    out=[]
    while z:
        out.append(min(z));z=[a-b for a,b in zip(z,z[1:])]
    return out

if __name__=='__main__':
    tested=0
    for m in (2,3):
        for z in product(range(2),repeat=2*m-1):
            h=z[::2];v=z[1::2]
            assert moments(h,v,3)==moments(h,v,3,False)==[ideals(h,v,j) for j in range(1,5)]
            tested+=1
    for m in (4,5):
        h=(0,)*m;v=(0,)*(m-1)
        assert moments(h,v,4)==[ideals(h,v,j) for j in range(1,6)]
        tested+=1
    print('independent agreement on',tested,'parameter sets')
    for h in [(0,0,0),(0,1,0),(0,2,0),(1,0,0),(2,0,1),(3,1,2),(4,0,4),(0,4,0)]:
        A=moments(h,[0,0],100);a=[x+1 for x in h];d=sum(a)
        assert min(hausdorff(A,d**d,prod(x**x for x in a)))>0
        print('Hausdorff differences through degree 100:',h,flush=True)
    tested=0
    for z in product(range(3),repeat=5):
        if z>z[::-1]:continue
        A=moments(z[::2],z[1::2],14)
        for e in (0,1):
            for k in range(1,(len(A)+1-e)//2+1):
                assert det([[A[i+j+e] for j in range(k)] for i in range(k)])>0
        tested+=1
    assert tested==135
    print('m=3 reversal orbits, all leading minors through moment 14:',tested)
