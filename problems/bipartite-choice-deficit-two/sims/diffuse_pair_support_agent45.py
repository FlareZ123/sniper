#!/usr/bin/env python3
"""Exact rational diagnostics for diffuse-pair-support-agent45.md."""
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from functools import lru_cache
from math import factorial
from random import Random


def tay(x, n):
    return sum((x**j / factorial(j) for j in range(n+1)), Q(0))


def constants():
    eps, t, k, d = Q(1, 10**7), Q(399, 400), 22, 24
    Md = (d+1)**2 + d*(d+1)*(2*d+1)//6
    assert tay(Q(1),5)+Q(1,720)*Q(7,6) < Q(2719,1000)
    assert tay(Q(1),5)>Q(27,10) and Q(27,10)**7>400
    assert (7-t)/t < 7 and Q(2719,1000)<Q(25,9)
    assert tay(Q(9,25),3)>Q(10,7)
    assert tay(Q(709,1250),5)>Q(1250,709)
    assert tay(Q(1733,2500),6)>2
    assert tay(-Q(229,500),5)>Q(1719,2719)
    assert Md==5525
    D=Q(709,1250)**2 + 2*Q(7,10)**k + 5*eps*Md + 2*d*eps*t/(1-t)
    C=(1-t)/2 + 7*eps + Q(1733,2500)*D
    assert C==Q(2850609493977194318288917,12500000000000000000000000)
    assert C < Q(1141,5000) < Q(229,1000)
    assert Q(1141,5000)*287 <= Q(229,1000)*286
    assert eps*286/2 < Q(229,1000)
    print('Exact constants PASS:', C, '<', Q(1141,5000))


def wstar(X):
    n=len(X)
    y=[1-sum(row) for row in X]
    stars=[[] for _ in X]
    for i in range(n):
        stars[i].append((1<<i,y[i]))
        ns=[j for j in range(n) if X[i][j]]
        for k in range(1,len(ns)+1):
            for T in combinations(ns,k):
                if k==1 and T[0]<i: continue
                S=(i,)+T; mask=sum(1<<j for j in S); w=Q(1)
                for j in T: w*=X[i][j]
                for j in S: stars[j].append((mask,w))
    @lru_cache(None)
    def f(mask):
        if mask==0:return Q(1)
        i=(mask&-mask).bit_length()-1
        return sum((w*f(mask^s) for s,w in stars[i] if mask&s==s),Q(0))
    return f((1<<n)-1)


def det(A):
    A=[list(map(Q,row)) for row in A]; n=len(A); w=Q(1)
    for i in range(n):
        j=next((j for j in range(i,n) if A[j][i]),None)
        if j is None:return Q(0)
        if j!=i:A[j],A[i]=A[i],A[j];w=-w
        v=A[i][i];w*=v
        for j in range(i+1,n):
            c=A[j][i]/v
            for k in range(i+1,n):A[j][k]-=c*A[i][k]
    return w


def wmappings(X):
    n=len(X); y=[1-sum(row) for row in X]
    choices=[[(-1,y[i])]+[(j,X[i][j]) for j in range(n) if X[i][j]] for i in range(n)]
    ans=Q(0); ac=Q(0); bound_checks=0
    for C in product(*choices):
        f=[j for j,w in C]; w=Q(1)
        for j,a in C:w*=a
        if not w:continue
        incoming=[0]*n
        for i,j in enumerate(f):
            if j>=0:incoming[j]|=1<<i
        # Fixed points of the exact antitone label map.
        opts=[]
        for mask in range(1<<n):
            N=[(m&~mask).bit_count() for m in incoming]
            if all(bool(mask>>i&1)==bool(N[i]) for i in range(n)):
                D=sum(v==1 for v in N); opts.append((mask,D));ans+=w/Q(2**D)
        # Acyclicity independently tested by following arrows.
        cycle=False
        for i in range(n):
            seen=set()
            while i>=0 and i not in seen:seen.add(i);i=f[i]
            if i>=0:cycle=True;break
        if not cycle:
            ac+=w; assert len(opts)==1
            mask,D=opts[0]
            for k in (0,2,4,6):
                c=0
                for _ in range(k):c=sum(1<<i for i in range(n) if incoming[i]&~c)
                nex=sum(1<<i for i in range(n) if incoming[i]&~c)
                assert c&~mask==0 and mask&~nex==0
                U=sum(bool(m&~c) and (m&~nex).bit_count()<=1 for m in incoming)
                assert D<=U;bound_checks+=1
    assert ac==det([[int(i==j)-X[i][j] for j in range(n)] for i in range(n)])
    return ans,bound_checks


def histories(X, cap=8):
    n=len(X); cycles=[]
    for k in range(2,n+1):
        for T in combinations(range(n),k):
            for tail in permutations(T[1:]):
                cyc=(T[0],)+tail
                arr=tuple(zip(cyc,cyc[1:]+cyc[:1])); w=Q(1)
                for i,j in arr:w*=X[i][j]
                if w:cycles.append((arr,w))
    # Distinct histories represented by the per-vertex popped-arrow lists.
    layer=[{} for _ in range(cap+1)];layer[0][tuple(() for _ in X)]=Q(1)
    for r in range(cap+1):
        for h,w in layer[r].items():
            for arr,a in cycles:
                if r+len(arr)>cap:continue
                H=list(h)
                for i,j in arr:H[i]=H[i]+(j,)
                H=tuple(H); ww=w*a
                if H in layer[r+len(arr)]:assert layer[r+len(arr)][H]==ww
                else:layer[r+len(arr)][H]=ww
    # Coefficients of det(I-zX) by permutation expansion.
    poly=[Q(0)]*(n+1)
    for pi in permutations(range(n)):
        m=sum(i!=j for i,j in enumerate(pi)); w=Q((-1)**(m+sum(pi[i]>pi[j] for i in range(n) for j in range(i+1,n))))
        for i,j in enumerate(pi):
            if i!=j:w*=X[i][j]
        poly[m]+=w
    assert poly[0]==1
    inv=[Q(1)]
    for r in range(1,cap+1):inv.append(-sum((poly[j]*inv[r-j] for j in range(1,min(n,r)+1)),Q(0)))
    assert inv==[sum(L.values(),Q(0)) for L in layer]
    return sum(map(len,layer))


def main():
    constants(); rng=Random(451224); checks=0; graphs=0; heaps=0
    for n in range(1,6):
        for t in range(16):
            X=[[Q(0)]*n for _ in range(n)]
            edges=[(i,j,rng.randrange(5)) for i in range(n) for j in range(i+1,n)]
            degree=[sum(w for i,j,w in edges if v in (i,j)) for v in range(n)]
            denom=max(degree)+1+rng.randrange(4)
            for i,j,w in edges:X[i][j]=X[j][i]=Q(w,denom)
            w,c=wmappings(X); assert w==wstar(X),(X,w,wstar(X))
            checks+=c;graphs+=1
            if n<=4 and t<4:heaps+=histories(X)
    print('Mapping/forest identities PASS:',graphs,'graphs;',checks,'local dimer bounds;',heaps,'cycle-history prefixes')

if __name__=='__main__':main()
