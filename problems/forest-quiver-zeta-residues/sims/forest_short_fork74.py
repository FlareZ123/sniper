#!/usr/bin/env python3
"""Independent exact diagnostics for A74's weighted short-fork path theorem.
No test is a proof premise.  Python 3 standard library only.
"""
from fractions import Fraction as Q
from itertools import combinations
from random import Random


def profile(A, P, c, r, b):
    assert A and P and 0 < A[0] and list(A)==sorted(set(A))
    assert A[-1] < P[0] and list(P)==sorted(set(P)) and P[-1] < c
    assert r>0 and b>0
    M=c+r+b
    cuts=[0,*A,*P,c,c+r,M]
    return [v-u for u,v in zip(cuts,cuts[1:])],'-'*len(A)+'+'*len(P)+'-+'


def params(w, signs):
    M=sum(w); pos=0; A=[]; P=[]
    L=signs.index('+'); k=signs.index('-',L)
    assert signs=='-'*L+'+'*(k-L)+'-+'
    for i,wi in enumerate(w[:-1]):
        pos+=wi
        if i<L:A.append(pos)
        elif i<k:P.append(pos)
        elif i==k:c=pos
    return M,A,P,c,w[-2],w[-1]


def literal(w,signs,x):
    """Ordinary-chain expansion over all ideals, without prefix transfer."""
    M=sum(w); K=len(w); out=[0]*K; edges=[]
    for i,s in enumerate(signs):
        u,v=(i,i+1) if s=='+' else (i+1,i)
        out[u]+=1;edges.append((u,v))
    E=[wi+M*(1-o) for wi,o in zip(w,out)]
    ideals=[]; Z={}
    for I in range(1,1<<K):
        if any(I>>v&1 and not I>>u&1 for u,v in edges):continue
        ideals.append(I);Z[I]=x**(-sum(E[i] for i in range(K) if I>>i&1))
    F={}
    for I in ideals: # numeric order places all strict subsets earlier
        F[I]=1+sum(Z[J]*F[J]/(1-Z[J]) for J in F if J&I==J)
    return F[(1<<K)-1]


def closed(w,signs,x):
    """A74 closed form H0+sum Hj from partial fractions (exact rational x)."""
    M,A,P,c,r,b=params(w,signs); d=r+b; S=sum(P)
    def prod(xs):
        v=Q(1)
        for z in xs:v*=z
        return v
    def B(k):return 1-x**k
    common=B(d)*B(M-r)
    H0=(-1)**(len(P)+1)*x**S*B(M+r)/(common*B(M-b)*prod(B(M+u) for u in A)*prod(B(v) for v in P))
    total=H0
    for j,u in enumerate(A):
        v=sum(u-h for h in A[:j])
        D=common*B(M-u)*B(u+b)*B(M+u)*prod(B(abs(u-h)) for h in A if h!=u)*prod(B(M+u-h) for h in P)
        total+=(-1)**j*x**(d+v)*B(2*M)*B(u-r)/D
    return total


def base_degree(w,signs):
    M,A,P,c,r,b=params(w,signs); a=A[0]; S=sum(P)
    if r<a:return min(S,r+b)
    if r>a:return min(S,a+b)
    if len(A)==1:return S
    return min(S,A[1]+b)


def mod2(w,signs,N):
    """Independent normalized prefix transfer in F2[[x]]/(x^N)."""
    M=sum(w); mask=(1<<N)-1; B=[0]; D=[1]; P=0
    def invmul(v,k):
        assert k>0
        while k<N:
            v^=(v<<k)&mask;k*=2
        return v
    for a,s in zip(w,signs):
        P+=a
        if s=='+':
            D=[invmul((D[0]<<P)&mask,P)]+[invmul(d,b-P) for b,d in zip(B[1:],D[1:])]
        else:
            b=M+P;D=[invmul(d,b-c) for c,d in zip(B,D)];v=0
            for d in D:v^=d
            D.append(v);B.append(b)
    h=D[0]
    for b,d in zip(B[1:],D[1:]):
        term=invmul(d,2*M-b);h^=term^((term<<(2*M))&mask)
    return h


