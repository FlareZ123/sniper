"""Literal retained pairing laws and finite symplectic graph counts."""
from collections import Counter
from itertools import product
from random import Random
from spectral_pair33 import pairing_law,correction,restrict,G
from spectral_rankone33 import correction as previous
from test_joint_rho33 import subspaces,basis,dot,image,transpose,kernel
from test_signed_binary_smith33 import rank

def check_law():
    cells=0
    for a in range(5):
        S=subspaces(a);bydim={i:[s for s in S if len(s)==1<<i] for i in range(a+1)}
        for u,v in product(range(a+1),repeat=2):
            prev=None
            for rho in range(a+1):
                mask=(1<<rho)-1;C=Counter()
                for E in bydim[a-u]:
                    for F in bydim[a-v]:
                        eb=basis(E);fb=basis(F)
                        r=rank([sum(dot(x&mask,y)<<i for i,x in enumerate(eb)) for y in fb]);C[r]+=1
                law=dict(pairing_law(a,a-rho,u,v));assert C==law
                tails=tuple(sum(c for r,c in law.items() if r>=t) for t in range(a+1))
                if prev is not None:assert all(x>=y for x,y in zip(tails,prev))
                prev=tails;cells+=1
    print('literal cross-rank distributions:',cells,flush=True)

def lagrangians(n):
    N=2*n;J=[1<<((i+n)%N) for i in range(N)]
    S={frozenset((0,))}
    for _ in range(n):
        T=set()
        for X in S:
            for v in range(1,1<<N):
                if v not in X and all(dot(x,image(J,v))==0 for x in X):T.add(X|frozenset(x^v for x in X))
        S=T
    return tuple(basis(X) for X in S)

def forms_check():
    rng=Random(331421);forms=checks=0
    for n in range(1,4):
        d=2*n;J=[1<<((i+n)%d) for i in range(d)];L=lagrangians(n);m=d*(d+1)//2
        for bits in (range(1<<m) if n<=2 else (rng.getrandbits(m) for _ in range(300))):
            h=[0]*d
            for i in range(d):
                for j in range(i,d):
                    b=bits&1;bits>>=1;h[i]|=b<<j
                    if i!=j:h[j]|=(b^((J[i]>>j)&1))<<i
            E=kernel(h,d);F=kernel(transpose(h,d),d);a=len(E)
            rho=rank([sum(dot(f,image(J,e))<<i for i,e in enumerate(E)) for f in F]);x=a-rho
            H=h[n:]+h[:n]
            k=(sum(image(H,image(H,v))^image(H,v)^v==0 for v in range(1<<d)).bit_length()-1)//2
            C=Counter(rank([sum(dot(u,image(h,v))<<i for i,u in enumerate(K)) for v in K]) for K in L)
            for j in range(n+1):
                b=correction(n,a,k,j,2,x);assert C[j]<=b,(n,a,k,x,j,C[j],b)
                checks+=1
            forms+=1
    print('literal correction rank strata:',checks,'forms:',forms,flush=True)

def compare():
    cells=improved=0
    for n in range(2,13):
        for a in range(n+1):
            for k in range(min(2,n-a)+1):
                for j in range(1,min(4,n)):
                    for p in (1,2):
                        b=correction(n,a,k,j,p);o=previous(n,a,k,j,p)
                        assert 0<=b<=o
                        cells+=1;improved+=b<o
    print('correction comparisons:',cells,'strict improvements:',improved,flush=True)

if __name__=='__main__':check_law();forms_check();compare()
