#!/usr/bin/env python3
"""Exact certificate for the minimum order of an imaginary independence root.
Python 3 standard library only. See README.md for the completeness proof.
"""
from itertools import combinations, combinations_with_replacement
from math import comb
from bisect import bisect_left
from fractions import Fraction

N = 12
P = 1009  # prime, > max_{0<=k<=12} binom(12,k) = 924

class Bounds:
    def __init__(self, r):
        self.r = r
        self.L = [comb(r,k) for k in range(r+1)]
        self.L[1] = N
        self.U = [comb(r,k)*N**k//r**k for k in range(r+1)]
        # Fisher--Ryan / Maclaurin, and elementary clique incidence.
        self.M = [None]*(r+1)
        self.A = [None]*(r+1)
        for k in range(1,r):
            lim = [-1]*(self.U[k]+1)
            b = self.L[k+1]-1
            for a in range(self.L[k],self.U[k]+1):
                while b+1 <= self.U[k+1] and (
                    (b+1)**k*comb(r,k)**(k+1)
                    <= a**(k+1)*comb(r,k+1)**k
                    and (k+1)*(b+1) <= (N-k)*a):
                    b += 1
                lim[a] = b
            self.M[k] = lim
            self.A[k] = [bisect_left(lim,b,self.L[k]) for b in range(self.U[k+1]+1)]

    def pair(self,k,a,b):
        return self.L[k]<=a<=self.U[k] and self.L[k+1]<=b<=self.M[k][a]

    def edge_tri(self,e,t):
        # Goodman via degrees; and maximum-clique-core triangle bound.
        if 3*N*t < e*(4*e-N*N):
            return False
        m=N-self.r
        s=max(0,e-comb(self.r,2)-comb(m,2))
        a,b=divmod(s,m)
        return t>=comb(self.r,3)+(m-b)*comb(a,2)+b*comb(a+1,2)

    def ok(self,v):
        assert len(v)==self.r+1 and v[0]==1 and v[1]==N
        return self.edge_tri(v[2],v[3]) and all(
            self.pair(k,v[k],v[k+1]) for k in range(1,self.r))

    def multiples(self,k,m):
        return range(((self.L[k]+m-1)//m)*m,self.U[k]+1,m)


def rational_candidates(B):
    r,L,U=B.r,B.L,B.U
    for e in range(L[2],U[2]+1):
        for t in range(L[3],B.M[2][e]+1):
            if not B.edge_tri(e,t):
                continue
            for m in range(1,t//N+1):
                if r==4:
                    if t==N*m:
                        yield (1,N,e,t,m*(e-m))
                elif r==5:
                    yield (1,N,e,t,m*(e-m),m*(t-N*m))
                elif r==6:
                    c5=m*(t-N*m)
                    if not L[5]<=c5<=U[5]: continue
                    for c6 in B.multiples(6,m):
                        yield (1,N,e,t,m*e-m*m+c6//m,c5,c6)
                else:
                    for c7 in B.multiples(7,m):
                        c5=m*t-m*m*N+c7//m
                        if not L[5]<=c5<=U[5] or not B.pair(5,c5,L[6]):
                            continue
                        if r==7:
                            for c6 in B.multiples(6,m):
                                yield (1,N,e,t,m*e-m*m+c6//m,c5,c6,c7)
                        else:
                            lo6,hi6=B.A[6][c7],B.M[5][c5]
                            if lo6>hi6: continue
                            lo4,hi4=B.A[4][c5],B.M[3][t]
                            if lo4>hi4: continue
                            for c8 in B.multiples(8,m):
                                if not B.pair(7,c7,c8): continue
                                offset=-m*m*e+m**3+c8//m
                                start=max(lo4,(lo6-offset+m-1)//m)
                                stop=min(hi4,(hi6-offset)//m)
                                for c4 in range(start,stop+1):
                                    c6=m*c4+offset
                                    yield (1,N,e,t,c4,c5,c6,c7,c8)


def degree_two_candidates(B):
    r,L,U=B.r,B.L,B.U
    if r<6: return
    for a in range(1,U[3]//N+1):
        for b in range(1,(U[5]//N if r==6 else U[7])+1):
            if a*a<=4*b: continue
            if r==6:
                for q in range(1,U[6]//b+1):
                    yield (1,N,a+q,N*a,b+a*q,N*b,b*q)
            else:
                for p in range(1,min(U[7]//b,U[3]-N*a)+1):
                    c3=N*a+p; c5=N*b+a*p; c7=b*p
                    if not L[5]<=c5<=U[5] or not L[7]<=c7<=U[7]: continue
                    for e in range(L[2],U[2]+1):
                        if not B.pair(2,e,c3) or not B.edge_tri(e,c3): continue
                        q=e-a
                        if r==7:
                            yield (1,N,e,c3,b+a*q,c5,b*q,c7)
                        else:
                            for w in range(1,U[8]//b+1):
                                yield (1,N,e,c3,b+a*q+w,c5,b*q+a*w,c7,b*w)


def degree_three_candidates(B):
    if B.r!=8: return
    U=B.U
    for a in range(1,U[3]//N+1):
        for b in range(1,U[5]//N+1):
            for c in range(1,U[7]//N+1):
                for q in range(1,U[8]//c+1):
                    yield (1,N,a+q,N*a,b+a*q,N*b,c+b*q,N*c,c*q)


def trim(a):
    while a and a[-1]==0: a.pop()
    return a


def gcd_degree_mod(a,b):
    a=trim([x%P for x in a]); b=trim([x%P for x in b])
    while b:
        inv=pow(b[-1],-1,P)
        while len(a)>=len(b):
            d=len(a)-len(b); q=a[-1]*inv%P
            for j,x in enumerate(b): a[d+j]=(a[d+j]-q*x)%P
            trim(a)
        a,b=b,a
    return len(a)-1


def gcd_degree_Q(a,b):
    a=trim(list(map(Fraction,a))); b=trim(list(map(Fraction,b)))
    while b:
        while len(a)>=len(b):
            d=len(a)-len(b); q=a[-1]/b[-1]
            for j,x in enumerate(b): a[d+j]-=q*x
            trim(a)
        a,b=b,a
    return len(a)-1


def clique_vectors_large_r(r):
    m=N-r
    edges=list(combinations(range(m),2))
    cases=0; vectors=set()
    for bits in range(1<<len(edges)):
        adj=[0]*m
        for k,(i,j) in enumerate(edges):
            if bits>>k&1:
                adj[i]|=1<<j; adj[j]|=1<<i
        cl=[]
        for t in range(1,1<<m):
            if all((t^(1<<j))&~adj[j]==0 for j in range(m) if t>>j&1):
                cl.append((t,t.bit_count()))
        # Core vertices are interchangeable: sorted external-neighbor masks
        # exhaust all possible bipartite incidence matrices modulo core labels.
        for cols in combinations_with_replacement(range(1<<m),r):
            cases+=1
            data=[]
            for t,s in cl:
                d=sum(col&t==t for col in cols)
                if d+s>r: break  # impossible for a maximum r-clique
                data.append((s,d))
            else:
                v=[comb(r,k) for k in range(r+1)]
                for s,d in data:
                    for k in range(d+1): v[s+k]+=comb(d,k)
                vectors.add(tuple(v))
    return cases,vectors


def witness():
    # Complement H: 8-clique, outside K_{2,3}, cross masks as below.
    r=8; n=13
    masks=[3,12,48,192,192]
    adj=[0]*n
    def edge(i,j):
        adj[i]|=1<<j; adj[j]|=1<<i
    for i,j in combinations(range(r),2): edge(i,j)
    for a in (8,9):
        for b in (10,11,12): edge(a,b)
    for j,mask in enumerate(masks,r):
        for i in range(r):
            if mask>>i&1: edge(i,j)
    counts=[0]*(n+1)
    for t in range(1<<n):
        if all((t^(1<<j))&~adj[j]==0 for j in range(n) if t>>j&1):
            counts[t.bit_count()]+=1
    assert trim(counts)==[1,13,44,61,70,56,28,8,1]
    assert sum(counts[::4])==sum(counts[2::4])
    assert sum(counts[1::4])==sum(counts[3::4])
    return counts


def main():
    print('13-vertex witness:',witness())
    for r in range(4,9):
        B=Bounds(r); totals=[]
        for candidates in (rational_candidates,degree_two_candidates,degree_three_candidates):
            survivors=[v for v in candidates(B) if B.ok(v)]
            totals.append(len(survivors))
            assert not survivors,(r,survivors[:3])
        print('r =',r,'survivors by factor degree:',totals,flush=True)
    for r in range(9,13):
        cases,vectors=clique_vectors_large_r(r)
        bad=[v for v in vectors if gcd_degree_mod(v[::2],v[1::2])>0]
        print('r =',r,'incidence cases:',cases,'distinct clique vectors:',len(vectors),
              'modular gcd survivors:',len(bad),flush=True)
        exact=[v for v in bad if gcd_degree_Q(v[::2],v[1::2])>0]
        print('  exact gcd survivors:',len(exact),flush=True)
        assert not exact,exact[:3]
    print('CERTIFICATE PASSED: minimum order 13')

if __name__=='__main__': main()
