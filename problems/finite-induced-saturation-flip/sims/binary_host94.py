"""Exact F2 replay. Matrices are integer bit rows; no external dependencies."""
from itertools import combinations
from functools import reduce
from operator import xor
import random

def rank(M):
    M=list(M);k=0
    for p in range(len(M)):
        i=next((i for i in range(k,len(M)) if M[i]>>p&1),None)
        if i is None:continue
        M[k],M[i]=M[i],M[k]
        for j in range(k+1,len(M)):
            if M[j]>>p&1:M[j]^=M[k]
        k+=1
    return k

def inverse(M):
    n=len(M);R=[m|(1<<(n+i)) for i,m in enumerate(M)]
    for i in range(n):
        j=next((j for j in range(i,n) if R[j]>>i&1),None)
        if j is None:return None
        R[i],R[j]=R[j],R[i]
        for j in range(n):
            if i!=j and R[j]>>i&1:R[j]^=R[i]
    return [v>>n for v in R]

def matvec(M,x):return sum(((m&x).bit_count()%2)<<i for i,m in enumerate(M))
def bil(M,x,y):return (x&matvec(M,y)).bit_count()%2
def qval(M,x,b=0):
    return (b*x.bit_count()+sum((M[i]&x&((1<<i)-1)).bit_count() for i in range(len(M)) if x>>i&1))%2

def qdata(M,values):
    def q(x):return qval(M,x)^((x&values).bit_count()%2)
    W=[1<<i for i in range(len(M))];r=arf=0
    while True:
        pair=next(((i,j) for i in range(len(W)) for j in range(i+1,len(W)) if bil(M,W[i],W[j])),None)
        if pair is None:break
        i,j=pair;u,v=W[i],W[j];r+=2;arf^=q(u)*q(v)
        W=[x^(u if bil(M,x,v) else 0)^(v if bil(M,x,u) else 0) for z,x in enumerate(W) if z not in pair]
    return r,int(any(q(x) for x in W)),arf

def affine(M):
    n=len(M)
    return [sum((((M[i+1]>>(j+1))&1)^((M[0]>>(i+1))&1)^((M[0]>>(j+1))&1))<<j for j in range(n-1)) for i in range(n-1)]

def thresholds(M):
    n=len(M);c=max(M.count(v) for v in set(M));c0=max(c,M.count(0)+1)
    lg=lambda k:(k-1).bit_length()
    r=rank(M);P=[r+2*lg(c0)]
    for b in (0,1):
        r,e,a=qdata(M,((1<<n)-1) if b else 0)
        D=r+2*(lg(c if b else c0)+e)
        P.extend(D+2*(not e and a!=s) for s in (0,1))
    r,e,a=qdata(affine(M),M[0]>>1);D=r+2*(lg(c)+e)
    P.extend(D+2*(not e and a!=s) for s in (0,1))
    return tuple(P)

def toggle(M,i,j):
    N=list(M);N[i]^=1<<j;N[j]^=1<<i;return N

def complement(M):
    full=(1<<len(M))-1
    return [v^full^(1<<i) for i,v in enumerate(M)]

def robust(M):
    return min(v.bit_count() for v in M)>=2 and all(((M[i]^M[j])&~((1<<i)|(1<<j))).bit_count()>=2 for i,j in combinations(range(len(M)),2))

def barrier(t):
    assert t>0 and t%2
    S=[3,7,11,12,13,14];d=4*t;p=1<<d
    X=[x|p for x in range(p)]
    Y=[s<<(4*h)|(b<<d) for h in range(t) for s in S for b in (0,1)]
    M=[sum(((x&y).bit_count()%2)<<j for j,y in enumerate(Y)) for x in X]
    return [m<<p for m in M]+[sum(((m>>j)&1)<<i for i,m in enumerate(M)) for j in range(len(Y))]

def test_barrier():
    S=[3,7,11,12,13,14]
    assert reduce(xor,S)==0 and {sum((x&y).bit_count()%2 for y in S) for x in range(1,16)}=={2,4}
    C=barrier(1);A=complement(C);n=len(C);full=(1<<n)-1
    assert n==28 and robust(C) and robust(A) and rank(C)==10
    assert all(matvec(C,c)==0 for c in C) and inverse(A)==A
    assert all(a.bit_count()%2 for a in A)
    P=[qval(A,a) for a in A]
    assert all(P[i]!=P[j] for i,j in combinations(range(n),2) if C[i]>>j&1)
    expected=[(10,10,12,12,12,10,12),(28,30,28,30,28,28,26)]
    for M,target in zip((C,A),expected):
        T=thresholds(M);assert T==target
        types=[set() for _ in T];count=0
        for i,j in combinations(range(n),2):
            N=toggle(M,i,j);U=thresholds(N);count+=1
            for k,(a,b) in enumerate(zip(T,U)):
                if max(2,b)<=a-2:types[k].add(M[i]>>j&1)
            if M is C:assert rank(N)==12 and rank(affine(N))==12
            elif not (M[i]>>j&1):assert all(U[k]>=T[k] for k in range(len(T)))
        assert all(len(s)<2 for s in types)
        print('barrier','C' if M is C else 'complement',T,count,'toggles; no certificate')
    assert qval(A,full)==0

def test_inverse():
    rng=random.Random(941215);count=odd_count=0
    for n in range(4,17):
        for _ in range(250):
            M=[0]*n
            for i,j in combinations(range(n),2):
                if rng.randrange(2):M[i]|=1<<j;M[j]|=1<<i
            B=inverse(M)
            if B is not None:
                count+=1
                assert any(M[i]>>j&1 and B[i]>>j&1 for i,j in combinations(range(n),2))
                if all(not (b&~a) for a,b in zip(M,B)):
                    assert all(b.bit_count()%2 for b in B) and all(a.bit_count()%2 for a in M)
                    p=[qval(M,b) for b in B]
                    if all(p[i]!=p[j] for i,j in combinations(range(n),2) if not (M[i]>>j&1)):
                        assert all(c.bit_count()%2==0 for c in complement(M))
            if n%2==0:continue
            invE=inverse(affine(M))
            if invE is None:continue
            U=[]
            for i in range(n):
                p=(1<<(n-1))-1 if i==0 else 1<<(i-1)
                u=matvec(invE,p);U.append((u<<1)|(u.bit_count()%2))
            full=(1<<n)-1;k=0
            for i,u in enumerate(U):
                a=matvec(M,u)^(1<<i);assert a in (0,full)
                if a:k|=1<<i
            assert k.bit_count()%2 and matvec(M,k)==0
            odd_count+=1
            if k!=full:
                i=next(i for i in range(n) if not (k>>i&1))
                assert (U[i]&M[i]).bit_count()%2 and (U[i]&~M[i]).bit_count()%2
                for j in range(n):
                    if U[i]>>j&1:assert rank(affine(toggle(M,i,j)))==n-3
    print('inverse checks:',count,'nonsingular;',odd_count,'odd affine nonsingular')

if __name__=='__main__':
    test_barrier()
    test_inverse()
