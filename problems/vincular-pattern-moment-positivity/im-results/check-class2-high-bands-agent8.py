#!/usr/bin/env python3
"""Exact finite diagnostics for the Class 2 high-band proof.
The analytic claims do not depend on these bounded checks."""
import itertools
import math
import random

def tri(k):
    return k*(k+1)//2

def kr(n):
    k=(math.isqrt(8*n+1)-1)//2
    if tri(k)<n:
        k+=1
    return k,n-tri(k-1)

def comps(n):
    if not n:
        yield ()
    else:
        for i in range(1,n+1):
            for rest in comps(n-i):
                yield (i,)+rest

def shape(l):
    n=sum(l)
    k,r=kr(n)
    cells={(a,z) for a,ll in enumerate(reversed(l)) for z in range(ll)}
    H=sum(k-1-a-z for a in range(k-1) for z in range(k-1-a)
          if (a,z) not in cells)
    E=sum(a+z-(k-1) for a,z in cells if a+z>=k)
    Wmin=sum(j*(j+1) for j in range(k-1))+(k-1)*r
    assert H+E==sum(a+z for a,z in cells)-Wmin
    p=0;seen=False;F=1;low=[];high=[]
    for i,ll in enumerate(l):
        a=len(l)-1-i
        if ll>=2:
            seen=True
        elif seen:
            F*=p+1
            if a<=k-3:low.append((k-2-a,p))
            else:high.append((a,p))
        p+=ll
    assert F<=8**(H+E)
    assert sum(h for h,p in low)<=H
    assert all(p<=tri(h+1)+E for h,p in low)
    assert sum(p for a,p in high)<=2*E
    assert len(high)<=2+math.isqrt(2*E)
    assert len(l)<=k+math.isqrt(2*(H+E))

def deg_L(n):
    if not n:return 0,1
    k,r=kr(n)
    W=sum(s*(s+1) for s in range(k-1))+(k-1)*r
    return n*(n-1)//2-W,math.comb(k,r)

def blocks(a,b,perm):
    m=len(a)
    M=[[deg_L(i+j)[0] for j in b] for i in a]
    L=[[deg_L(i+j)[1] for j in b] for i in a]
    D=sum(M[i][i] for i in range(m))
    d=D-sum(M[i][perm[i]] for i in range(m))
    assert d>=0
    assert math.prod(L[i][perm[i]] for i in range(m))<=4**d*math.prod(L[i][i] for i in range(m))
    cuts=[0]+[i for i in range(1,m) if max(perm[:i])==i-1]+[m]
    sup=0;exc=0
    for start,end in zip(cuts,cuts[1:]):
        l=end-start
        if l==1:continue
        dd=sum(M[i][i]-M[i][perm[i]] for i in range(start,end))
        if l==2 and dd==0:continue
        zero=all(M[i][i]+M[i+1][i+1]-M[i][i+1]-M[i+1][i]==0 for i in range(start,end-1))
        if zero:
            assert l==3 and start==0 and a[0]==b[0]==0 and dd>=1
            exc+=1
        else:
            assert dd>=l-1
            sup+=l
    assert exc<=1 and sup<=2*(d-exc)

def main():
    c=0
    for n in range(1,16):
        for l in comps(n):shape(l);c+=1
    rng=random.Random(81201);p=0
    for m in range(2,8):
        for trial in range(10):
            a=sorted(rng.sample(range(m+5),m))
            b=sorted(rng.sample(range(m+5),m))
            for perm in itertools.permutations(range(m)):blocks(a,b,perm);p+=1
    print("PASS",c,"compositions;",p,"permutations")

if __name__=="__main__":main()
