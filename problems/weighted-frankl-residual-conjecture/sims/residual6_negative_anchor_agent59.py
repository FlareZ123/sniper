# Standalone exact certificate for the negative-anchor half of residual d=6 singleton cores.
from itertools import combinations
from functools import lru_cache
from math import comb
FULL=63
BASE=frozenset({0}|{1<<i for i in range(6)})
def star(p):return frozenset(a for a in range(64) if a&p)|BASE
NEG=[]
for i in range(6):
    p=1<<i; H=star(p)
    pairs=[a for a in range(64) if a.bit_count()==2 and not a&p]
    for j in range(3):
        for P in combinations(pairs,j):NEG.append((H|frozenset(P),p))
    for j in range(6):
        if j!=i:NEG.append((H-{FULL^(1<<j)},p))
for i,j in combinations(range(6),2):
    c=(1<<i)|(1<<j);NEG.append((frozenset(a for a in range(64) if a&c==c)|BASE,c))
assert len(NEG)==381 and len(set(NEG))==381
assert all(63 in H and all(a&b in H for a in H for b in H) for H,c in NEG)
@lru_cache(None)
def phi(H,E):return sum(6-E.bit_count()-2*(a&~E).bit_count() for a in H)
assert all(phi(H,0)<0 for H,c in NEG)

def compress(a,K):return sum(1<<j for j,i in enumerate(i for i in range(6) if K>>i&1) if a>>i&1)
def expand(a,K):return sum(1<<i for j,i in enumerate(i for i in range(6) if K>>i&1) if a>>j&1)
@lru_cache(None)
def pattern(H,K):return frozenset(compress(a,K) for a in H if a&~K==0),K.bit_count()
@lru_cache(None)
def options(R,r,i):
    mask=(1<<r)-1; out={}
    for H,c in NEG:
        if R<=H and all(a&mask in R for a in H):out.setdefault(c&i,[]).append(H)
    return out

def bits(n):
    while n:
        b=n&-n;yield b.bit_length()-1;n^=b
@lru_cache(None)
def closures(q):
    # Generate closures of all subfamilies of strictly negative-score subsets.
    neg=[a for a in range(1<<q) if q-2*a.bit_count()<0]
    cl=[0]*(1<<len(neg))
    for i in range(1,len(cl)):
        b=i&-i;a=neg[b.bit_length()-1];old=cl[i^b]
        v=old|1<<a
        for x in bits(old):v|=1<<(a&x)
        cl[i]=v
    return tuple(set(cl))
@lru_cache(None)
def fscore(q,H):return sum(q-2*a.bit_count() for a in bits(H))
@lru_cache(None)
def fibermin(q,A,M):
    assert M&~A==0 and all(M>>(a&b)&1 for a in bits(M) for b in bits(M))
    best=fscore(q,M)
    for C in closures(q):
        if C&~A:continue
        D=C|M
        for a in bits(M):
            for b in bits(C):D|=1<<(a&b)
        assert D&~A==0
        best=min(best,fscore(q,D))
    return best
@lru_cache(None)
def poslower(R,r,E):
    K=(1<<r)-1;M=R|BASE;q=6-E.bit_count()
    coeff=lambda a:q-2*(a&~E).bit_count()
    relaxed=sum(coeff(a) for a in M)+sum(min(0,coeff(a)) for a in range(64) if a&K in R and a not in M)
    if E==0:return max(0,relaxed)
    W=FULL^E;total=0
    for a in range(64):
        if a&~E:continue
        A=sum(1<<compress(b,W) for b in range(64) if b&E==a and b&K in R)
        P=sum(1<<compress(b,W) for b in M if b&E==a)
        total+=fibermin(q,A,P)
    return max(relaxed,total)
@lru_cache(None)
def pairbound(H0,C0,I,K):
    L=(FULL^K)|I
    R,r=pattern(H0,K);Q,s=pattern(H0,L)
    i=compress(I,K);j=compress(I,L)
    ot=options(R,r,i);ou=options(Q,s,j)
    if K==FULL:ot={C0&I:[H0]}
    if L==FULL:ou={C0&I:[H0]}
    def move(z,A,B):return compress(expand(z,A),B)
    # Nonnegative opposite: score phi_0 + phi_I. Negative opposite: 2 phi_core.
    best=10**9
    if K!=FULL and L!=FULL:
        best=poslower(R,r,0)+poslower(R,r,i)+poslower(Q,s,0)+poslower(Q,s,j)
    if L!=FULL:
        for z,hs in ot.items():
            best=min(best,min(phi(H,0)+phi(H,i) for H in hs)+2*poslower(Q,s,move(z,K,L)))
    if K!=FULL:
        for z,hs in ou.items():
            best=min(best,min(phi(H,0)+phi(H,j) for H in hs)+2*poslower(R,r,move(z,L,K)))
    for z,hs in ot.items():
        for zz,gs in ou.items():
            v=2*(min(phi(H,move(zz,L,K)) for H in hs)+min(phi(G,move(z,K,L)) for G in gs))
            best=min(best,v)
    assert best<10**9
    return best

H=star(1)
TYPES=[(H,1),(H|{6},1),(H|{6,10},1),(H|{6,24},1),(H-{FULL^2},1),(frozenset(a for a in range(64) if a&3==3)|BASE,3)]
if __name__=='__main__':
    overall=[10**9]*7
    for k,(H,C) in enumerate(TYPES):
        vals=[]
        for t in range(7):
            r=6-t
            # sum of symmetric pair lower bounds (twice the group score)
            v=min(sum(comb(r,6-K.bit_count())*pairbound(H,C,I,K) for K in range(64) if K&I==I) for I in range(64) if I.bit_count()==t)
            vals.append(v);overall[t]=min(overall[t],v)
        print(k,vals)
    print('overall',overall)
    assert min(overall)>0
    print('PASS negative-anchor groups')
