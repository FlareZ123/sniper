#!/usr/bin/env python3
"""Exact diagnostics for dependent paired-coordinate residue relations."""
from itertools import combinations
from fractions import Fraction
from random import Random
rng=Random(30151702)

def parity(x): return x.bit_count()&1
def dot(x,y): return parity(x&y)
def span(B):
    out={0}
    for x in B: out|={y^x for y in out}
    return out

def rank(B):
    P={}
    for x in B:
        while x:
            j=x.bit_length()-1
            if j in P: x^=P[j]
            else: P[j]=x; break
    return len(P)

def lin(B,b):
    v=0
    for i,x in enumerate(B):
        if b>>i&1: v^=x
    return v

def pair(x,N):
    return sum((((x>>(2*j))^(x>>(2*j+1)))&1)<<j for j in range(N))

def raw(n,b,x): return n-2*(b^x).bit_count()
def cols(B,n): return [sum((x>>j&1)<<i for i,x in enumerate(B)) for j in range(n)]
def quadratic_word(C,Sij):
    return sum((sum((c>>i&1)*(c>>j&1)*v for (i,j),v in Sij.items())&1)<<a for a,c in enumerate(C))

def lift_rows(T,U,N):
    return [sum(((u>>j&1)<<2*j) | (((u^t)>>j&1)<<(2*j+1)) for j in range(N)) for t,u in zip(T,U)]

def allrel(K,r):
    out=[]
    for mask in range(1,1<<len(K)):
        if parity(mask) or lin(K,mask): continue
        J=[b for i,b in enumerate(K) if mask>>i&1]
        Si=[sum(b>>i&1 for b in J) for i in range(r)]
        Sij={(i,j):sum((b>>i&1)*(b>>j&1) for b in J) for i,j in combinations(range(r),2)}
        assert all(x%2==0 for x in Si)
        out.append((mask,J,Si,Sij))
    return out

