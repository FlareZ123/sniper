#!/usr/bin/env python3
"""Exact small-group diagnostics and coarse BGGH type sieve. No dependencies."""
from collections import defaultdict, Counter
from itertools import product
from math import gcd, lcm, isqrt
from random import Random


def elems(M):
    return list(product(*(range(n) for n in M)))


def add(x,y,M):
    return tuple((a+b)%n for a,b,n in zip(x,y,M))


def neg(x,M):
    return tuple(-a%n for a,n in zip(x,M))


def mult(x,c,M):
    return tuple(a*c%n for a,n in zip(x,M))


def order(x,M):
    return lcm(*(n//gcd(a,n) for a,n in zip(x,M)))


def ss(seq,M,p=None):
    z=(0,)*len(M)
    if p is None:
        A={z}
        for x in seq:A |= {add(y,x,M) for y in A}
        return A
    A={z:1}
    for x in seq:
        B=A.copy()
        for y,c in A.items():
            v=add(y,x,M);B[v]=(B.get(v,0)+c)%p
        A={y:c for y,c in B.items() if c}
    return A


def chi0(x,y,M):
    L=lcm(*M)
    return sum(a*b*(L//n) for a,b,n in zip(x,y,M))%L==0


def weight(x,H,p,D):
    if not any(x):return D+1
    # Height in H: zero coordinates impose no limit.
    v=1
    while all(a%(v*p)==0 for a in x):v*=p
    return v


def ann(chars,P):
    return [t for t in elems(P) if all(chi0(c,t,P) for c in chars)]


def period(A,t,M):
    return all(add(x,t,M) in A for x in A)


def count_period(A,t,M):
    return all(A.get(add(x,t,M),0)==v for x,v in A.items())


def inject(A,P,H):
    Q=tuple(n//2 for n in P)+H
    return len(A)==len({tuple(a%n for a,n in zip(x,Q)) for x in A})


def test_blocks(rng):
    counts=Counter()
    for P,H,p in [((2,2),(3,),3),((2,2),(9,),3),((2,2,2),(3,3),3),
                  ((2,),(5,),5),((4,),(3,),3),((4,2),(3,),3),
                  ((3,),(4,),2),((3,3),(2,2),2),((5,),(2,),2)]:
        M=P+H;G=elems(M);r=len(P);D=sum(n-1 for n in H)
        X=elems(P)
        for _ in range(120):
            n=rng.randrange(1,26);seq=rng.choices(G,k=n)
            A=ss(seq,M)
            ws=[weight(x[r:],H,p,D) for x in seq]
            # The full set of single-site periods or random consecutive blocks.
            blocks=[];i=0
            while i<n:
                k=1 if all(q==2 for q in P) else rng.randrange(1,6)
                J=list(range(i,min(n,i+k)));i+=k
                B=ss([seq[j][:r] for j in J],P)
                K=[t for t in X if period(B,t,P)]
                blocks.append((min(ws[j] for j in J),K))
            costs={c:sum(w for w,K in blocks if any(not chi0(c,t,P) for t in K)) for c in X}
            low=[c for c in X if costs[c]<=2*D]
            K=ann(low,P)
            for t in K:assert period(A,t+(0,)*len(H),M)
            counts['block-tests']+=1
            counts['nontrivial-period']+=len(K)>1
            if p==3 or p==5:
                # Modular count array: -1-character factors are nilpotent.
                L=lcm(*P)
                minus=lambda c,x: (sum(a*b*(L//q) for a,b,q in zip(c,x,P))%L)*2==L
                low2=[c for c in X if sum(w for w,x in zip(ws,seq) if minus(c,x[:r]))<=D]
                K2=ann(low2,P);mu=ss(seq,M,p);assert mu
                for t in K2:assert count_period(mu,t+(0,)*len(H),M)
                counts['modular-tests']+=1
                counts['nontrivial-count-period']+=len(K2)>1
                if all(q==2 for q in P) and inject(A,P,H):
                    for c in X:assert sum(w for w,x in zip(ws,seq) if minus(c,x[:r]))<=D
                    counts['injective-binary-tests']+=1
    return counts


def carry(seq,P,j):
    """All nonzero projected labels have distinguished coordinate of maximal order."""
    M=max(P);A=M//2;levels=defaultdict(list);original=0
    for i,x in enumerate(seq):
        k=order(x,P);assert k>1 and P[j]//gcd(x[j],P[j])==k
        levels[k].append((x,{i:1}));original+=M//k
    rem=[]
    for k in (2**a for a in range(M.bit_length()-1,1,-1)):
        buckets=defaultdict(list)
        for x,I in levels[k]:buckets[mult(x,k//2,P)].append((x,I))
        for L in buckets.values():
            if len(L)%2:rem.append(L.pop())
            while L:
                x,I=L.pop();y,J=L.pop();assert not set(I)&set(J)
                for e in (1,-1):
                    z=add(x,mult(y,e,P),P)
                    if P[j]//gcd(z[j],P[j])==k//2:break
                assert order(z,P)==k//2 and P[j]//gcd(z[j],P[j])==k//2
                levels[k//2].append((z,I|{i:e*v for i,v in J.items()}))
    done=levels[2];allblocks=done+rem;seen=[]
    for z,I in allblocks:
        seen.extend(I);s=(0,)*len(P)
        for i,e in I.items():s=add(s,mult(seq[i],e,P),P)
        assert s==z
    assert sorted(seen)==list(range(len(seq)))
    R=sum(M//order(x,P) for x,_ in rem)
    Lambda=sum(2**(sum(q>=k for q in P)-1)*(M//k)
               for k in (2**a for a in range(2,M.bit_length())))
    assert R<=Lambda and original==A*len(done)+R
    return len(done),R,Lambda


def test_carry(rng):
    count=0
    for P in [(2,),(4,),(8,),(16,),(4,2),(8,2),(8,4),(8,8),(8,4,2)]:
        j=P.index(max(P));X=[x for x in elems(P) if order(x,P)>1 and order(x,P)==P[j]//gcd(x[j],P[j])]
        for _ in range(250):
            S=rng.choices(X,k=rng.randrange(1,80));carry(S,P,j);count+=1
    for a in range(1,5):
        for h in (3,5,9,25):
            P=(2**a,);H=(h,);M=P+H;N=(P[0]//2)*h-1
            S=[(1,1)]*N;assert inject(ss(S,M),P,H)
            assert not inject(ss(S+[(1,1)],M),P,H)
            n,R,L=carry([x[:1] for x in S],P,0);assert n==h-1 and R==L
            count+=1
    return count


def test_two(rng):
    count=good=0
    for P,H in [((8,),()),((4,4),()),((8,2),()),((8,4),()),((4,),(3,)),((8,),(3,3)),((4,2),(5,))]:
        M=P+H;r=len(P);Q=tuple(n//2 for n in P);D=sum(n-1 for n in Q)
        X=[x for x in elems(M) if any(x[:r])]
        for _ in range(250):
            S=rng.choices(X,k=rng.randrange(1,10));A=ss(S,M);count+=1
            if not inject(A,P,H):continue
            good+=1;assert ss(S,M,2)
            SQ=[tuple(a%n for a,n in zip(x[:r],Q))+x[r:] for x in S]
            assert ss(SQ,Q+H,2)
            assert any(all(any(x[:r]) for x in SQ if chi0(c,x[r:],H)) and
                       sum(weight(x[:r],Q,2,D) for x in SQ if chi0(c,x[r:],H))<=D
                       for c in elems(H))
    return count,good


def parts(n,k=1):
    if n==0:yield ()
    for j in range(k,n+1):
        for t in parts(n-j,j):yield (j,)+t


def F(m):return 1+(m+1)**2//4

def ceilroot(n):return isqrt(n-1)+1

def odd_type(n):
    if n==1:return [(3,())]
    p=next((d for d in range(3,isqrt(n)+1,2) if n%d==0),n)
    d=0
    while n%p==0:d+=1;n//=p
    return [(p,t) for t in parts(d)] if n==1 else []


def sieve():
    out=Counter();hits=[]
    for r,lim,orderlim in [(1,63,2048),(2,48,616)]:
        R=2**r
        for m in range(27,lim+1):
            b=m-ceilroot(2*F(m));assert b>=2*m//7-1
            # Index-two origin cap ensures b primitive terms on a highest coordinate.
            a2=max(a for a in range(m+1) if 2*F(a)<F(m));assert m-a2>=b
            for M in range(R*((F(m-1)+R)//R),min(orderlim,(R*(F(m)-1))//(R-1))+1,R):
                if m>=M//R:continue
                V=M&-M;v=V.bit_length()-1
                for ex in parts(v):
                    if len(ex)!=r:continue
                    A=2**(max(ex)-1)
                    L=sum(2**(sum(a>=k for a in ex)-1)*2**(max(ex)-k) for k in range(2,max(ex)+1))
                    for p,oe in odd_type(M//V):
                        D=sum(p**e-1 for e in oe);out[r,'types']+=1
                        if b>A*D+L:
                            out[r,'excluded']+=1;hits.append((r,m,M,ex,p,oe,b,A*D+L))
    return out,hits


if __name__=='__main__':
    rng=Random(112);print('BLOCK',dict(test_blocks(rng)))
    print('CARRY',test_carry(rng));print('TWO',test_two(rng))
    stats,hits=sieve();print('SIEVE',dict(stats));print('EXCLUDED',hits)
