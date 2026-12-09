#!/usr/bin/env python3
"""Exact 2413 minimal residual states: transition and constructive witness census.
Run python minimal2413_agent16.py 12 (default 9). Alphabet values 0,...,k-1.
No external dependencies. State series denominator/numerator tested as integers.
"""
from collections import defaultdict, Counter, deque
from itertools import product, combinations_with_replacement
from bisect import bisect_left
from math import comb
import sys

def step(s,x):
    A,i,j=s
    n=len(A)
    if not 0<=x<n:return None
    keep=[y for y in range(n) if x>=i[y]]
    newa=tuple(A[y] for y in keep)
    counts=[0]*(n+1)
    for y in keep:counts[y+1]=1
    for y in range(n):counts[y+1]+=counts[y]
    ni=tuple(counts[j[y] if y<x else i[y]] for y in keep)
    nj=tuple(counts[max(j[y],x) if x<y else j[y]] for y in keep[:-1])+(ni[-1],)
    return newa,ni,nj

def census(k):
    s=(tuple(range(k)),(0,)*k,(0,)*k)
    states={s};todo=deque([s])
    while todo:
        t=todo.popleft()
        for x in range(len(t[0])):
            v=step(t,x)
            if v not in states:
                states.add(v);todo.append(v)
    return states

def masks(k):
    for bits in product((0,1),repeat=k-3):
        yield (0,1)+tuple(i+2 for i,b in enumerate(bits) if b)+(k-1,)

def parameters(A):
    h=len(A);gaps=[int(b>a+1) for a,b in zip(A,A[1:])]
    forced={i for i in range(1,h) if gaps[i-1] or (i<h-1 and gaps[i])}|{h-2,h-1}
    opt=[i for i in range(1,h) if i not in forced]
    holepos=[i for i in range(1,h-2) if gaps[i]]
    for f in product((0,1),repeat=len(opt)):
        V=sorted(forced|{i for i,b in zip(opt,f) if b});t=len(V)
        for flags in product((0,1),repeat=len(holepos)):
            holes={i for i,b in zip(holepos,flags) if b}
            for q in range(t-1):
                groups=[]
                for i in V[:q]:
                    if groups and gaps[groups[-1][-1]]:groups[-1].append(i)
                    else:groups.append([i])
                if q:
                    v=V[q-1];U=[i for i in V[q:] if i>=v+2]
                    for B in combinations_with_replacement(U,len(groups)):
                        if gaps[v] and B[0]!=v+2:continue
                        upper={i:b for G,b in zip(groups,reversed(B)) for i in G}
                        yield V,holes,upper
                else:yield V,holes,{}

def count_mask(A):
    h=len(A);gaps=[int(b>a+1) for a,b in zip(A,A[1:])]
    forced={i for i in range(1,h) if gaps[i-1] or (i<h-1 and gaps[i])}|{h-2,h-1}
    opt=[i for i in range(1,h) if i not in forced]
    total=0
    for f in product((0,1),repeat=len(opt)):
        V=sorted(forced|{i for i,b in zip(opt,f) if b});t=len(V)
        s=1;g=0
        for q in range(1,t-1):
            v=V[q-1];g+=1-int(q>1 and gaps[V[q-2]])
            M=t-q-int(V[q]==v+1)
            if gaps[v]:
                if V[q+1]==v+2:s+=comb(M+g-2,g-1)
            else:s+=comb(M+g-1,g)
        total+=s
    return total*2**sum(gaps[:-1])

def witness(A,V,holes,upper):
    h=len(A);gaps=[int(b>a+1) for a,b in zip(A,A[1:])]
    items=defaultdict(list);inactive=[i for i in V if i not in upper]
    for i in V:
        if i<h-1 and gaps[i]:
            stage=upper.get(i,i+1);items[stage].append((i,True))
        elif i in upper:items[upper[i]].append((i,False))
    stages=sorted(set(items)|set(inactive),reverse=True)
    earlier=[];w=[]
    for b in stages:
        t=max(earlier,default=0)
        for i,g in sorted(items[b],reverse=True):
            w.append(A[i])
            if g:
                assert t<i
                if i in holes:w.append(A[i+1]-1)
                w.extend((A[i+1],A[t]))
        w.append(A[b])
        earlier.extend(i for i,c in upper.items() if c==b)
    return tuple(w)

def target(A,V,holes,upper):
    S={A[i] for i in V}|{A[i+1]-1 for i in holes}
    U={A[i]:b for i,b in upper.items()}
    U.update({A[i+1]-1:upper[i] for i in holes if i in upper})
    I=tuple(max((bisect_left(A,a) for a,b in U.items() if a<y and b>j),default=0) for j,y in enumerate(A))
    J=tuple(max((bisect_left(A,a) for a in S if a<y),default=0) for y in A[:-1])+(I[-1],)
    return A,I,J

def literal(k,w):
    S=set(w);L=[0]*k;B=set();seen=set()
    # Concrete pair and triple updates; not the canonical residual transition.
    for x in w:
        assert x not in B,(k,w,x,B)
        B|={y for y in range(k) if L[y]>x}
        for a in seen:
            for y in range(a+1,x):L[y]=max(L[y],a)
        seen.add(x)
    A=tuple(y for y in range(k) if y not in B)
    I=tuple(bisect_left(A,L[y]) for y in A)
    J=tuple(max((bisect_left(A,a) for a in S if a<y),default=0) for y in A[:-1])+(I[-1],)
    return A,I,J

def poly_mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c

def series(K):
    P=[0,1,-7,11,14,-29,-25,29,26,-8,-8]
    Q=poly_mul(poly_mul([1,-2,1],[1,-2,-2]),[1,-4,-1,6,4])
    E=[]
    for k in range(K+1):
        E.append((P[k] if k<len(P) else 0)-sum(Q[j]*E[k-j] for j in range(1,min(k,len(Q)-1)+1)))
    return E

if __name__=='__main__':
    K=int(sys.argv[1]) if len(sys.argv)>1 else 9
    E=series(max(K,13));print('series',E[1:14])
    assert E[1:4]==[1,1,1]
    total=0
    for k in range(3,K+1):
        S=census(k);out=set();tested=0;longest=0
        for A in masks(k):
            n=0
            for V,holes,U in parameters(A):
                T=target(A,V,holes,U);w=witness(A,V,holes,U)
                assert literal(k,w)==T,(A,V,holes,U,w,literal(k,w),T)
                assert T not in out,(A,V,holes,U,T)
                out.add(T);tested+=1;n+=1;longest=max(longest,len(w))
            assert n==count_mask(A)
        assert out==S,(k,len(out-S),len(S-out))
        assert len(S)==E[k]
        total+=tested
        print('PASS witness/transition/mask/series',k,tested,'max length',longest,flush=True)
    print('total checked',total)