families=fibers=relations=nontrivial=constant=compatible=0
for N in (4,6,8,10):
    n=2*N; ones=(1<<N)-1; full=(1<<n)-1
    for trial in range(48):
        r=rng.randint(2,min(N-2,4)); T=[]
        while len(T)<r:
            t=rng.randrange(1<<N)
            if not parity(t) and t not in span(T): T.append(t)
        U=[rng.randrange(1<<N) for _ in range(r)]
        B=lift_rows(T,U,N); W=span(B); C=cols(B,n)
        labels=list(range(1<<r)); rng.shuffle(labels)
        labels=labels[:min(N-1,len(labels))]
        ell=rng.randrange(1<<r); c0=rng.randrange(2)
        q=lambda b: (lin(B,b).bit_count()//2)&1
        K=[b for b in labels if q(b)!=(dot(b,ell)^c0)]
        R=allrel(K,r)
        if not R: continue
        families+=1; C0=span(T); V0=[s for s in range(1<<N) if not parity(s) and (ones^s) not in C0]
        rng.shuffle(V0)
        # Compute the intrinsic relation space and its constant values.
        const={}; fwords={}; p=[1^q(b)^dot(b,ell)^c0 for b in [0]+[1<<i for i in range(r)]]
        for mask,J,Si,Sij in R:
            f=quadratic_word(C,Sij); fwords[mask]=f
            if f not in W and (f^full) not in W: continue
            c=int(f not in W); h=next(b for b in range(1<<r) if lin(B,b)==(f^(full if c else 0)))
            A=[Si[i]-2*(h>>i&1) for i in range(r)]
            A0=len(J)+4*c-sum(A)
            H=[sum((-1)**dot(b,col) for b in J) for col in C]
            rem=[H[a]-A0-sum(A[i]*(-1)**(C[a]>>i&1) for i in range(r)) for a in range(n)]
            assert all(x%8==0 for x in rem)
            const[mask]=((A0//2)*p[0]+sum((A[i]//2)*p[i+1] for i in range(r))+sum(x//8 for x in rem))&1
        for s in V0[:8]:
            v=ones^s; Cs=span(T+[v]); V=[h for h in range(1<<N) if all(not dot(h,x) for x in T+[v])]
            X=lambda z: sum(((z>>j&1)<<2*j)|(((z^s)>>j&1)<<(2*j+1)) for j in range(N))
            F=[z for z in range(1<<N) if all((raw(n,lin(B,b),X(z))//4&1)==p[i] for i,b in enumerate([0]+[1<<j for j in range(r)]) )]
            assert len(F)==len(V)
            qvals=[[raw(n,lin(B,b),X(z))//8&1 for b in K] for z in F]
            for mask,J,Si,Sij in R:
                vals={z:sum(qvals[a][i] for i in range(len(K)) if mask>>i&1)&1 for a,z in enumerate(F)}
                f=fwords[mask]
                derivative=(v if len(J)//2&1 else 0)^lin(T,sum((Si[i]//2&1)<<i for i in range(r)))^pair(f,N)
                z0=F[0]
                assert all(vals[z0^h]^vals[z0]==dot(derivative,h) for h in V)
                if mask in const:
                    assert all(x==const[mask] for x in vals.values()); constant+=1
                if pair(f,N) not in Cs:
                    assert sum(vals.values())*2==len(F); nontrivial+=1
                relations+=1
            if const:
                allowed={sum(qv[i]<<i for i in range(len(K))) for qv in qvals}
                assert all(all(dot(mask,y)==v0 for mask,v0 in const.items()) for y in allowed)
                if any(const.values()): assert (1<<len(K))-1 not in allowed
                else: compatible+=1
            fibers+=1
# Deliberate intrinsic relations: a full three-cube with odd/even column
# multiplicity, and a four-label plane whose quadratic evaluation is zero.
for repeat in (1,2):
    n=20; N=n//2; full=(1<<n)-1
    C=list(range(8))*repeat+[0]*(n-8*repeat)
    while True:
        rng.shuffle(C)
        B=[sum((c>>i&1)<<j for j,c in enumerate(C)) for i in range(3)]
        T=[pair(x,N) for x in B]
        if rank(T)==3: break
    K=list(range(8)); J=K
    assert all(lin(B,b).bit_count()%4==0 for b in K)
    rho=C.count(0)&1
    assert rho==repeat%2
    for s in [s for s in range(1<<N) if not parity(s) and ((1<<N)-1)^s not in span(T)][:8]:
        X=lambda z: sum(((z>>j&1)<<2*j)|(((z^s)>>j&1)<<(2*j+1)) for j in range(N))
        F=[z for z in range(1<<N) if all(raw(n,lin(B,b),X(z))%8==0 for b in K)]
        assert len(F)==1<<(N-4)
        assert all(sum(raw(n,lin(B,b),X(z))//8 for b in K)%2==rho for z in F)
        if rho: assert all(not all(raw(n,lin(B,b),X(z))%16 for b in K) for z in F)
        constant+=1; compatible+=not rho; fibers+=1; relations+=1
n=16; N=n//2; C=[1,1,1,1,2,2,2,2]+[0]*8
while True:
    rng.shuffle(C); B=[sum((c>>i&1)<<j for j,c in enumerate(C)) for i in range(2)]
    T=[pair(x,N) for x in B]
    if rank(T)==2: break
K=list(range(4)); assert quadratic_word(C,{(0,1):1})==0
for s in [s for s in range(1<<N) if not parity(s) and ((1<<N)-1)^s not in span(T)][:8]:
    X=lambda z: sum(((z>>j&1)<<2*j)|(((z^s)>>j&1)<<(2*j+1)) for j in range(N))
    F=[z for z in range(1<<N) if all(raw(n,lin(B,b),X(z))%8==0 for b in K)]
    assert len(F)==1<<(N-3)
    # H_j for J={0,e1,e2,e1+e2} is four on zero columns, zero elsewhere.
    vals={sum(raw(n,lin(B,b),X(z))//8 for b in K)%2 for z in F}
    assert len(vals)==1
    constant+=1; compatible+=not next(iter(vals)); fibers+=1; relations+=1
# Quadratically independent dependent-label block: 4 points (1,1,*,*) in F2^4.
for g in range(1,5):
    K=[b<<(4*i) for i in range(g) for b in (3,7,11,15)]
    for mask,J,Si,Sij in allrel(K,4*g):
        assert any(v&1 for v in Sij.values())
# Exact conditional shortened-code expectation with all-ones vector fixed.
short=0
for N in (6,):
    E=[x for x in range(1<<N) if not parity(x)]; ones=(1<<N)-1
    for d in range(2,N//2+2):
        for a in E[1:-1]:
            spaces={frozenset(span([ones,a]))}
            for _ in range(d-2): spaces={frozenset(set(C)|{x^b for x in C}) for C in spaces for b in E if b not in C}
            mean=Fraction(sum(sum(not x&~a for x in C) for C in spaces),len(spaces))
            formula=2+Fraction((2**d-4)*(2**(a.bit_count()-1)-2),2**(N-1)-4)
            assert mean==formula; short+=1
print(f'PASS: {families} dependent-label families, {fibers} pair fibers, {relations} affine-relation derivatives ({constant} intrinsic constant, {nontrivial} balanced), {compatible} compatible relation fibers, {short} fixed-ones shortening expectations; four block products')
