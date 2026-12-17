#!/usr/bin/env python3
"""Independent exponent-seven diagnostics + mixed-sign residue strengthening.
Exact integer witness construction, conductor projection and finite arithmetic checks.
Does not replace the inherited full strict-mask exclusion certificate.
"""
from itertools import product
from math import isqrt, gcd
from fractions import Fraction
import numpy as np

def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))

def phi(p, j):
    return 1 if j == 0 else (p - 1) * p ** (j - 1)

def target(X, P, q):
    return min(X * P + q - 1, X * q + P - 1, P * q + X - 1)

def central_profiles():
    X = 128
    ans = []
    for p in range(3, isqrt(5 * X // 2) + 1):
        if not prime(p):
            continue
        a = 2
        while p**a < 5*X//2:
            P = p**a
            for q in range(3, 2*X+1):
                if q == p or not prime(q):
                    continue
                if X >= 2*max(P,q) or q >= 2*X+1:
                    continue
                if P >= 2*X and (q >= 5 or phi(p,a) >= 2*X):
                    continue
                ans.append((p,a,q))
            a += 1
    assert len(ans) == len(set(ans)) == 404
    expected = {(3,2):1270,(5,2):3302,(7,2):6350,(11,2):15494,
                (3,3):3554,(5,3):15998,(3,4):10406}
    got = {(p,a): X+127*p**a-p**(a-2) for p,a,q in ans
           if q==127 and p**a<X}
    assert got == expected
    assert {p**a:target(X,p**a,127)-T for (p,a),T in got.items()
            if target(X,p**a,127)>T} == {27:2,81:8,125:4}
    print('central profiles', len(ans), 'adjacent exceptional arithmetic PASS')

def witness(X, p, a, q):
    assert a >= 3 and gcd(X,p*q)==gcd(p,q)==1 and q%2
    P=p**a; d=p**(a-1); e=p**(a-2); n=d//e; h=P//d
    L=2*X*h*q
    J=np.zeros((h,q),dtype=np.int64)
    J[:,1:(q+1)//2]=1
    J[1:(h+1)//2,0]=1
    assert J[0,0]==0
    assert np.all((J+J[np.ix_((-np.arange(h))%h,(-np.arange(q))%q)]).ravel()[1:]==1)
    mu=X*(h*q-1); M=2*h*q-mu
    g=np.full(X,(n-1)*2*h*q-n*mu,dtype=np.int64); g[0]+=L
    G=np.zeros((n,X),dtype=np.int64); A=G.copy();G[0]=g; A[1]=g
    A[2,1],A[1,1]=A[1,1],0
    G[2,3],G[0,3]=G[0,3],0
    def fill(dest,src,row,x):
        amount=X*M-int(dest[row].sum()); dest[row,x]+=amount;dest[src,x]-=amount
    fill(G,0,1,1)
    for i in range(2,n): fill(G,0,i,2)
    fill(A,1,0,3)
    for i in range(2,n): fill(A,1,i,4)
    assert np.all(G.sum(axis=0)==g) and np.all(A.sum(axis=0)==g)
    assert np.all(G.sum(axis=1)==X*M) and np.all(A.sum(axis=1)==X*M)
    assert not np.any((G!=0)&(A!=0))
    F=np.zeros((X,P,q),dtype=np.int64)
    for t in range(h):
        F[:,d*t,:]=-L*J[t]; F[0,d*t,:]+=L
    for v in range(e,d,e):
        F[:,v,:]=h*L//X-L*J.sum(axis=0)
    for w in range(1,(e+1)//2):
        for i in range(n):
            v=w+e*i
            for y in range(v,P,d): F[:,y,:]=G[i,:,None]
            for y in range((-v)%d,P,d): F[:,y,:]=A[i,(-np.arange(X))%X,None]
    assert F[0,0,0]==L
    opposite=F[np.ix_((-np.arange(X))%X,(-np.arange(P))%P,(-np.arange(q))%q)]
    pairs=(F!=0)&(opposite!=0);pairs[0,0,0]=False
    assert not np.any(pairs)
    return F,L

def conductor_rank(F,p,a,q):
    X,P,Q=F.shape; b=X.bit_length()-1
    assert 2**b==X and P==p**a and Q==q
    support=[]; rank=0
    bound=int(np.max(np.abs(F)))*F.size*2*p*q
    assert bound < 2**63
    for i,j,k in product(range(b+1),range(a+1),range(2)):
        sizes=(2**i,p**j,q**k)
        S=F.reshape(X//sizes[0],sizes[0],P//sizes[1],sizes[1],q//sizes[2],sizes[2]).sum(axis=(0,2,4))
        for axis,(prime_,ex) in enumerate(zip((2,p,q),(i,j,k))):
            if not ex: continue
            Z=np.moveaxis(S,axis,0)
            n=Z.shape[0]//prime_
            W=Z.reshape((prime_,n)+Z.shape[1:])
            Z=(prime_*W-W.sum(axis=0,keepdims=True)).reshape(Z.shape)
            S=np.moveaxis(Z,0,axis)
        if np.any(S):
            support.append((i,j,k));rank+=phi(2,i)*phi(p,j)*phi(q,k)
    return rank,support

def residue_checks():
    n=0
    for p in (3,5,7,11,13):
        for r in range(1,7):
            E=p**r
            for mask in range(1,(1<<(r+1))-1):
                N=sum(phi(p,j) for j in range(r+1) if mask>>j&1)
                for h in (p,p*p,p**3):
                    lam=Fraction(2*N,h*E)
                    assert 0<lam<Fraction(2,h) and lam.denominator>h
                    assert lam.denominator%h==0
                    n+=1
    cases=0
    for m in range(2,32):
        for r,s,l in product(range(m),range(m),range(1,m)):
            if (r==0 or s==0) and (r==0 or (s+l)%m==0) and (s==0 or (r+l)%m==0):
                assert r==s==0
            cases+=1
    print('mixed-sign valuations',n,'residue quotient cases',cases,'PASS')

def selector_checks():
    total=0
    for h,q in ((3,5),(5,3),(3,7),(7,3)):
        pts=[(y,z) for y,z in product(range(h),range(q)) if (y,z)!=(0,0) and (y,z)<((-y)%h,(-z)%q)]
        for bits in range(1<<len(pts)):
            J=np.zeros((h,q),dtype=np.int64)
            for i,(y,z) in enumerate(pts):
                J[y,z]=(bits>>i)&1;J[-y%h,-z%q]=1-J[y,z]
            D=J-J[np.ix_((-np.arange(h))%h,(-np.arange(q))%q)]
            assert np.any(D-D[:,[0]]-D[[0],:])
            total+=1
    print('all selectors checked',total,'nonzero mixed odd part PASS')

def main():
    central_profiles();residue_checks();selector_checks()
    for p,a,q in ((3,3,127),(3,4,127),(5,3,127)):
        F,L=witness(128,p,a,q)
        rank,S=conductor_rank(F,p,a,q)
        expected=128+127*p**a-p**(a-2)
        assert rank==expected,(p,a,q,rank,expected,S)
        print('exact scaled witness',F.size,'denominator',L,'rank',rank,'blocks',len(S),'PASS')
    print('INDEPENDENT DIAGNOSTICS PASS (not the full lower census)')

if __name__=='__main__':main()
