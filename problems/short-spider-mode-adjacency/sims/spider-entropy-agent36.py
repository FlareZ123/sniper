#!/usr/bin/env python3
"""Independent exact regression for the spider entropy-curvature theorem."""
from itertools import product
from fractions import Fraction
from math import factorial
from random import Random

def add(a,b):
    z=[0]*max(len(a),len(b))
    for i,c in enumerate(a): z[i]+=c
    for i,c in enumerate(b): z[i]+=c
    while len(z)>1 and z[-1]==0: z.pop()
    return z

def sub(a,b): return add(a,[-x for x in b])
def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b): z[i+j]+=c*d
    while len(z)>1 and z[-1]==0: z.pop()
    return z
def shift(a,m=1):return [0]*m+a
def at(a,i):return a[i] if 0<=i<len(a) else 0
def lr(a,b):
    n=max(len(a),len(b))
    return all(at(a,i)*at(b,j)>=at(a,j)*at(b,i) for i in range(n) for j in range(i+1,n))
def lc(a):return all(a[i]*a[i]>=a[i-1]*a[i+1] for i in range(1,len(a)-1))
def ulc(a,n):return all(a[i]*a[i]*i*(n-i)>=a[i-1]*a[i+1]*(i+1)*(n-i+1) for i in range(1,len(a)-1))
def e(a,j):return Fraction((j+1)*at(a,j+1),a[j])
H=[[1],[1,1],[1,2]]
for L in range(3,251):H.append(add(add(H[-1],shift(H[-2])),shift(H[-3],2)))
K=[[1],[1]]+[add(H[L-1],shift(H[L-2])) for L in range(2,len(H))]
J=[[1],[0]]+[shift(H[L-2]) for L in range(2,len(H))]
leg_states=extension_checks=0
for L in range(1,13):
    for kflag in (False,True):
        def valid(s):
            if L==1:return not(kflag and s[0])
            return not(s[-1] and s[-2]) and not(kflag and s[0] and s[1]) and all(not all(s[i:i+3]) for i in range(L-2))
        def exts(s):return [s[:i]+(1,)+s[i+1:] for i,b in enumerate(s) if not b and valid(s[:i]+(1,)+s[i+1:])]
        poly=[0]*(L+1)
        for s in product((0,1),repeat=L):
            if not valid(s):continue
            leg_states+=1;poly[sum(s)]+=1
            ext=exts(s)
            if not kflag:assert len(ext)>=L-2*sum(s)
            for z in ext:
                extension_checks+=1;assert len(exts(z))>=len(ext)-3,(L,kflag,s,z)
        while len(poly)>1 and not poly[-1]:poly.pop()
        assert poly==(K[L] if kflag else H[L])
for L in range(1,251):
    assert ulc(H[L],L) and ulc(K[L],L)
    assert lr(K[L],H[L]) and lr(H[L],shift(K[L]))
    B=sub(H[L],K[L]);assert lr(B,shift(H[L],1 if L==1 else 2))
    if L>=2:assert lr(H[L-1],J[L]) and lr(J[L],shift(H[L-1]))
    for a in (H[L],K[L]):
        for j in range(len(a)-1):assert 0<=e(a,j)-e(a,j+1)<=3
assert sum((Fraction(8,5)**k/Fraction(factorial(k)) for k in range(9)),Fraction(0))>Fraction(400,82)
assert Fraction(82)*Fraction(51,49)*Fraction(400,99)**2<1400
assert Fraction(1400,400)<Fraction(39,10)
assert 40*400*401>=39*402**2
assert 20*(328*230+168)*21**230<39*22**230
def partitions(n,m=1):
    if n==0:yield ()
    for L in range(m,n+1):
        for tail in partitions(n-L,L):yield (L,)+tail
count=rank_count=entropy_checks=0
def test(ls):
    global count,rank_count,entropy_checks
    n=sum(ls);u=k=z=[1]
    for L in ls:u=mul(u,H[L]);k=mul(k,K[L]);z=mul(z,J[L])
    v=sub(k,z);R=add(u,shift(v));assert lc(v),ls
    assert len(v)<=len(k)<=len(v)+1
    assert all(at(v,j)*at(k,j+1)>=at(v,j+1)*at(k,j) for j in range(len(k)))
    assert all(at(k,j)*at(v,j)>=at(k,j+1)*at(v,j-1) for j in range(len(k)))
    M=max(range(len(u)),key=lambda i:(u[i],i));l=(3*(n+2))//11
    assert all(R[i]>=R[i-1] for i in range(1,min(l+1,len(R))))
    assert all(R[i+1]<=R[i] for i in range(M+1,len(R)-1))
    falling=False
    for i in range(1,len(R)):
        if R[i]<R[i-1]:falling=True
        if falling:assert R[i]<=R[i-1],(ls,i)
    for i in range(max(l+1,2),M+1):
        rank_count+=1
        if n>=400:assert R[i]**2>at(R,i-1)*at(R,i+1),(ls,i)
    count+=1
    if n>=150 and count%3==0:
        for j in {max(2,l-1),max(2,M-2)}:
            if j+1>=len(u) or u[j+1]<u[j]:continue
            E=e(u,j);A=u;prefix=[1]
            for idx,L in enumerate(ls):
                W=prefix
                for L2 in ls[idx+1:]:W=mul(W,H[L2])
                C=mul(W,K[L]);prefix=mul(prefix,K[L])
                if at(C,j)==0:break
                d=e(A,j)-e(C,j);p=Fraction(A[j]-C[j],A[j]);g=1-p
                assert 0<=d/E<=Fraction(4,j+1)
                assert d/E<=Fraction(8,j-1)*p/g
                entropy_checks+=1;A=C
for n in range(1,26):
    for ls in partitions(n):test(ls)
rng=Random(36)
for ls in [(2,)*200,(1,)*400,(3,)*134,(4,)*100,(1,)*20+(2,)*190,(4,)*12+(2,)*176,(1,4,125,250),(5,13,57,150,180),(3,)*25+(2,)*200]:test(ls)
for _ in range(36):
    t=rng.randrange(3,18);ls=tuple(rng.randrange(2,61) for _ in range(t));test(ls)
print('PASS',dict(leg_states=leg_states,pointwise_extension_checks=extension_checks,leg_lengths=250,spiders=count,central_rows=rank_count,entropy_restrictions=entropy_checks))
