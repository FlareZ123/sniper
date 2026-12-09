#!/usr/bin/env python3
"""Exact coefficient-interval proof and independent r=8,h=2 candidate list."""
from math import comb,isqrt
from functools import lru_cache
from collections import Counter
from bisect import bisect_left
from sys import argv
N=17
def mulpoly(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
def ceildiv(a,b):return -((-a)//b)
@lru_cache(None)
def make_bounds(r):
    U=[1]
    for i in range(r):U=mulpoly(U,[1,(N+i)//r])
    assert U[1]==N
    L=[comb(r,i) for i in range(r+1)];L[1]=N
    cap=[None]*(r+1);colors=[1<<(i%r) for i in range(N)]
    for s in range(1,r):
        acc=[0]
        for m in range(1,1<<N):
            if m.bit_count()!=s:continue
            cs=0;ok=True
            for i in range(N):
                if m>>i&1:
                    if cs&colors[i]:ok=False;break
                    cs|=colors[i]
            if not ok:continue
            j=(m&-m).bit_length()-1
            acc.append(acc[-1]+sum(not(cs&colors[i]) for i in range(j)))
        assert len(acc)==U[s]+1 and acc[-1]==U[s+1]
        for a in range(len(acc)):
            lo=0;hi=min(acc[a],a*(N-s)//(s+1))
            while lo<hi:
                b=(lo+hi+1)//2
                if b**s*comb(r,s)**(s+1)<=a**(s+1)*comb(r,s+1)**s:lo=b
                else:hi=b-1
            acc[a]=lo
        assert all(x<=y for x,y in zip(acc,acc[1:]));cap[s]=acc
    return L,U,cap
def run(r,h,stop=0):
    l0,u0,cap=make_bounds(r);l0=l0.copy();u0=u0.copy()
    eq=[]
    for p in (0,1):
        M=(r-p)//2;eq.append([(2*j+p,(-h)**(M-j)) for j in range(M+1)])
    nodes=0;found=[];prunes=Counter()
    def propagate(l,u):
        while True:
            old=tuple(l+u)
            for s in range(1,r):u[s+1]=min(u[s+1],cap[s][u[s]])
            for s in range(r-1,0,-1):l[s]=max(l[s],bisect_left(cap[s],l[s+1]))
            if any(a>b for a,b in zip(l,u)):prunes["clique"]+=1;return False
            e=l[2];t=2*e//N;b=2*e%N
            if e>=73:l[3]=max(l[3],((N-b)*t*t+b*(t+1)*(t+1)-N*e+2)//3)
            k=N-r;d,z=divmod(max(0,e-comb(r,2)-comb(k,2)),k)
            for s in range(3,r+1):l[s]=max(l[s],comb(r,s)+(k-z)*comb(d,s-1)+z*comb(d+1,s-1))
            if any(a>b for a,b in zip(l,u)):prunes["clique"]+=1;return False
            for terms in eq:
                low=sum(a*(l[i] if a>0 else u[i]) for i,a in terms)
                high=sum(a*(u[i] if a>0 else l[i]) for i,a in terms)
                if low>0 or high<0:prunes["root"]+=1;return False
                for i,a in terms:
                    ol=sum(b*(l[j] if b>0 else u[j]) for j,b in terms if j!=i)
                    oh=sum(b*(u[j] if b>0 else l[j]) for j,b in terms if j!=i)
                    if a>0:l[i]=max(l[i],ceildiv(-oh,a));u[i]=min(u[i],(-ol)//a)
                    else:l[i]=max(l[i],ceildiv(ol,-a));u[i]=min(u[i],oh//(-a))
                    if l[i]>u[i]:prunes["root"]+=1;return False
            if tuple(l+u)==old:return True
    stack=[(l0,u0)]
    while stack:
        l,u=stack.pop();nodes+=1
        if not propagate(l,u):continue
        vs=[i for i in range(2,r+1) if l[i]<u[i]]
        if not vs:
            found.append(tuple(l))
            if stop and len(found)>=stop:break
            continue
        i=min(vs,key=lambda i:(u[i]-l[i],i));m=(l[i]+u[i])//2
        a,b=l.copy(),u.copy();b[i]=m;stack.append((a,b));a,b=l.copy(),u.copy();a[i]=m+1;stack.append((a,b))
    return nodes,found,prunes
def main():
    for r in range(4,10):
        for h in range(2,41):
            if isqrt(h)**2==h or (r,h) in [(8,2),(9,2),(9,3)]:continue
            nodes,found,p=run(r,h)
            assert not found
            if r<=7:assert nodes==1
            print(r,h,nodes,"zero residuals",flush=True)
    n,v,p=run(8,2)
    assert n==7355 and len(v)==len(set(v))==3516
    if len(argv)>1:
        with open(argv[1],"w") as f:
            for a in v:print(*a,file=f)
    print("PASS: 201 excluded parameter pairs, r=8 h=2:",n,"boxes,",len(v),"necessary vectors")
if __name__=="__main__":main()
