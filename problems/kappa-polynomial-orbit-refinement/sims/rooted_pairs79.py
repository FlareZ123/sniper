#!/usr/bin/env python3
"""Exact rank/unrank of rooted decorated connected permutation pairs.
Parameters a,b,c,d > 0: first cycle has a colors and zero-sum Z/b labels;
second has c colors and zero-sum Z/d labels. Root is canonical dart 0.
All tuples are exact integers; no random acceptance criterion.
"""
from itertools import permutations
from math import factorial, comb, prod
from random import Random
from functools import lru_cache

# A decoration is (permutation, per-dart cycle color, per-dart residue).
# A pair is a tuple of two such decorations. Canonical labels come from
# BFS using the forward first permutation and then the forward second.
def canon(pair, root=0, return_order=False):
    p,q=pair[0][0],pair[1][0]
    order=[root]; idx={root:0}
    for x in order:
        for y in (p[x],q[x]):
            if y not in idx:
                idx[y]=len(order); order.append(y)
    out=tuple((tuple(idx[v[x]] for x in order),tuple(col[x] for x in order),tuple(res[x] for x in order)) for v,col,res in pair)
    return (out,order) if return_order else out

def insert(dec,anchor,mod,label,color):
    p,C,R=map(list,dec); n=len(p)
    if anchor is None:
        p.append(n); C.append(color); R.append(0)
    else:
        y=p[anchor]; p[anchor]=n; p.append(y)
        C.append(C[y]); R[y]=(R[y]-label)%mod; R.append(label)
    return tuple(p),tuple(C),tuple(R)

def erase(dec,mod):
    p,C,R=map(list,dec); n=len(p); r=n-1
    # Delete last dart. Canonical pair initially root 0; rank() relabels it.
    a=p.index(r); y=p[r]; label=R[r]; color=C[r]
    if a==r:
        anchor=None; assert y==r and label==0
    else:
        anchor=a; p[a]=y; R[y]=(R[y]+label)%mod
    return (tuple(p[:-1]),tuple(C[:-1]),tuple(R[:-1])),anchor,label,color

def relabel(pair,order):
    idx={x:i for i,x in enumerate(order)}
    return tuple((tuple(idx[v[x]] for x in order),tuple(col[x] for x in order),tuple(res[x] for x in order)) for v,col,res in pair)

def union(P,Q):
    k=len(P[0][0]); return tuple((p+tuple(k+x for x in q),c+d,r+s) for (p,c,r),(q,d,s) in zip(P,Q))

@lru_cache(None)
def counts(n,a,b,c,d):
    assert min(a,b,c,d)>0
    D=[0,a*c]
    for k in range(2,n+1):
        D.append((a*d+c*b+(k-1)*b*d)*D[k-1]+b*d*sum(D[i]*D[k-1-i] for i in range(1,k-1)))
    return tuple(D[:n+1])

