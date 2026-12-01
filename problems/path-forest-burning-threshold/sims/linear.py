#!/usr/bin/env python3
"""Construct exact odd partitions for path demands >=3364*n (n>=8).
Uses the parity-prefix and mixed-gap block primitives of the comb checker.
"""
from pathlib import Path
from sys import path
from math import isqrt
from random import Random
path.insert(0,str(Path(__file__).resolve().parents[2]/'comb-burning-greedy'/'sims'))
from comb_constant_agent19 import prefix,pack_block

def balanced_round(z,q):
    w=[a//q for a in z];need=-sum(w)
    assert 0<=need<len(z) and sum(z)==0
    I=sorted(range(len(z)),key=lambda i:z[i]%q,reverse=True)
    for i in I[:need]:w[i]+=1
    r=[a-q*b for a,b in zip(z,w)]
    assert sum(w)==sum(r)==0 and max(r)-min(r)<=q
    return w,r

def centered_path(z):
    P=max(z);N=-min(z);assert P>=0 and N>=0 and sum(z)==0
    pos=[i for i,x in enumerate(z) if x>0];neg=[i for i,x in enumerate(z) if x<0];zero=[i for i,x in enumerate(z) if x==0]
    order=[];s=0
    while pos or neg:
        choosepos=2*s<=N-P
        stack=pos if choosepos and pos or not neg else neg
        i=stack.pop();order.append(i);s+=z[i]
        assert 2*abs(s)<=P+N,(z,s,P,N)
    assert s==0
    order+=zero;flows=[];s=0
    for a,b in zip(order,order[1:]):
        s+=z[a]
        flows.append((b,a,s) if s>0 else (a,b,-s))
    assert len(flows)==len(z)-1
    return order,flows

def pairband(q,n,J,w,G):
    _,flows=centered_path(w)
    B=[[[q+2*n*b+i,q+2*n*b+2*n-1-i] for i in range(n)] for b in range(J)]
    used=[set() for _ in range(n)]
    for d,r,h in flows:
        if not h:continue
        starts=[b for b in range(J-h) if b+h not in used[d] and b not in used[r]]
        assert starts,(J,h,used[d],used[r]);b=starts[0]
        B[b+h][d],B[b][r]=B[b][r],B[b+h][d]
        used[d].add(b+h);used[r].add(b)
    for b in B:
        for i,pair in enumerate(b):G[i]+=pair

def crossband(q,n,J,w,G):
    order,flows=centered_path(w)
    slot=[0]*n
    for j,i in enumerate(order):slot[i]=j//2 if j%2==0 else n-1-j//2
    assert sorted(slot)==list(range(n))
    B=[[[q+2*n*b+s,q+2*n*b+2*n-1-s] for s in slot] for b in range(J)]
    usedlo=[set() for _ in range(n)];usedhi=[set() for _ in range(n)];err=[0]*n
    for d,r,h in flows:
        if not h:continue
        assert h<=2
        delta=slot[d]+slot[r]-(n-1);assert delta in (0,1)
        for t in range(h):
            starts=[b for b in range(J-1) if b+1 not in usedlo[d] and b not in usedhi[r]]
            assert starts,(J,d,r,usedlo[d],usedhi[r]);b=starts[0]
            B[b+1][d][0],B[b][r][1]=B[b][r][1],B[b+1][d][0]
            usedlo[d].add(b+1);usedhi[r].add(b);err[d]-=delta;err[r]+=delta
    assert sum(err)==0 and max(map(abs,err))<=2
    for b in B:
        for i,pair in enumerate(b):G[i]+=pair
    return err

def near_partition(L,A):
    n=len(A);B=L//n
    assert L==B*n and n>=8 and B in (52,58) and (B==58 or n>=14)
    assert sum(A)==L*L and min(A)>=0 and max(A)-min(A)<=(2*B+4)*n
    o=sum(a%2 for a in A);q=o+(L-o)%(2*n)
    G,b=prefix(q,A);E=(L*L-q*q)//n;K=(L-q)//(2*n)
    z=[(a-E-x)//2 for a,x in zip(A,b)];assert sum(z)==0
    w,r=balanced_round(z,4*n)
    _,flows=centered_path(w);J=max((h for _,_,h in flows),default=0)+2
    pairband(q,n,J,w,G);used=J
    w,r=balanced_round(r,n)
    err=crossband(q+2*n*used,n,6,w,G);used+=6
    r=[a-e for a,e in zip(r,err)];assert max(r)-min(r)<=n+4 and sum(r)==0
    _,flows=centered_path(r);g=n//2+2;m=(n-g+3)//4
    assert all(h<=g for _,_,h in flows) and m>0
    for parity in (0,1):
        mat=[(a,b,h) for a,b,h in flows[parity::2] if h]
        for i in range(0,len(mat),m):
            assert used<K
            pack_block(q+2*n*used,n,mat[i:i+m],G);used+=1
    assert used<=K,(used,K,n,B)
    for k in range(used,K):pack_block(q+2*n*k,n,[],G)
    seen=bytearray(L)
    for i,pair in enumerate(G):
        assert sum(2*r+1 for r in pair)==A[i]
        for r in pair:assert 0<=r<L and not seen[r];seen[r]=1
    assert all(seen)
    return G,used,K

def forest(A):
    n=len(A);B=52 if n>=14 else 58;L=B*n;m=isqrt(sum(A))
    assert n>=8 and min(A)>=B*B*n and sum(A)==m*m and m>=L
    A=list(A);G=[[] for _ in A]
    from heapq import heapify,heappop,heappush
    H=[(-a,i) for i,a in enumerate(A)];heapify(H)
    for k in range(m,L,-1):
        v,i=heappop(H);A[i]=-v-(2*k-1);assert A[i]>=0
        G[i].append(k-1);heappush(H,(-A[i],i))
    assert sum(A)==L*L and max(A)-min(A)<=(2*B+4)*n
    Q,used,K=near_partition(L,A)
    for i,g in enumerate(Q):G[i]+=g
    return G,used,K

def test():
    rng=Random(19);mx=0;cnt=0
    for n in list(range(8,101))+[128,257,1000]:
        B=52 if n>=14 else 58;L=B*n
        for k in range(10):
            z=[rng.randrange((2*B+4)*n) for _ in range(n)]
            a,e=divmod(L*L-sum(z),n);A=[a+x+(i<e) for i,x in enumerate(z)]
            G,u,K=near_partition(L,A);mx=max(mx,u);cnt+=1
        for k in range(5):
            m=L+rng.randrange(0,4*n);A=[B*B*n]*n;remain=m*m-sum(A)
            if k==0:A[0]+=remain
            else:
                for i in range(n-1):
                    d=rng.randrange(remain+1);A[i]+=d;remain-=d
                A[-1]+=remain
            G,u,K=forest(A);seen=bytearray(m)
            for i,g in enumerate(G):
                assert sum(2*r+1 for r in g)==A[i]
                for r in g:assert 0<=r<m and not seen[r];seen[r]=1
            assert all(seen);mx=max(mx,u);cnt+=1
    print('exact partition checks',cnt,'max correction blocks',mx,flush=True)

if __name__=='__main__':test()
