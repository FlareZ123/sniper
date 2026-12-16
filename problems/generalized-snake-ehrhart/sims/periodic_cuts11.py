#!/usr/bin/env python3
"""Exact polynomial replay for the permutation-cycle bridge identity."""
from itertools import permutations, product
from math import comb, factorial
from fractions import Fraction

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def add(a,b,m=1):
    a=a+[0]*max(0,len(b)-len(a))
    for i,x in enumerate(b): a[i]+=m*x
    return a

def rect(a,b):
    return [comb(a,k)*comb(b,k) for k in range(min(a,b)+1)]

def bridge(blocks):
    # Coefficient in z counts selected A; height = #B - #A.
    dp={0:[1]}
    for a,b in blocks:
        d={}
        for h,P in dp.items():
            for i,j in product(range(a+1),range(b+1)):
                h2=h+j-i
                if h2>=0:
                    d[h2]=add(d.get(h2,[]),[0]*i+P,comb(a,i)*comb(b,j))
        dp=d
    return dp.get(0,[0])

def independent_rook_dp(blocks):
    a=sum(x for x,y in blocks);b=sum(y for x,y in blocks);cuts=[]
    i=j=0
    for x,y in blocks[:-1]:
        i+=x;j+=y;cuts.append((i,j))
    d=min(a,b);prev=[[1]+[0]*d for _ in range(b+1)]
    for i in range(1,a+1):
        cur=[[1]+[0]*d]
        for j in range(1,b+1):
            ok=not any(i<=p and j>q for p,q in cuts)
            cur.append([1]+[prev[j][k]+cur[-1][k]-prev[j-1][k]
                             +ok*prev[j-1][k-1] for k in range(1,d+1)])
        prev=cur
    return prev[b]

def cycle_product(blocks,p):
    seen=set();c=[1]
    for i in range(len(p)):
        if i in seen:continue
        x=y=0;j=i
        while j not in seen:
            seen.add(j);a,b=blocks[j];x+=a;y+=b;j=p[j]
        c=mul(c,rect(x,y))
    return c

def norm(a):
    while len(a)>1 and a[-1]==0:a.pop()
    return a

def uniform(a,b,m):
    # Integer recurrence for m! times the cycle mixture:
    # choose cycle containing label 0, of size j.
    fs=[[1]]
    for k in range(1,m+1):
        c=[]
        for j in range(1,k+1):
            c=add(c,mul(rect(a*j,b*j),fs[k-j]),comb(k-1,j-1)*factorial(j-1))
        fs.append(c)
    return fs[m]

if __name__=='__main__':
    count=0
    for a,b in product(range(1,5),repeat=2):
        for m in range(1,10):
            bs=[(a,b)]*m
            h=norm(bridge(bs));assert h==norm(independent_rook_dp(bs))
            assert norm([factorial(m)*x for x in h])==norm(uniform(a,b,m))
            count+=1
    print('Uniform block cases:',count)
    from itertools import combinations_with_replacement
    count=0
    # Include zero-size individual blocks on one side; empty pairs harmless.
    types=[(0,1),(1,0),(1,1),(1,2),(2,1),(2,2)]
    for m in range(1,6):
        for bs in combinations_with_replacement(types,m):
            left=[];right=[]
            for p in permutations(range(m)):
                bp=[bs[i] for i in p]
                h=norm(bridge(bp));assert h==norm(independent_rook_dp(bp))
                left=add(left,h);right=add(right,cycle_product(bs,p))
            assert norm(left)==norm(right),(bs,left,right)
            count+=1
    print('Multiset cycle-average cases:',count)
    assert bridge([(1,1),(2,2),(1,1)])!=bridge([(2,2),(1,1),(1,1)])
    print('Order-invariance obstruction reproduced.')
