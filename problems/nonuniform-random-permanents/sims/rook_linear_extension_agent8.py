#!/usr/bin/env python3
"""Exact replay of arbitrary-coefficient shared-path rook gadgets.
Run next to rook_basis_agent8.py (its independent exact matching DP).
"""
from itertools import product
from math import comb, factorial
from random import Random
from rook_basis_agent8 import Field, rook


def basis_tree(F,S):
    p=F.p; basis=[1]; edges=[]; coords={a:(a,) for a in range(p)}
    while len(basis)<F.f:
        hit=next(((i,s,F.mul(b,s)) for i,b in enumerate(basis) for s in S
                  if F.mul(b,s) not in coords),None)
        assert hit is not None, 'alphabet does not generate field'
        i,s,b=hit; child=len(basis); basis.append(b); edges.append((i,child,s))
        coords={F.add(a,F.mul(c,b)):t+(c,) for a,t in coords.items() for c in range(p)}
    assert len(coords)==F.q
    return basis,edges,coords


def shared_network(F,tree,c,terminal):
    basis,edges,coords=tree; f,p=F.f,F.p; h=(p-1).bit_length()
    n=f+h+int(terminal); B=[[int(i==j) for j in range(n)] for i in range(n)]
    for i,k,s in edges:B[i][k]=s
    for j in range(h):
        for k in range(j):B[f+j][f+k]=1
        if terminal:B[f+j][n-1]=1
    if not terminal:
        for beta in basis:c=F.add(c,F.neg(beta))
    for i,a in enumerate(coords[c]):
        for j in range(h):
            if a>>j&1:B[i][f+j]=1
    if terminal:
        B[0][0]=0; B[n-1][0]=1
    return B


def coefficient_gadget(F,tree,j,a):
    p=F.p; base=shared_network(F,tree,a,False); r=len(base); m=r+j
    R=F.one(); blocks=0
    for s in range(j):
        for mark in range(2):
            B=[row+[0]*j for row in base]+[[int(i==k) for k in range(m)] for i in range(r,m)]
            B[r][0]=mark
            for i in range(s):B[r][r+1+i]=1
            T=rook(F,B); assert T[0]==1
            e=((-1)**(j-s-mark)*comb(j-1,s))%p
            blocks+=e; R=F.pmul(R,F.ppow(T,e))
    assert blocks==p*j
    L=F.plog(R); assert L[:j]==(0,)*j
    c=((-1)**(j+1)*factorial(j-1))%p
    assert L[j]==F.mul(c,a)
    return R,blocks*m


def run(p,mod,S=None):
    F=Field(p,mod); f=F.f; h=(p-1).bit_length(); D=f+h+1
    if S is None:S=[0,1]+([p] if f>1 else [])
    tree=basis_tree(F,S)
    G={(j,a):coefficient_gadget(F,tree,j,a) for j in range(1,p) for a in range(F.q)}
    constants=[rook(F,shared_network(F,tree,c,True)) for c in range(F.q)]
    assert all(R[0]==c for c,R in enumerate(constants))
    N=D+2*(p-1)+p*sum(j*(f+h+j) for j in range(1,p))
    rng=Random(8302+p+f)
    targets=list(product(range(F.q),repeat=p)) if F.q**p<=1000 else [tuple(rng.randrange(F.q) for _ in range(p)) for _ in range(250)]
    z=(0,1)+(0,)*(p-2); onez=(1,1)+(0,)*(p-2)
    count=0; max_size=0
    for P in targets:
        if not any(P):continue
        v=next(i for i,a in enumerate(P) if a); c=P[v]; cinv=F.inv(c)
        U=tuple(F.mul(cinv,a) for a in P[v:])+(0,)*v
        C=constants[c]; C1=tuple(F.mul(cinv,a) for a in C)
        for residue in range(p):
            r=(residue-D-v)%p
            cur=F.pmul(C1,F.ppow(onez,r)); n=D+v+r; logU=F.plog(U)
            for j in range(1,p):
                delta=F.add(logU[j],F.neg(F.plog(cur)[j]))
                coeff=((-1)**(j+1)*factorial(j-1))%p
                a=F.mul(F.inv(coeff),delta)
                if a:
                    T,m=G[j,a]; cur=F.pmul(cur,T); n+=m
                assert F.plog(cur)[:j+1]==logU[:j+1]
            assert cur==U
            actual=F.pmul(tuple(F.mul(c,a) for a in cur),F.ppow(z,v))
            assert actual==P and n%p==residue and n<=N
            count+=1; max_size=max(max_size,n)
    print(f'p={p}, f={f}, |S|={len(S)}, coefficient_gadgets={len(G)}, constant_checks={F.q}, target_residues={count}, max_size={max_size}, bound={N} PASS',flush=True)


if __name__=='__main__':
    for p,mod in [(2,[0]),(2,[1,1]),(2,[1,1,0]),(3,[0]),(3,[1,0]),(3,[1,2,0]),(5,[0]),(5,[2,0]),(7,[0]),(7,[1,0])]:run(p,mod)
    # Genuine multiple-generator alphabet: neither nontrivial generator alone generates F_64.
    F=Field(2,[1,1,0,0,0,0]); a=next(x for x in range(2,64) if F.mul(x,F.mul(x,x))==1)
    def powf(x,n):
        z=1
        for _ in range(n):z=F.mul(z,x)
        return z
    b=next(x for x in range(2,64) if powf(x,7)==1)
    run(2,[1,1,0,0,0,0],[0,1,a,b])
