#!/usr/bin/env python3
"""Independent exact enumeration of AFM Conjecture 5.1 and pointer-fibre bijection."""
from collections import Counter
from itertools import product
from bisect import bisect_left
from random import Random

def park(p, slots, blocked=()):
    free = sorted(set(slots)-set(blocked)); out=[]
    for x in p:
        i=bisect_left(free,x)
        out.append(free.pop(i) if i<len(free) else 0)
    return out

def check_y(y):
    u=[]
    for v in y: u.append((u[-1] if u else 0)+v)
    n=len(y); m=u[-1]; full=(1<<n)-1
    a=Counter(); b=Counter(); count=0
    for w in product(range(1,m+1),repeat=n):
        if any(x>t for x,t in zip(sorted(w),u)): continue
        x=park(w,u); z=park(w,range(1,m+1),[1])
        assert all(x) and all(z[:-1])
        A=sum((x[i]==w[i])<<i for i in range(n))
        B=sum((z[i]==w[i])<<(n-1-i) for i in range(n))
        a[A]+=1;b[full^B]+=1;count+=1
    assert a==b,(y,a,b)
    return count

def transform(p,L):
    n=len(p); p=list(p); ptr={}
    for i in reversed(L):
        other=p[:i]+p[i+1:]
        occ=park(other,range(1,n+1)); assert all(occ)
        k,=set(range(1,n+1))-set(occ)
        earlier=park(p[:i],range(1,n+1)); A=sorted(set(range(1,k+1))-set(earlier))
        B=[j for j in range(i+1,n) if p[j]<=k]+[n]
        assert len(A)==len(B)
        j=B[A.index(p[i])];ptr[i]=j;p[i]=1 if j==n else p[j]
        assert all(park(p,range(1,n+1)))
    return tuple(p),tuple(sorted(ptr.items()))

def inverse(p,P):
    n=len(p); p=list(p)
    for i,j in P:
        occ=park(p[:i]+p[i+1:],range(1,n+1)); k,=set(range(1,n+1))-set(occ)
        earlier=park(p[:i],range(1,n+1)); A=sorted(set(range(1,k+1))-set(earlier))
        B=[j0 for j0 in range(i+1,n) if p[j0]<=k]+[n]
        assert p[i]==(1 if j==n else p[j]);p[i]=A[B.index(j)]
    return tuple(p)

def check_pointer(n):
    pf=[p for p in product(range(1,n+1),repeat=n) if all(x<=i for i,x in enumerate(sorted(p),1))]
    total=0
    for mask in range(1<<n):
        L=[i for i in range(n) if mask>>i&1];U=[i for i in range(n) if not mask>>i&1]
        actual=set(); expected=set()
        for p in pf:
            if all(p[i]==v for i,v in enumerate(park(p,range(1,n+1))) if i in L):
                q,ptr=transform(p,L)
                assert inverse(q,ptr)==p and all(p[i]==q[i] for i in U)
                assert (q,ptr) not in actual;actual.add((q,ptr))
            options=[[j for j in range(i+1,n) if p[j]==p[i]]+([n] if p[i]==1 else []) for i in L]
            for parents in product(*options): expected.add((p,tuple(zip(L,parents))))
        assert actual==expected,(n,L,len(actual),len(expected))
        total+=len(actual)
    return total

if __name__=='__main__':
    f=w=0
    for n in range(1,5):
        for y in product(range(1,4),repeat=n):f+=1;w+=check_y(y)
    for y in [(4,3,5),(1,3,2,1,2),(2,1,3,1,1),(3,2,1,2,1),(1,)*6,(2,)*5]:f+=1;w+=check_y(y)
    print('original protocol families',f,'valid words',w,flush=True)
    for n in range(1,7): print('pointer fibres',n,check_pointer(n),flush=True)
