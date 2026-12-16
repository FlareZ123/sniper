#!/usr/bin/env python3
"""Exact arithmetic regressions for all-order convex recursion theorem."""
from itertools import combinations_with_replacement
from math import prod
from random import Random

def deg(X): return sum(x-1 for x in X)
def greedy(X,d):
    p=1
    for a in sorted(X,reverse=True):
        t=min(max(0,d),a-1); p*=t+1; d-=t
    assert d<=0
    return p

def full_prefix(X,d):
    B=[]
    for a in sorted(X,reverse=True):
        if a-1>d: break
        B.append(a);d-=a-1
    return B,d+1

def G(h,r,J):
    if r==0 or r-1+deg(J)<h-1:return 0
    B,k=full_prefix([r]+list(J),h-1)
    assert k<h and all(a>=k for a in B)
    J0=[a for a in J if a>=k]; J1=[a for a in J if a<k]
    M,rem=divmod(r*prod(J0),prod(B));assert rem==0
    b,s=divmod(M,k)
    return b*prod(J1)+G(k,s,J1)

def exact(X,D):
    B,h=full_prefix(X,D)
    rest=list(sorted(X,reverse=True))[len(B):]
    L=prod(a for a in rest if a>=h); J=[a for a in rest if a<h]
    p,r=divmod(L,h)
    return p*prod(J)+G(h,r,J)

def inflated_num(w,A,h,r,C):
    # w is f_h(d+j)*A; output is I(w/A)*A*(h-r)
    return w*(h-r)+(C-h)*max(0,min(w,A*h)-A*r)

def endpoint_test(h,r,J,A):
    if r==0 or r-1+deg(J)<h-1:return 0
    B,k=full_prefix([r]+list(J),h-1);Bval=prod(B);Aval=prod(A)
    J0=[a for a in J if a>=k];J1=[a for a in J if a<k]; R0=[r]+J0
    assert k<h and all(a>=k for a in B)
    C=Bval*k
    assert C==greedy(R0,h-1) and C>=h
    assert r*prod(J0)%Bval==0
    DA=deg(A)+h-1
    P=[greedy(J0,j) for j in range(deg(J0)+1)]
    ds=range(min(DA+1,deg(J1))+1)
    fs=[greedy(list(A)+[h],DA-i) for i in range(max(DA+2,deg(J0)+max(ds)+1))]
    count=0
    for d in ds:
        T=greedy(list(A)+R0,DA-d)
        assert T==greedy(list(A)+B+[k],DA-d)
        for j,p in enumerate(P):
            v=fs[d+j]
            assert p*inflated_num(v,Aval,h,r,C)>=T*(h-r),(h,r,J,A,d,j,C,p,v,T)
            count+=1
    return count

def test_layers(rng,N=50000):
    for _ in range(N):
        h=rng.randrange(2,100);r=rng.randrange(1,h);ell=rng.randrange(15)
        scale=rng.randrange(1,12);C=h+rng.randrange(10000)
        cap=scale*(r+h*ell);w=[]
        for _ in range(rng.randrange(1,20)):
            x=rng.randrange(cap+1);w.append(x);cap-=x
        assert sum(inflated_num(x,scale,h,r,C) for x in w)<=scale*(h-r)*(r+C*ell)
    return N

def main():
    rng=Random(105)
    cnt=0;profiles=0
    for h in range(2,11):
        for n in range(5):
            for J in combinations_with_replacement(range(2,h),n):
                for r in range(1,h):
                    for A in ([],[h+1]):
                        cnt+=endpoint_test(h,r,J,A);profiles+=1
    for _ in range(2500):
        h=rng.randrange(2,36);r=rng.randrange(1,h)
        J=[rng.randrange(2,h) for _ in range(rng.randrange(1,8))] if h>2 else []
        A=[rng.randrange(h,h+12) for _ in range(rng.randrange(3))]
        cnt+=endpoint_test(h,r,J,A);profiles+=1
    print('endpoint inequalities:',cnt,'across',profiles,'profiles')
    print('integer-loss budget samples:',test_layers(rng))
    for X,D,expected in [([16,9,9,5,5,2,2],14,8213),([17,8,7,4]+[2]*4,12,3860),([9,5,5,2,2],6,113),([14,9,8,5,5,2,2],19,1013)]:
        ans=exact(X,D);print('example',X,D,ans)
        if expected is not None:assert ans==expected,(ans,expected)

if __name__=='__main__':main()
