#!/usr/bin/env python3
"""Exact coefficient diagnostic for corrected separated output minors.
For g_h=a*s(h), homogeneity permits a=1; z=B balanced digits recover
all z coefficients exactly with a proven absolute-coefficient bound.
"""
from itertools import permutations
from math import comb, factorial
from random import Random

def calc(I,T,d,g,shift):
    n=max(I)+max(T);r=len(I)
    v=[[int(h==k) for k in range(d+1)] for h in range(n+1)]
    V={0:v}; out={}; needed=set(T)|{t-1 for t in T}
    for t in range(1,max(T)+1):
        # R v, then Delta B_z R v. At z=2**shift multiplying
        # z^j is an exact bit shift, including shift=0 (z=1).
        R=[]
        for h,row in enumerate(v):
            R.append(row.copy() if h==0 else [row[k]+g(h)*R[-1][k] for k in range(d+1)])
        w=[]
        for h in range(len(v)-1):
            row=[0]*(d+1)
            for j in range(h+2):
                c=comb(h+1,j);s=shift*(h+1-j)
                for k in range(d+1):row[k]+=(c*R[j][k])<<s
            w.append(row)
        v=w
        if t in needed:V[t]=v
    M=1
    for h in I:
        for t in T:
            row=V[t][h].copy();q=V[t-1][0]
            M=max(M,sum(row)+sum(q[:max(0,d-h)]))
            for k in range(h+1,d+1):row[k]-=q[k-h-1]
            out[h,t]=row
    return out,M

def det(X,I,T,d):
    r=len(I);ans=[0]*(d+1)
    for p in permutations(range(r)):
        sign=(-1)**sum(p[i]>p[j] for i in range(r) for j in range(i+1,r))
        v=[1]+[0]*d
        for i,j in enumerate(p):
            w=X[I[i],T[j]];v=[sum(v[k]*w[h-k] for k in range(h+1)) for h in range(d+1)]
        ans=[a+sign*b for a,b in zip(ans,v)]
    return ans

def check(I,T,d,g):
    _,M=calc(I,T,d,g,0)
    s=(2*factorial(len(I))*M**len(I)).bit_length()+1;B=1<<s
    X,_=calc(I,T,d,g,s)
    co=det(X,I,T,d);count=0
    for a in co:
        while a:
            b=a&(B-1)
            if b>=B//2:b-=B
            assert b>=0,(I,T,d,b)
            a=(a-b)>>s;count+=1
    return count

def main():
    rng=Random(3501247);gs=[lambda h:h+1,lambda h:h,lambda h:min(3*h,2*h+2)]
    cases=digits=0
    for g in gs:
        for r in range(2,5):
            for _ in range(5):
                I=tuple(sorted(rng.sample(range(0,8),r)))
                T=[];t=0
                for j in range(r):t+=rng.randint(5,7);T.append(t)
                digits+=check(I,T,2,g);cases+=1
        # Test cubic bands at a small rank using the general theorem gap.
        digits+=check((0,2),(56,112),3,g);cases+=1
    print('PASS corrected separated output:',cases,'minors;',digits,'balanced coefficient digits')
    assert (cases,digits)==(48,8484)
if __name__=='__main__':main()
