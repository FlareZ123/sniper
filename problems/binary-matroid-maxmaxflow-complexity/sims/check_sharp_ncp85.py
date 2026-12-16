#!/usr/bin/env python3
"""Literal NCP-to-cubic-row, ternary-column lift; finite diagnostics only."""
from itertools import combinations, product
from random import Random

def bits(x):
    while x:
        a=x&-x; yield a.bit_length()-1; x^=a

def rows(cols):
    r=max(cols,default=0).bit_length()
    return [sum(((c>>j)&1)<<i for i,c in enumerate(cols)) for j in range(r)]

def cols(R):
    n=max(R,default=0).bit_length()
    return [sum(((r>>i)&1)<<j for j,r in enumerate(R)) for i in range(n)]

def rank(vs):
    P={}
    for v in vs:
        while v:
            j=v.bit_length()-1
            if j in P: v^=P[j]
            else: P[j]=v; break
    return len(P)

def independent(vs):
    P={}; ans=[]; indices=[]
    for i,w in enumerate(vs):
        v=w
        while v:
            j=v.bit_length()-1
            if j in P: v^=P[j]
            else: P[j]=v; ans.append(w); indices.append(i); break
    return ans,indices

def encode(C,a): return sum(((c&a).bit_count()%2)<<j for j,c in enumerate(C))

def coeff(R,w):
    P={}
    for i,r in enumerate(R):
        a=1<<i
        while r:
            j=r.bit_length()-1
            if j in P: p,b=P[j]; r^=p; a^=b
            else: P[j]=r,a; break
    a=0
    while w:
        p,b=P[w.bit_length()-1]; w^=p; a^=b
    return a

def restricted(R,S):
    P={}
    for w in R:
        v=w&~S
        while v:
            j=v.bit_length()-1
            if j in P: p,q=P[j]; v^=p; w^=q
            else: P[j]=v,w; break
        if not v and w: return w
    return 0

def cocircuit_basis(C):
    R=rows(C); parts=[]
    for w in R[1:]:
        while w:
            t=w
            for i in list(bits(w)):
                if t>>i&1:
                    u=restricted(R,t^(1<<i))
                    if u: t=u
            assert t and t&~w==0 and t.bit_count()>=3
            # Independent check of minimality on the final support.
            assert all(not restricted(R,t^(1<<i)) for i in bits(t))
            parts.append(t); w^=t
    R1,_=independent([R[0]]+parts)
    assert len(R1)==len(R)
    C1=cols(R1)
    assert len(C1)==len(C) and C1[0]==1 and all(c.bit_count()<=d.bit_count() for c,d in zip(C1,C))
    return C1

def ncp_matrix(n,E):
    # Coordinate zero is the independent marker; the others start with input variables.
    C=[1]; q=n+1; chains=[]
    for U,b in E:
        if not U:
            if b:
                C += [1<<q,(1<<q)|1]; q+=1
            chains.append([]); continue
        Z=[]
        for j,u in enumerate(U):
            z=q; q+=1; Z.append(z)
            C.append((1<<z)^(1<<(u+1))^((1<<Z[j-1]) if j else 0))
        C.append((1<<Z[-1])|b); chains.append(Z)
    assert len(set(C))==len(C) and all(0<c.bit_count()<=3 for c in C)
    R,keep=independent(rows(C)); D=cols(R)
    assert D[0]==1 and len(D)==len(C) and len(set(D))==len(C)
    return C,D,keep,chains

def shifted_wheel(C):
    r=max(C).bit_length(); N=len(C); D=list(C)
    A=[]; U=[]
    for i,c in enumerate(C):
        p=c&-c; u,v,w=[1<<(r+3*i+j) for j in range(3)]
        A.append(p); U.append((u,v,w))
    for i,c in enumerate(C):
        p=A[i]; u,v,w=U[i]; un=U[(i+1)%N][0]; pn=A[(i+1)%N]
        D += [u^p,v^p,w,u^v,v^w^p,w^un^pn,c^u^p,c^v^p]
    assert len(D)==9*N and len(set(D))==len(D) and D[0]==1
    assert all(0<c.bit_count()<=3 for c in D) and rank(D)==r+3*N
    return D,A,U

def wheel_extension(a,A,U):
    for p,(u,v,w) in zip(A,U):
        if (a&p).bit_count()%2: a|=u|v
    return a

def gadget(d):
    assert d>=3; L=2*d-1
    E=[(i*L+j,i*L+(j+1)%L) for i in range(d) for j in range(L)]
    p=[1]*d
    for i,j in combinations(range(d),2):
        for _ in range(2):
            E.append((i*L+p[i],j*L+p[j])); p[i]+=1; p[j]+=1
    assert p==[L]*d
    return d*L,E,[i*L for i in range(d)]