def unrank(n,k,a=1,b=1,c=1,d=1):
    D=counts(n,a,b,c,d); assert n>=1 and 0<=k<D[n]
    if n==1:
        x,y=divmod(k,c)
        return (((0,),(x,),(0,)),((0,),(y,),(0,)))
    m=n-1; M=D[m]
    if k<a*d*M:
        color,label=divmod(k//M,d); P=unrank(m,k%M,a,b,c,d)
        W=(insert(P[0],None,b,0,color),insert(P[1],0,d,label,0))
    else:
        k-=a*d*M
        if k<c*b*M:
            color,label=divmod(k//M,b); P=unrank(m,k%M,a,b,c,d)
            W=(insert(P[0],0,b,label,0),insert(P[1],None,d,0,color))
        else:
            k-=c*b*M
            if k<m*b*d*M:
                j,z=divmod(k//M,b*d); x,y=divmod(z,d); P=unrank(m,k%M,a,b,c,d)
                W=(insert(P[0],0,b,x,0),insert(P[1],j,d,y,0))
            else:
                k-=m*b*d*M
                for i in range(1,m):
                    J=D[i]*D[m-i]; N=b*d*J
                    if k>=N: k-=N; continue
                    x,y=divmod(k//J,d); s,t=divmod(k%J,D[m-i]); P=union(unrank(i,s,a,b,c,d),unrank(m-i,t,a,b,c,d))
                    W=(insert(P[0],0,b,x,0),insert(P[1],i,d,y,0)); break
                else: raise AssertionError('rank overflow')
    return canon(W,m)

def rank(pair,a=1,b=1,c=1,d=1):
    pair=canon(pair); n=len(pair[0][0]); D=counts(n,a,b,c,d)
    if n==1:
        return pair[0][1][0]*c+pair[1][1][0]
    m=n-1; M=D[m]; P=relabel(pair,tuple(range(1,n))+(0,))
    p,i,x,X=erase(P[0],b); q,j,y,Y=erase(P[1],d); P=(p,q)
    if i is None:
        assert j is not None
        return (X*d+y)*M+rank(canon(P,j),a,b,c,d)
    if j is None:
        return a*d*M+(Y*b+x)*M+rank(canon(P,i),a,b,c,d)
    Q,order=canon(P,i,True); base=(a*d+c*b)*M
    if len(order)==m:
        return base+(order.index(j)*b*d+x*d+y)*M+rank(Q,a,b,c,d)
    R=canon(P,j); h=len(order); assert len(R[0][0])==m-h
    base+=m*b*d*M+sum(b*d*D[u]*D[m-u] for u in range(1,h))
    J=D[h]*D[m-h]
    return base+(x*d+y)*J+rank(Q,a,b,c,d)*D[m-h]+rank(R,a,b,c,d)

def cycles(p):
    seen=set(); out=[]
    for x in range(len(p)):
        if x in seen: continue
        C=[]; y=x
        while y not in seen:
            C.append(y); seen.add(y); y=p[y]
        out.append(C)
    return out

def valid(pair,a,b,c,d):
    n=len(pair[0][0]); assert len(canon(pair)[0][0])==n
    for (p,C,R),A,B in zip(pair,(a,c),(b,d)):
        assert sorted(p)==list(range(n)); assert all(0<=x<A for x in C) and all(0<=x<B for x in R)
        for cyc in cycles(p):
            assert len({C[x] for x in cyc})==1 and sum(R[x] for x in cyc)%B==0

def check():
    # Independent labeled recurrence, no rooted grammar or canonicalization.
    rng=Random(7920261207); arith=0; exhaustive=0; random=0
    for a,b,c,d in ((1,1,1,1),(1,1,3,2),(1,1,1,2),(2,3,4,2),(4,1,1,3)):
        A=[1]; T=[0]; D=counts(50,a,b,c,d)
        for n in range(1,51):
            A.append(A[-1]*(a+(n-1)*b)*(c+(n-1)*d))
            T.append(A[n]-sum(comb(n-1,j-1)*T[j]*A[n-j] for j in range(1,n)))
            assert T[n]==factorial(n-1)*D[n]; arith+=1
        for n in range(1,10):
            if D[n]>10000: break
            found=set()
            for k in range(D[n]):
                W=unrank(n,k,a,b,c,d); valid(W,a,b,c,d)
                assert W not in found; found.add(W); assert rank(W,a,b,c,d)==k
                exhaustive+=1
        for n in range(1,31):
            for _ in range(10):
                k=rng.randrange(D[n]); W=unrank(n,k,a,b,c,d); valid(W,a,b,c,d)
                assert rank(W,a,b,c,d)==k; random+=1
    literal=0; D=counts(6,1,1,1,1)
    for n in range(1,6):
        P=list(permutations(range(n))); z=(0,)*n; seen=set()
        for p in P:
            for q in P:
                W=canon(((p,z,z),(q,z,z)))
                if len(W[0][0])!=n: continue
                k=rank(W); assert unrank(n,k)==W; seen.add(k); literal+=1
        assert seen==set(range(D[n]))
    print(f'PASS arithmetic={arith} exhaustive_decorated={exhaustive} random={random} literal_transitive_pairs={literal}')

if __name__=='__main__': check()
