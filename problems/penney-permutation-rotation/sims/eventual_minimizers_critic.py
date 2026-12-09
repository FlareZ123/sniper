#!/usr/bin/env python3
"""Exact finite diagnostics for eventual minimizers; the theorem is analytic."""
from itertools import permutations, product, combinations

def st(x):
    p = {a: i for i, a in enumerate(sorted(x))}
    return tuple(p[a] for a in x)

def cluster(A, B, d):
    k = len(A)
    n = k+d
    c = t = 0
    for X,Y in product((A,B),repeat=2):
        if st(X[d:]) != st(Y[:-d]):
            continue
        shared=sorted(range(d,k),key=X.__getitem__)
        U=[[] for _ in range(k-d+1)]
        V=[[] for _ in range(k-d+1)]
        for i in sorted(range(d),key=X.__getitem__):
            U[sum(X[j]<X[i] for j in shared)].append(i)
        for i in sorted(range(k,n),key=lambda j:Y[j-d]):
            V[sum(Y[j-d]<Y[i-d] for j in shared)].append(i)
        def merge(u,v):
            for I in combinations(range(len(u)+len(v)),len(u)):
                ui=iter(u); vi=iter(v); I=set(I)
                yield tuple(next(ui) if i in I else next(vi)
                            for i in range(len(u)+len(v)))
        for parts in product(*(list(merge(u,v)) for u,v in zip(U,V))):
            order=[]
            for i,part in enumerate(parts):
                order.extend(part)
                if i<len(shared): order.append(shared[i])
            p=[0]*n
            for i,j in enumerate(order): p[j]=i
            assert st(p[:k])==X and st(p[d:])==Y
            if all(st(p[i:i+k]) not in (A,B) for i in range(1,d)):
                c+=1 if Y==A else -1
                t+=1
    return c,t

def alternating(k):
    h=k//2
    return tuple(j for i in range(h) for j in (i,h+1+i))+(h,)

def check():
    for k in range(4,10):
        inc=tuple(range(k)); dec=inc[::-1]
        mono={inc[1:]+inc[:1],dec[1:]+dec[:1]}
        expected=mono.copy()
        if k%2:
            a=alternating(k)
            expected|={a,tuple(k-1-x for x in a)}
        found=set()
        for A in permutations(range(k)):
            B=A[-1:]+A[:-1]
            c1=2+int(A in (inc,dec))-int(st(A[1:])==st(B[:-1]))-int(B in (inc,dec))
            if c1==1:found.add(A)
        assert found==expected,(k,found,expected)
        print(k,'shift-one minimum types',len(found),flush=True)
    for k in (7,9,11,15,21):
        a=alternating(k); b=a[-1:]+a[:-1]
        vals=[cluster(a,b,d) for d in range(1,min(k,8))]
        assert vals[:3]==[(1,3),(0,0),(1,1)]
        print(k,'alternating (c_d,t_d)',vals,flush=True)
    print('PASS')

if __name__=='__main__':check()
