#!/usr/bin/env python3
"""Independent exact directional-cycle witness and positive expression checks."""
from itertools import permutations
from random import Random

def alphabet(k):
    return [p for p in permutations(range(3*k))
            if all(p[3*j]<p[3*j+1]<p[3*j+2] and
                   (j==k-1 or p[3*j+3]<p[3*j+1]) for j in range(k))]

def parameters(k):
    B=3*k; A=alphabet(k); L=len(A)
    z=[i//2 if i%2==0 else L-1-i//2 for i in range(L)]
    pos={t:i for i,t in enumerate(z)}
    s={t:pos[(t+1)%L]-pos[t] for t in range(L)}
    assert all(abs(x) in (1,2) for x in s.values())
    return B,A,L,z,s

def markers(w):
    return {i for i in range(1,len(w)-2)
            if max(w[i-1],w[i+2])<min(w[i],w[i+1])}

def types(w,k,A):
    ms=markers(w); B=3*k; rank={p:i for i,p in enumerate(A)}; ts={}
    for i in ms:
        if all(i+3*h in ms for h in range(k)):
            v=list(w[i-1:i+B-1])
            for h in range(k):
                a=3*h+1; v[a:a+2]=sorted(v[a:a+2])
            p=tuple(sum(y<x for y in v) for x in v)
            ts[i]=rank[p]
    return ms,ts

def graph(w,k,param):
    B,A,L,z,s=param
    ms,ts=types(w,k,A); E={}
    for i,t in ts.items():
        j=i+B*s[t]
        if ts.get(j)!=(t+1)%L: continue
        a=min(i,j)-1; b=max(i,j)+B-1
        if w[a]>w[b]: E[i]=j
    return ms,ts,E

def witness(param):
    B,A,L,z,s=param
    return [2+B*(L-m-1)+x for m,t in enumerate(z) for x in A[t]]+[1]

def inv(w):
    return sum(a>b for i,a in enumerate(w) for b in w[i+1:])

def positive_expression(w,k,param):
    B,A,L,z,s=param; total=0
    for a,v in enumerate(w):
        for b in range(a+1,len(w)):
            c=int(v>w[b])
            if b-a in (2*B,3*B):
                _,_,E=graph(w[a:b+1],k,param)
                r=(b-a)//B-1
                ee=[(i,j) for i,j in E.items() if {i,j}=={1,1+r*B}]
                assert len(ee)<=1
                if ee:
                    i,j=ee[0]
                    c+=(1-2*int(w[a+i]>w[a+i+1]))*int(w[a+j]>w[a+j+1])
                assert 0<=c<=2
            total+=c
    return total

def check(k,expected):
    param=parameters(k); B,A,L,z,s=param; w=witness(param)
    assert L==expected
    assert sorted(w)==list(range(1,len(w)+1))
    m,t,e=graph(w,k,param)
    assert all(e[1+B*p]==1+B*(p+s[z[p]]) for p in range(L))
    assert len(w)==B*L+1
    print("k=%d L=%d d=%d first failure=%d witness edges=%d"%(k,L,3*B+2,len(w),len(e)))
    if k==2:
        rng=Random(20261206)
        for _ in range(12):
            v=w[:]
            for i in m:
                if rng.randrange(2): v[i],v[i+1]=v[i+1],v[i]
            assert graph(v,k,param)==(m,t,e)
            u=v[:]
            for i,j in e.items():
                if v[j]>v[j+1]: u[i],u[i+1]=u[i+1],u[i]
            assert inv(u)==positive_expression(v,k,param)

if __name__=="__main__":
    check(2,16)
    check(3,1036)
    print("PASS: exact alphabets, leader cycles, invariant fibers and positive expression")
