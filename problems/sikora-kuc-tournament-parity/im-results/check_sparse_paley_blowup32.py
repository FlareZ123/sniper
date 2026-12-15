#!/usr/bin/env python3
"""Exact finite regression checks for Agent 32's sparse-module transfer.
No numerical evidence is used as a proof of the analytic asymptotic theorem.
"""
from itertools import combinations, product
from math import factorial, prod, comb
from fractions import Fraction as F
import random

def tournament(q, mask):
    B = [[0]*q for _ in range(q)]
    for k,(i,j) in enumerate(combinations(range(q),2)):
        B[i][j]=(mask>>k)&1
        B[j][i]=1-B[i][j]
    return B

def signmatrix(B):
    return [[0 if i==j else (-1)**B[i][j] for j in range(len(B))]
            for i in range(len(B))]

def good(B, S, tau):
    return all((-1)**sum(B[i][j] for j in S)==tau[i] for i in S)

def gmul(a,b):
    return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])

def check_identity(B,t,tau):
    q=len(B); s=signmatrix(B)
    lhs=0; re=im=0
    for Dmask in range(1<<q):
        D=[i for i in range(q) if Dmask>>i&1]
        if good(B,D,tau):
            lhs += prod(2*t[i] for i in D)
        term=(prod(t[i] for i in D),0)
        for i in range(q):
            if i not in D:
                term=gmul(term,(1,t[i]*tau[i]*prod(s[i][j] for j in D)))
        re+=term[0]; im+=term[1]
    assert lhs==re+im,(B,t,tau,lhs,re+im)

def check_moments(B,theta):
    q=len(B); s=signmatrix(B)
    vals=[]
    for mask in range(1<<q):
        D=[i for i in range(q) if mask>>i&1]
        w=prod(theta[i] if i in D else 1-theta[i] for i in range(q))
        z=[prod(s[i][j] for j in D) for i in range(q)]
        vals.append((w,z))
    count=0
    # Distinct multiplicity vectors suffice, and include all-even and mixed.
    for ex in product(range(5),repeat=q):
        if sum(ex)>7: continue
        direct=sum(w*prod(z[i]**ex[i] for i in range(q)) for w,z in vals)
        rhs=prod(1-theta[j]+theta[j]*prod(s[i][j]**ex[i]
                                          for i in range(q)) for j in range(q))
        assert direct==rhs
        if all(e%2==0 for e in ex):
            assert direct==prod(1-theta[i] for i in range(q) if ex[i])
        count+=1
    return count

def build_blowup(T,blocks):
    q=len(T); L=len(blocks[0]); N=q*L
    B=[[0]*N for _ in range(N)]
    for i in range(N):
        for j in range(N):
            a,x=divmod(i,L); b,y=divmod(j,L)
            B[i][j]=blocks[a][x][y] if a==b else T[a][b]
    return B

def check_collision(T,blocks,m):
    q=len(T); L=len(blocks[0]); N=q*L
    B=build_blowup(T,blocks); target=(-1)**((m-1)//2)
    tau=[target]*N
    actual=0; distinct=0
    for S in combinations(range(N),m):
        if not good(B,S,tau): continue
        counts=tuple(sum(i//L==j for i in S) for j in range(q))
        assert all(k%4!=2 for k in counts)
        actual+=1
        if max(counts)<=1: distinct+=1
    # Exact occupancy factorization of successful unordered subsets.
    fac=0; local=[[{} for _ in range(L+1)] for _ in range(q)]
    for i in range(q):
        for k in range(L+1):
            for t in (1,-1):
                local[i][k][t]=sum(good(blocks[i],S,[t]*L)
                                    for S in combinations(range(L),k))
    for k in product(range(L+1),repeat=q):
        if sum(k)!=m:continue
        targets=[target*(-1)**sum(T[i][j]*k[j] for j in range(q))
                 for i in range(q)]
        fac+=prod(local[i][k[i]][targets[i]] for i in range(q))
    assert fac==actual
    # Literal (3) with the actual unary target, normalized as 2^m probability.
    # Internal sampling is the transitive lift of each finite internal block.
    # Repeated sublabels cannot succeed, so direct distinct subsets are exact.
    exact_repeats=F((actual-distinct)*2**m*factorial(m),N**m)
    bound=F(0)
    for k in product([0]+list(range(3,m+1)),repeat=q):
        r=sum(k)
        if not 0<r<=m: continue
        n=m-r; I={i for i in range(q) if k[i]}
        tau0=[target*(-1)**sum(T[x][i]*k[i] for i in I) for x in range(q)]
        singles=sum(good(T,S,tau0) for S in combinations(
                    [i for i in range(q) if i not in I],n))
        bn=F(2**n*factorial(n)*singles,q**n)
        coeff=F(factorial(m),factorial(n))
        for i in I: coeff*=F(2**k[i],q**k[i]*factorial(k[i]))
        bound+=coeff*bn
    assert exact_repeats<=bound
    return actual

def main():
    rng=random.Random(3205081)
    ids=mom=occ=0
    for q in (2,3,4,5):
        masks=range(1<<comb(q,2)) if q<=4 else rng.sample(range(1<<comb(q,2)),32)
        for mask in masks:
            B=tournament(q,mask)
            for tau in product((1,-1),repeat=q):
                check_identity(B,[1+(i%3) for i in range(q)],tau); ids+=1
    for q in (2,3,4,5):
        for _ in range(4):
            B=tournament(q,rng.randrange(1<<comb(q,2)))
            mom+=check_moments(B,[F(1+(i%2),5) for i in range(q)])
    tri=[tournament(3,0),tournament(3,2)]
    # Second mask is a directed cycle for the specified orientation convention.
    assert sorted(map(sum,tri[1]))==[1,1,1]
    for mask in range(8):
        T=tournament(3,mask)
        for blocks in product(tri,repeat=3):
            for m in (1,3,5,7,9):
                check_collision(T,blocks,m);occ+=1
    for _ in range(16):
        T=tournament(4,rng.randrange(64))
        blocks=[tournament(3,rng.randrange(8)) for i in range(4)]
        for m in (3,5,7):
            check_collision(T,blocks,m);occ+=1
    print("PASS:",ids,"marked generating identities;",mom,
          "exact product moments;",occ,"collision factorizations and bounds.")
if __name__=="__main__": main()
