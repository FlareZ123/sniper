#!/usr/bin/env python3
"""Exact diagnostics, not the proof of the asymptotic factorization lemma."""
from itertools import combinations
from math import gcd,lcm
from random import Random
import sympy as sp

def special(m):
    s=[1]
    while len(s)<m:
        d=lcm(*s)
        s=[d]+[d+x for x in s]
    assert all(a!=b and a%abs(a-b)==b%abs(a-b)==0 for a,b in combinations(s,2))
    return s

def directions(h,m):
    return [sp.Matrix([t**i for i in reversed(range(h))]) for t in special(m)]

def iroot(n,k):
    return int(sp.integer_nthroot(n,k)[0])

def divide_near(n,k,Q,r,s,cap=3000):
    assert (r*s-n)%Q==0
    q=iroot(n,k); a0=max(1,q+(r-q)%Q)
    width=min(cap,max(3,int(q**((1/k+2/(k+1))/2))))
    best=None
    for a in range(a0,a0+Q*width,Q):
        x=n//a; b0=x-(x-s)%Q
        for b in (b0,b0+Q):
            if b<=0: continue
            score=abs(n-a*b)+abs(a-q)
            if best is None or score<best[0]: best=(score,a,b)
    if best is None: raise ValueError('diagnostic scale too small')
    _,a,b=best
    assert (a-r)%Q==(b-s)%Q==(n-a*b)%Q==0
    return a,b

def near_matrix(n,h,C):
    Q=C**h
    def rec(N,k):
        if k==1: return sp.Matrix([[N]])
        a,b=divide_near(N,k,Q,N%Q,1)
        A=rec(b,k-1).row_join(sp.zeros(k-1,1)).col_join(sp.zeros(1,k))
        A[k-1,k-2]=C; A[k-1,k-1]=a
        A[0,k-1]=(-1)**(k-1)*(N-a*b)//C**(k-1)
        assert A.det()==N and A[0,k-1]%C==0
        return A
    return rec(n,h)

def matchecks(B,vs,C,seed):
    h=B.rows; n=int(B.det()); q=iroot(n,h)
    assert gcd(C,int(B[:h-1,:h-1].det()))==1
    assert all((B[i,j]-(1 if i==j else 0))%C==0 for i in range(h) for j in range(h) if not (i==j==h-1))
    u=B.adjugate()[h-1,:]
    assert gcd(n,*map(int,u))==1 and u*B==sp.Matrix([[0]*(h-1)+[n]])
    count=0; dev=0; rng=Random(seed)
    for inds in combinations(range(len(vs)),h):
        M=sp.Matrix.hstack(*(vs[i] for i in inds)); det=int(M.det())
        assert C%abs(det)==0 and all(x.q==1 for x in M.inv()[:,h-1])
        for signs in (tuple([1]*h),tuple((-1)**i for i in range(h))):
            A=M*sp.diag(*signs); V=A.inv()*B*A
            assert all(x.q==1 for x in V) and V.det()==n
            coeff=[int((u*A)[j]) for j in range(h)]
            assert gcd(n,*coeff)==1
            basis=[0]*h; g=n
            for j,c in enumerate(coeff):
                x,y,d=map(int,sp.gcdex(g,c))
                basis=[x*a for a in basis]; basis[j]+=y; g=d
            assert g==1 and sum(a*b for a,b in zip(basis,coeff))%n==1
            E=V-q*sp.eye(h)
            R=max(sum(abs(E[i,j]) for j in range(h)) for i in range(h)); dev=max(dev,int(R))
            for target in [0,1,n-1]+[rng.randrange(n) for _ in range(8)]:
                z=sp.Matrix([target*b for b in basis]); theta=V.inv()*z
                z2=z-V*sp.Matrix([sp.floor(a) for a in theta])
                assert all(a.q==1 and -R<=a<=q+R for a in z2)
                assert (u*A*z2)[0]%n==target
                count+=1
    return count,dev

def main():
    rng=Random(9122026); total=0
    for h,m in [(2,3),(3,3),(4,4)]:
        vs=directions(h,m)
        C=lcm(*(abs(int(sp.Matrix.hstack(*(vs[i] for i in I)).det())) for I in combinations(range(m),h)))
        for exp in [4,5,6]:
            root=max(10**exp,100*C**h)
            n=root**h+rng.randrange(1,root**h//100)
            B=near_matrix(n,h,C); count,dev=matchecks(B,vs,C,seed=n); total+=count
            print(f'h={h}, m={m}, C={C}, q={iroot(n,h)}, reductions={count}, max_row_deviation/q={dev/iroot(n,h):.6g}')
    vs=directions(2,3); C=2; tags=[0,1,2]; w=3
    for n in [101,102,107,110,127,128,131,150,151,201]:
        B=near_matrix(n,2,C); u=B.adjugate()[1,:]; q=iroot(n,2)
        R=max(int(sum(abs(x) for x in (M.inv()*B*M-q*sp.eye(2))[i,:]))
              for I in combinations(range(3),2)
              for M in [sp.Matrix.hstack(*(vs[j] for j in I)] for i in range(2))
        segments=[{(b+w*int((u*v)[0])*t)%(w*n) for t in range(-R,q+R+1)} for b,v in zip(tags,vs)]
        assert all(not segments[i]&segments[j] for i,j in combinations(range(3),2))
        sums={(a+b)%(w*n) for i,j in combinations(range(3),2) for a in segments[i] for b in segments[j]}
        assert len(sums)==w*n
    print('PASS:',total,'exact target reductions; 10 arbitrary-multiple strict covers (noncoprime included)')

if __name__=='__main__': main()
