#!/usr/bin/env python3
"""Exact GF(4) row-span certificates for four- and five-step cyclic words.

Each generated row is a monomial multiple of one of the four defining
quadrics. Gaussian elimination uses only GF(4) arithmetic. The assertions
prove the indicated ideal memberships, not just tests on a finite sample.
"""
from itertools import product
from functools import lru_cache
A=2  # A^2+A+1=0; A^2=3 in bit representation.
M=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
INV=(0,1,3,2)
N=4
ZERO=(0,)*N

def mon(i,k=1):
    z=[0]*N;z[i]=k;return tuple(z)

def addmon(x,y):return tuple(a+b for a,b in zip(x,y))

def quad(i,a):
    j=(i+1)%N
    return {mon(i,2):1,addmon(mon(i),mon(j)):a,mon(j,2):M[a][a],ZERO:1}

@lru_cache(None)
def monomials(D,n=4):
    if n==0:return [()]
    return [(i,)+u for i in range(D+1) for u in monomials(D-i,n-1)]

def axpy(row,base,c):
    for i,b in base.items():
        x=row.get(i,0)^M[c][b]
        if x:row[i]=x
        elif i in row:del row[i]

def reduce(row,basis):
    while row:
        i=max(row)
        if i not in basis:break
        axpy(row,basis[i],row[i])
    return row

def basis(word,D):
    mons=sorted(monomials(D,N),key=lambda a:(sum(a),a))
    index={a:i for i,a in enumerate(mons)}
    rows={}
    for i,a in enumerate(word):
        for p in monomials(D-2,N):
            v={index[addmon(p,m)]:c for m,c in quad(i,a).items()}
            reduce(v,rows)
            if v:
                j=max(v);inv=INV[v[j]];rows[j]={k:M[c][inv] for k,c in v.items()}
    return rows,index

def cert(word,targets,D):
    B,I=basis(word,D)
    results=[not reduce({I[m]:c for m,c in p.items()},B) for p in targets]
    print('word',word,'D',D,'rank',len(B),'columns',len(I),'memberships',results,flush=True)
    return all(results)

def mul64(x,y):
    # GF(4)[W]/(W^3+A), irreducible because every nonzero GF(4) cube is 1.
    a=[(x>>(2*i))&3 for i in range(3)]
    b=[(y>>(2*i))&3 for i in range(3)]
    z=[0]*5
    for i in range(3):
        for j in range(3):z[i+j]^=M[a[i]][b[j]]
    for i in (4,3):z[i-3]^=M[2][z[i]]
    return z[0]|(z[1]<<2)|(z[2]<<4)

def pow64(x,n):
    y=1
    for _ in range(n):y=mul64(x,y)
    return y

def verify_three_cycles():
    cycles=set()
    oriented=0
    for a in (2,3):
        aa=M[a][a]
        for w in range(1,64):
            if pow64(w,3)!=a:continue
            v3=pow64(w,3);v5=pow64(w,5)
            x=mul64(a,v3)^mul64(aa,w)^v5
            y=v5
            z=mul64(a,v5)^mul64(aa,w)^v3
            xs=[x,y,z,w];word=[a,a,a,aa]
            zz=[tuple(sorted(mul64(t,u) for u in (1,2,3))) for t in xs]
            pp=[]
            for i,t in enumerate(xs):
                j=(i+1)%4;u=mul64(word[i],xs[j]);v=t^u
                assert t and u and v
                assert mul64(t,t)^mul64(t,u)^mul64(u,u)==1
                pp.append(tuple(sorted((t,u,v))))
            assert len(set(zz))==len(set(pp))==4
            edges=tuple(sorted((zz[j],pp[i]) for i in range(4) for j in (i,(i+1)%4)))
            assert len(set(edges))==8
            cycles.add(edges)
            oriented+=4 # cyclic rotations of each minority-last word
    assert oriented==24 and len(cycles)==3
    print('GF(64): oriented tuples',oriented,'simple cycles',len(cycles))

def main():
    global N,ZERO
    # Four classes up to cyclic rotation and interchange A <-> A^2.
    for word in [(2,2,2,2),(2,2,3,3),(2,3,2,3)]:
        for D in range(2,11):
            if cert(word,[{ZERO:1}],D):break
        else:raise AssertionError(word)
    # Remaining class (A,A,A,A^2). x,y,z are uniquely determined by w;
    # w^6+A+1=0 is equivalent to w^3=A in any field of characteristic two.
    x,y,z,w=(mon(i) for i in range(4))
    w3,w5,w6=(mon(3,k) for k in (3,5,6))
    targets=[{w6:1,ZERO:3},
             {x:1,w3:2,w:3,w5:1},
             {y:1,w5:1},
             {z:1,w5:2,w:3,w3:1}]
    for D in range(6,12):
        if cert((2,2,2,3),targets,D):break
    else:raise AssertionError('mixed')
    N=5
    ZERO=(0,)*N
    for word in [(2,2,2,2,2),(2,2,2,2,3),(2,2,2,3,3),(2,2,3,2,3)]:
        for D in range(4,12):
            if cert(word,[{ZERO:1}],D):break
        else:raise AssertionError(word)
    verify_three_cycles()
    print('PASS')

if __name__=='__main__':main()
