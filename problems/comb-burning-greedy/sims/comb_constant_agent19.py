#!/usr/bin/env python3
"""Exact near-balanced odd partitions via bounded path flows and mixed gaps."""
from heapq import heappush, heappop
from math import isqrt
from random import Random
from argparse import ArgumentParser


def triples(h):
    if h==0:return []
    r=h//2; G=[]
    for i in range(h):
        j=(i+r)%h
        if h%2:k=3*r-i-j
        else:k=3*r-2-i-j+(i>=r)
        G.append([i,h+j,2*h+k])
    assert sorted(sum(G,[]))==list(range(3*h))
    assert all(abs(sum(2*r+1 for r in g)-9*h)<=1 for g in G)
    return G


def prefix(q,A):
    n=len(A);O=[i for i,a in enumerate(A) if a%2];E=[i for i,a in enumerate(A) if not a%2]
    o=len(O);p=(q-o)//2
    assert q==o+2*p and 0<=p<n
    G=[[] for _ in A]
    if o+p<n:
        for i,j in enumerate(O):G[j]=[2*p+i]
        for i,j in enumerate(E[:p]):G[j]=[i,2*p-1-i]
    else:
        s=n-p;d=n-o;h=o+p-n
        assert s+2*d+3*h==q
        tri=triples(h)
        for i,j in enumerate(O[:h]):G[j]=tri[i]
        for i,j in enumerate(E):G[j]=[3*h+i,3*h+2*d-1-i]
        for i,j in enumerate(O[h:]):G[j]=[q-s+i]
    used=[r for g in G for r in g]
    assert sorted(used)==list(range(q))
    b=[sum(2*r+1 for r in g) for g in G]
    assert all((a-x)%2==0 for a,x in zip(A,b))
    assert all(abs(n*x-q*q)<=4*n*n for x in b)
    return G,b


def bounded_order(z):
    pos=[i for i,x in enumerate(z) if x>0]
    neg=[i for i,x in enumerate(z) if x<0]
    zero=[i for i,x in enumerate(z) if x==0]
    order=[];s=0;D=max(map(abs,z));flows=[]
    while pos or neg:
        j=(neg if s>0 else pos if s<0 or pos else neg).pop()
        order.append(j);s+=z[j]
        assert abs(s)<=D
    assert s==0
    order+=zero
    s=0
    for a,b in zip(order,order[1:]):
        s+=z[a]
        if s>0:flows.append((b,a,s))
        elif s<0:flows.append((a,b,-s))
        else:flows.append((a,b,0))
    return flows


def pack_block(start,n,matching,G):
    """One block of 2n odds, with disjoint group transfers of size 2h."""
    free=(1<<n)-1;slots=[-1]*n;swaps=[];used=set()
    for a,b,h in matching:
        assert a not in used and b not in used and a!=b
        used.update((a,b))
        choices=free&(free>>h)
        assert choices, (n,h,matching)
        i=(choices&-choices).bit_length()-1
        j=i+h
        free^=(1<<i)|(1<<j)
        slots[i]=a;slots[j]=b;swaps.append((i,j))
    unused=(i for i in range(n) if i not in used)
    for i,j in enumerate(slots):
        if j<0:slots[i]=next(unused)
    high=list(range(start+2*n-1,start+n-1,-1))
    for i,j in swaps:high[i],high[j]=high[j],high[i]
    for i,j in enumerate(slots):G[j]+=[start+i,high[i]]


