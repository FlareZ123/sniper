#!/usr/bin/env python3
"""Exact cutoff enumeration of every split six-mark four-chord pattern.
Only integer arithmetic in the exhaustive portion.  The analytic flow/trace
reduction and cutoff sufficiency are proved in the accompanying manuscript.
"""
from itertools import combinations, product
from collections import Counter
from math import gcd

CAP_MILLI=(2285,2248,2269,2234,2204,2167)
N=6
DEN=6000

def ind(js):
    s=set(j%6 for j in js)
    return [int(i in s) for i in range(6)]

def base_matrix(odd,left0,left1,w0,w1):
    vecs=[(ind([j-1,j]),1) for j in range(6) if j not in (0,odd)]
    vecs += [(ind([j-1,l-1,l]),w) for j,l,w in ((0,left0,w0),(odd,left1,w1)) if w]
    return [[sum(w*v[i]*v[j] for v,w in vecs) for j in range(6)] for i in range(6)]

def quad(Q,u):return sum(u[i]*Q[i][j]*u[j] for i in range(6) for j in range(6))

def compressed(Q,z):
    return [[Q[i][j]-Q[i][5]-Q[5][j]+Q[5][5]+z[5]+(z[i] if i==j else 0) for j in range(5)] for i in range(5)]

def psd(A):
    """Integer Schur complements; all multipliers are positive pivots."""
    A=[row[:] for row in A]
    while A:
        d=A[0][0]
        if d<0:return False
        if d==0:
            if any(A[0][1:]):return False
            A=[row[1:] for row in A[1:]]
        else:
            A=[[d*A[i][j]-A[i][0]*A[0][j] for j in range(1,len(A))] for i in range(1,len(A))]
            # common positive factor can be removed to limit integer growth
            g=0
            for row in A:
                for x in row:g=gcd(g,x)
            if g>1:A=[[x//g for x in row] for row in A]
    return True

def cap_matrix(Q,z,cap):
    M=compressed(Q,z)
    return [[cap*(1+int(i==j))-DEN*M[i][j] for j in range(5)] for i in range(5)]

def z_vectors(Q,S,cap):
    # Test all half/half cuts; their diagonal contribution is 9*S.
    for subset in combinations(range(6),3):
        u=[3 if i in subset else -3 for i in range(6)]
        if DEN*(9*S+quad(Q,u))>54*cap:return
    ub=[]
    for i in range(6):
        u=[6*int(j==i)-1 for j in range(6)]
        ub.append((30*cap-DEN*(S+quad(Q,u)))//(24*DEN))
    if sum(ub)<S:return
    pair=[[0]*6 for _ in range(6)]
    for i,j in combinations(range(6),2):
        u=[int(k==i)-int(k==j) for k in range(6)]
        b=(2*cap-DEN*quad(Q,u))//DEN
        u=[6*int(k in (i,j))-2 for k in range(6)]
        b=min(b,(48*cap-DEN*(4*S+quad(Q,u)))//(12*DEN))
        pair[i][j]=pair[j][i]=b
    def rec(inds,upper,rem,assigned):
        if sum(upper)<rem:return
        if len(inds)==1:
            if rem<=upper[0]:
                out=assigned[:];out[inds[0]]=rem
                yield tuple(out)
            return
        i=inds[0];rest=inds[1:];uprest=upper[1:]
        for zi in range(rem-sum(uprest),upper[0]+1):
            up=[min(b,pair[i][j]-zi) for j,b in zip(rest,uprest)]
            if sum(up)<rem-zi:continue
            out=assigned[:];out[i]=zi
            yield from rec(rest,up,rem-zi,out)
    yield from rec(list(range(6)),ub,S,[0]*6)

def search(r):
    cap=6*CAP_MILLI[r]+1000*r
    # Trace is (16+2*W)/3 on the five-dimensional mean-zero subspace.
    maxW=(15*CAP_MILLI[r]-16000)//2000
    survivors=[];cnt=Counter()
    for odd in (1,3):
      for W in range(maxW+1):
       for w0 in range(W+1):
        w1=W-w0
        l0s=(2,4) if w0 else (2,)
        ls=tuple(j for j in range(1,6,2) if j!=odd)
        l1s=ls if w1 else ls[:1]
        for l0,l1 in product(l0s,l1s):
            Q=base_matrix(odd,l0,l1,w0,w1);cnt['topologies']+=1
            for z in z_vectors(Q,r-W,cap):
                cnt['vectors']+=1
                if psd(cap_matrix(Q,z,cap)):
                    survivors.append((odd,l0,l1,w0,w1,z));cnt['survivors']+=1
    return maxW,cnt,survivors

if __name__=='__main__':
    for r in range(6):
        W,cnt,s=search(r)
        print(r,'Wmax',W,dict(cnt),flush=True)
        for t in s: print(' ',t,flush=True)
