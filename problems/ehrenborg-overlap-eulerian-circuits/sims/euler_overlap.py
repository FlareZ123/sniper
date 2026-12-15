"""Exact reduced and graded determinants for the full overlap digraph."""
from itertools import permutations, combinations
from functools import lru_cache
from math import factorial, comb
from collections import Counter

def std(x):
    z=[0]*len(x)
    for r,i in enumerate(sorted(range(len(x)), key=x.__getitem__)):z[i]=r
    return tuple(z)

def bareiss(A):
    A=[list(row) for row in A];n=len(A)
    if n==0:return 1
    p,sign=1,1
    for k in range(n-1):
        if A[k][k]==0:
            j=next((i for i in range(k+1,n) if A[i][k]),None)
            if j is None:return 0
            A[j],A[k]=A[k],A[j];sign=-sign
        a=A[k][k]
        for i in range(k+1,n):
            v=A[i][k]
            for j in range(k+1,n):
                x=a*A[i][j]-v*A[k][j];z,r=divmod(x,p);assert r==0
                A[i][j]=z
            A[i][k]=0
        p=a
    return sign*A[-1][-1]

def char_at(A,x):
    return bareiss([[x*(i==j)-a for j,a in enumerate(row)] for i,row in enumerate(A)])

def adjacency(n):
    P=list(permutations(range(n)));ix={p:i for i,p in enumerate(P)}
    A=[[0]*len(P) for _ in P]
    for p in permutations(range(n+1)):
        A[ix[std(p[:-1])]][ix[std(p[1:])]]+=1
    return A

def reduced(n,x):
    m=n-1;P=list(permutations(range(m)));ix={p:i for i,p in enumerate(P)}
    A=[[(x**n-1)*(i==j) for j in range(len(P))] for i in range(len(P))]
    for p in permutations(range(n)):
        i=ix[std(p[:-1])]
        for k in range(n):
            q=p[k:]+p[:k]
            A[i][ix[std(q[1:])]]-=x**(n-1-k)
    return A

def trees(n):
    M=reduced(n,n+1);t=bareiss([row[1:] for row in M[1:]])
    c=((n+1)**n-1)//(n*n)
    assert (n+1)**n-1==c*n*n
    return c*t

def blocks(w):
    cuts=[0]+[i for i in range(1,len(w)) if w[i]<min(w[:i])]+[len(w)]
    return tuple(w[a:b] for a,b in zip(cuts,cuts[1:]))

def pure(w):return all(len(b)>=2 for b in blocks(w))

@lru_cache(None)
def shuffles(B):
    if not B:return ((),)
    out=[]
    for i,b in enumerate(B):
        C=B[:i]+((b[1:],) if len(b)>1 else ())+B[i+1:]
        out.extend((b[0],)+w for w in shuffles(C))
    return tuple(out)

@lru_cache(None)
def pure_words(k):return tuple(w for w in permutations(range(k)) if pure(w))

@lru_cache(None)
def relabel(k,w,mapping):
    v=Counter(tuple(mapping[i] for i in p) for p in shuffles(blocks(w)))
    out={}
    while v:
        p=max(v);c=v[p]
        if pure(p):out[p]=c
        for q in shuffles(blocks(p)):
            v[q]-=c
            if v[q]==0:del v[q]
    return tuple(out.items())

def grade(n,k):
    S=list(combinations(range(n),k));W=pure_words(k)
    states=[(s,w) for s in S for w in W];idx={v:i for i,v in enumerate(states)}
    A=[[0]*len(states) for _ in states]
    for j,(s,w) in enumerate(states):
        shifted=tuple((i+1)%n for i in s)
        if 0 not in shifted:targets=[(shifted,n+1)]
        else:targets=[(shifted,1)]+[(tuple(h if i==0 else i for i in shifted),1) for h in range(n) if h not in shifted]
        for labels,c in targets:
            t=tuple(sorted(labels));mapping=tuple(t.index(i) for i in labels)
            for v,coef in relabel(k,w,mapping):A[idx[t,v]][j]+=c*coef
    return A

def derange(n):
    d=1
    for k in range(1,n+1):d=k*d+(-1)**k
    return d

def top_at(n,x):
    if n%2==0:return (x**n-1)**((derange(n)-1)//n)*(x+1)
    return (x**n-1)**((derange(n)+1)//n)//(x-1)

def pair_at(n):
    q=n+1
    return q**(comb(n,2)-n//2)*(q+1)**(n//2)

if __name__=='__main__':
    for n in range(1,6):
        A=adjacency(n);q=n+1;N=factorial(n)
        tau=bareiss([[q*(i==j)-A[i][j] for j in range(1,N)] for i in range(1,N)])
        assert tau==trees(n)
        print('n',n,'trees',tau,flush=True)
        if n>=2:
            G={k:grade(n,k) for k in range(2,n+1)}
            assert all(len(G[k])==comb(n,k)*derange(k) for k in G)
            prod=1
            for k,B in G.items():prod*=char_at(B,q)
            assert prod==N*tau
            assert char_at(G[n],q)==top_at(n,q)
            assert char_at(G[2],q)==pair_at(n)
            for x in (q+1,q+3,-2):
                p=x-q
                for B in G.values():p*=char_at(B,x)
                assert p==char_at(A,x)==bareiss(reduced(n,x)),(n,x)
                assert char_at(G[n],x)==top_at(n,x)
        else:assert char_at(A,3)==bareiss(reduced(n,3))
    for n in range(2,13):assert char_at(grade(n,2),n+1)==pair_at(n)
    print('second-grade product checks n=2..12 pass',flush=True)
    print('n=6 reduced trees',trees(6),flush=True)