def exact_partition(L,A):
    n=len(A);assert n>=4 and sum(A)==L*L and min(A)>=0 and max(A)-min(A)<=n
    o=sum(a%2 for a in A)
    q=o+(L-o)%(2*n)
    assert q<=3*n-2 and q<=L and (q-o)%2==0
    G,b=prefix(q,A)
    E=(L*L-q*q)//n
    assert E%2==0
    z=[(a-E-x)//2 for a,x in zip(A,b)]
    assert sum(z)==0 and all(abs(2*x)<=5*n for x in z)
    flows=bounded_order(z);h=n//2;m=(n-h+3)//4
    batches=[];D=max(map(abs,z));C=(D+h-1)//h
    for c in range(C):
        for parity in (0,1):
            mat=[(a,b,min(h,d-c*h)) for a,b,d in flows[parity::2] if d>c*h]
            for k in range(0,len(mat),m):batches.append(mat[k:k+m])
    assert len(batches)<=8*C
    K=(L-q)//(2*n)
    if len(batches)>K:return None,len(batches),K
    for k in range(K):
        pack_block(q+2*n*k,n,batches[k] if k<len(batches) else [],G)
    seen=bytearray(L)
    for i,g in enumerate(G):
        assert sum(2*r+1 for r in g)==A[i]
        for r in g:
            assert 0<=r<L and not seen[r]
            seen[r]=1
    assert all(seen)
    return G,len(batches),K


def facility(n,k):
    a=isqrt(n)
    if n<k*k:return a*(a-1)*(4*a+1)//6+a*(n-a*a)
    q,s=divmod(n-k*k,2*k)
    return k*(k-1)*(4*k+1)//6+2*k*(q*k+q*(q-1)//2)+s*(k+q)


def cover(n,t):
    H,k=min((2*k*t-k*k+facility(n,k),k) for k in range(1,n//3+1))
    heap=[];ell=[0]*k
    for i in range(k):heappush(heap,(i,i))
    for j in range(n):
        _,i=heappop(heap);ell[i]+=1;heappush(heap,(i+(ell[i]+1)//2,i))
    assert sum(e*e//4+i*e for i,e in enumerate(ell))==facility(n,k)
    C=[];roots=[];p=0
    for i,e in enumerate(ell):
        root=p+(e-1)//2 if e else 0;roots.append(root)
        C += [i+abs(j-root) for j in range(p,p+e)];p+=e
    actual=[10*n]*n
    for i,p in enumerate(roots):actual[p]=min(actual[p],i)
    for j in range(1,n):actual[j]=min(actual[j],actual[j-1]+1)
    for j in reversed(range(n-1)):actual[j]=min(actual[j],actual[j+1]+1)
    assert C==actual and sum(C)==facility(n,k)
    L=t-k;V=t*t+n*t-H;m=V//n;e=V%n
    A=[m-t+c+(j<e) for j,c in enumerate(C)]
    assert sum(A)==L*L and min(A)>=0
    G,used,K=exact_partition(L,A)
    if G is None:return None,used,K
    assert all(t-c+sum(2*r+1 for r in g)>=m for c,g in zip(C,G))
    return m,used,K


def test_prefix():
    total=0
    for n in range(4,101):
        for o in range(n+1):
            A=[1]*o+[0]*(n-o)
            for p in range(n):
                prefix(o+2*p,A);total+=1
    return total


def main():
    p=ArgumentParser();p.add_argument('--prefix',action='store_true');p.add_argument('--large',type=int,default=2000);a=p.parse_args()
    if a.prefix:print('prefix checks:',test_prefix())
    rng=Random(19);total=0;mx=0
    for n in range(4,101):
        for _ in range(8):
            L=(84 if n%2==0 else 116 if n==5 else 100)*n+rng.randrange(2*n)
            # construct random target vector of spread <= n and prescribed sum
            z=[rng.randrange(n) for _ in range(n)];q,e=divmod(L*L-sum(z),n)
            A=[q+x+(i<e) for i,x in enumerate(z)]
            G,u,K=exact_partition(L,A);assert G is not None
            total+=1;mx=max(mx,u)
    print('random exact partitions:',total,'max blocks:',mx)
    for n in [4,5,7,10,31,64,100,257,512,a.large]:
        for ratio in [16,24,32,48,64,84,100,116]:
            m,u,K=cover(n,ratio*n)
            if ratio>=116 or n%2==0 and ratio>=84 or n>=7 and ratio>=100:assert m is not None
            print(n,ratio,m,u,K,flush=True)

if __name__=='__main__':main()