def expand(C):
    R=rows(C); D=[c&1 for c in C]; off=1; blocks=[]
    for r in R[1:]:
        S=list(bits(r)); d=len(S); N,E,T=gadget(d)
        tt=[off+t for t in T]; eq=[]
        for i,t in zip(S,tt): D[i]|=1<<t
        for u,v in E:
            eq.append(len(D)); D.append((1<<(off+u))|(1<<(off+v)))
        blocks.append((off,N,tt,eq)); off+=N
    assert D[0]==1 and len(set(D))==len(D) and rank(D)==off
    assert all(r.bit_count()==3 for r in rows(D)[1:])
    assert all(0<c.bit_count()<=3 for c in D)
    return D,blocks

def extend(a,blocks):
    b=a&1
    for j,(off,N,T,E) in enumerate(blocks,1):
        if a>>j&1: b|=((1<<N)-1)<<off
    return b

def round_to(a,blocks):
    b=a&1
    for j,(off,N,T,E) in enumerate(blocks,1):
        if sum(a>>t&1 for t in T)*2>=len(T): b|=1<<j
    return b

def lambda_at(C,X,r=None):
    S=set(X); r=rank(C) if r is None else r
    return rank(C[i] for i in S)+rank(c for i,c in enumerate(C) if i not in S)-r

def connected(N,E,deleted):
    A=[[] for _ in range(N)]
    for u,v in E: A[u].append(v); A[v].append(u)
    seen=set(deleted); s=next(i for i in range(N) if i not in seen); seen.add(s); q=[s]
    while q:
        for v in A[q.pop()]:
            if v not in seen: seen.add(v); q.append(v)
    return len(seen)==N

def violation(x,E):
    return sum((sum(x>>u&1 for u in U)%2)!=b for U,b in E)

def test_system(n,E,rng):
    C0,C,keep,chains=ncp_matrix(n,E)
    W,A,U=shifted_wheel(C); B=cocircuit_basis(W); D,blocks=expand(B)
    RR=rows(B); nold=len(B); r=rank(D); checks=0
    for x in range(1<<n):
        a=1|(x<<1)
        for (V,b),Z in zip(E,chains):
            p=0
            for v,z in zip(V,Z):
                p^=x>>v&1; a|=p<<z
        s=encode(C0,a); assert s.bit_count()==1+violation(x,E)
        a0=coeff(rows(C),s)
        assert encode(C,a0)==s
        w=encode(W,wheel_extension(a0,A,U)); assert w.bit_count()==3*s.bit_count()
        a1=coeff(RR,w); t=encode(D,extend(a1,blocks)); assert t.bit_count()==w.bit_count()
    opt=min(violation(x,E) for x in range(1<<n))
    for _ in range(100):
        a=rng.getrandbits(r)|1; b=round_to(a,blocks)
        w=encode(B,b); t=encode(D,a)
        assert w.bit_count()<=t.bit_count()
        y=coeff(rows(W),w); s=encode(C,y&((1<<len(keep))-1))
        assert 3*s.bit_count()<=w.bit_count()
        assert s.bit_count()>=1+opt
    # Target the branches of the analytic separation proof, rather than only
    # balanced random partitions (which are rarely close to separators).
    for off,N,T,J in blocks:
        for X in (J,J+[0],J[:2],J[-2:],J[:-1],J[1:]):
            assert lambda_at(D,X,r)>=2; checks+=1
        for _ in range(3):
            X=rng.sample(J,rng.randrange(2,len(J)))
            assert lambda_at(D,X,r)>=2; checks+=1
    for _ in range(30):
        X=rng.sample(range(len(D)),rng.randrange(2,len(D)-1))
        assert lambda_at(D,X,r)>=2; checks+=1
    return checks,len(D),r,1<<n

if __name__=='__main__':
    rng=Random(851220); graphchecks=0
    for d in range(3,10):
        N,E,T=gadget(d); F=E+[(N,t) for t in T]
        for k in range(3):
            for S in combinations(range(N+1),k):
                assert connected(N+1,F,S); graphchecks+=1
    cases=[(1,[]),(1,[([],1)]),(1,[([0],0),([0],1)]),(2,[([0,1],1),([0],0),([1],0)])]
    for _ in range(12):
        n=rng.randrange(1,5); E=[(sorted(rng.sample(range(n),rng.randrange(n+1))),rng.randrange(2)) for _ in range(rng.randrange(1,7))]
        cases.append((n,E))
    seps=colsN=maxrank=extensions=0
    for n,E in cases:
        s,c,r,t=test_system(n,E,rng); seps+=s; colsN+=c; maxrank=max(maxrank,r); extensions+=t
    print(f'{len(cases)} affine systems; {graphchecks} augmented-gadget deletion tests; {seps} literal rank-separation tests; {extensions} exact uniform extensions; {100*len(cases)} arbitrary assignments; total {colsN} columns, max rank {maxrank}: PASS')
