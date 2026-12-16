#!/usr/bin/env python3
"""Independent exact check of the reflected-pair separation formula."""
from functools import lru_cache
from math import comb
from shifted_reflection_agent9 import reflect, total


def holes(s, width):
    return [i for i in range(1,width+1) if not (s>>(i-1))&1]


def ballot(a,b):
    n=a+b
    return comb(n-1,a) - (comb(n-1,a-1) if a else 0)


@lru_cache(None)
def down(h, k):
    if k==0:
        return 1
    ans=0
    for i,x in enumerate(h):
        if x==1:
            ans+=down(h[:i]+h[i+1:],k-1)
        elif not i or h[i-1]<x-1:
            ans+=down(h[:i]+(x-1,)+h[i+1:],k-1)
    return ans


def finite_down_first(a,b,A,B):
    assert a+b==A+B and a<A<B
    e=min(a+1,B-A)
    for k in range(e,e+2):
        if down((a,b),k)!=down((A,B),k):
            return k
    raise AssertionError((a,b,A,B))


def predicted_first(s,t):
    w=s.bit_length()
    assert t==reflect(s) and t!=s
    H=holes(s,w)+[w+1,w+2,w+3]
    K=holes(t,w)+[w+1,w+2,w+3]
    if H[0]==K[0]:
        j=((s^t)&-(s^t)).bit_length()
        return H[0]+j
    if H[0]>K[0]:
        H,K=K,H
    a,b,c=H[:3]
    A,B,C=K[:3]
    if a+b!=A+B:
        return min(a+b,A+B)
    if ballot(a,b)!=ballot(A,B):
        return a+b
    return a+b+min(finite_down_first(a,b,A,B),c-b,C-B)


def test(W=11):
    cases=0
    kinds=[0,0,0,0]
    for w in range(1,W+1):
        for s in range(1<<(w-1),1<<w):
            t=reflect(s)
            if s>=t:
                continue
            H=holes(s,w)+[w+1,w+2]
            K=holes(t,w)+[w+1,w+2]
            kind=(0 if H[0]==K[0] else 1 if sum(H[:2])!=sum(K[:2]) else
                  2 if ballot(*H[:2])!=ballot(*K[:2]) else 3)
            d=predicted_first(s,t)
            assert all(total(s,k)==total(t,k) for k in range(d)),(w,s,t,d,kind)
            assert total(s,d)!=total(t,d),(w,s,t,d,kind)
            if len(H)-2>=2:
                assert d<=w,(w,s,t,d)
            kinds[kind]+=1
            cases+=1
        total.cache_clear()
    print('reflected-pair exact separation PASS',cases,'by case',kinds)
    count=0
    for N in range(4,100):
        for a in range(1,(N-1)//2+1):
            for A in range(a+1,(N-1)//2+1):
                b=N-a;B=N-A
                q=finite_down_first(a,b,A,B)
                assert all(down((a,b),k)==down((A,B),k) for k in range(q))
                assert q<=min(a+1,B-A)+1
                count+=1
        down.cache_clear()
    print('two-hole finite-down bound PASS',count)

if __name__=='__main__':
    test()