def modp(w,signs,N,p):
    M=sum(w); B=[0]; D=[[1]+[0]*(N-1)]; P=0
    def invmul(v,k):
        assert k>0
        a=v.copy()
        for i in range(k,N):a[i]=(a[i]+a[i-k])%p
        return a
    def shift(v,k):return [0]*min(k,N)+v[:max(0,N-k)]
    for a,s in zip(w,signs):
        P+=a
        if s=='+':
            D=[invmul([(-v)%p for v in shift(D[0],P)],P)]+[invmul(d,b-P) for b,d in zip(B[1:],D[1:])]
        else:
            b=M+P;D=[invmul(d,b-c) for c,d in zip(B,D)]
            D.append([(-sum(t[i] for t in D))%p for i in range(N)]);B.append(b)
    h=D[0].copy()
    for b,d in zip(B[1:],D[1:]):
        term=invmul(d,2*M-b);other=shift(term,2*M)
        h=[(a+v-u)%p for a,v,u in zip(h,term,other)]
    return h


def check(w,sg,odd=False):
    M=sum(w); base=base_degree(w,sg); N=base+M
    h=mod2(w,sg,N)
    assert h and h% (1<<base)==0,(w,sg,base,'binary')
    if odd:
        for p in (3,5,7):
            a=modp(w,sg,N,p)
            assert any(a) and not any(a[:base]),(w,sg,base,p)
    return (h&-h).bit_length()-1-base


def compositions(M,k):
    for cuts in combinations(range(1,M),k-1):
        c=(0,*cuts,M);yield [b-a for a,b in zip(c,c[1:])]


def main():
    rng=Random(74); lit=0; exhaustive=0; targeted=0; odd=0; carry=0; maxgap=0
    for M in range(5,15):
        for L in range(1,6):
            for P in range(1,6):
                k=L+P+3
                if k>M:continue
                sg='-'*L+'+'*P+'-+'
                for w in compositions(M,k):
                    maxgap=max(maxgap,check(w,sg));exhaustive+=1
                    if rng.randrange(100)==0:
                        x=Q(3,2);assert literal(w,sg,x)==closed(w,sg,x),(w,sg)
                        lit+=1
    for i in range(2500):
        L=rng.randrange(1,8); k=rng.randrange(1,9)
        A=[]; v=0
        for _ in range(L):v+=rng.randrange(1,8); A.append(v)
        P=[]
        for _ in range(k):v+=rng.randrange(1,9);P.append(v)
        a=A[0];S=sum(P); c=P[-1]+rng.randrange(1,15)
        kind=i%5
        if kind==0:
            r=a+rng.randrange(1,20); b=S-a # tie r>a
        elif kind==1:
            r=a; b=S-A[1] if L>=2 else rng.randrange(1,20) # tie r=a
        elif kind==2:
            if a==1:continue
            r=rng.randrange(1,a); b=S-r # tie r<a
        elif kind==3:
            if L<2:continue
            r=A[1];b=S-a # exact L=2 gap or L>=3 continuation
        else:
            r=rng.randrange(1,40);b=rng.randrange(1,40)
        w,sg=profile(A,P,c,r,b)
        maxgap=max(maxgap,check(w,sg,odd=i%20==0));targeted+=1
        if i%20==0:odd+=1
        if len(w)<=10 and i%20==0:
            x=Q(4,3);assert literal(w,sg,x)==closed(w,sg,x),(w,sg);lit+=1
    # Force the complete doubling chain, including the collision M-b=D.
    for a in range(1,7):
        for delta in range(a+1,a+8):
            for k in range(2,8):
                P=[delta*(2**j) for j in range(k)];S=sum(P);r=a+delta;b=S-a
                for c in [P[-1]+1,S-a-delta-1,S-a-delta,S-a-delta+1]:
                    if c<=P[-1]:continue
                    w,sg=profile([a],P,c,r,b)
                    maxgap=max(maxgap,check(w,sg));carry+=1
    print(f'PASS {lit} literal ideal-chain identities; {exhaustive} exhaustive compositions; {targeted} targeted profiles ({odd} odd-prime checks); {carry} full-doubling profiles; maximum observed binary correction gap {maxgap}.')

if __name__=='__main__':main()
