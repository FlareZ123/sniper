"""Exact certificate for degree-five straight Ferrers rook polynomials.
Uses only the Python standard library. The evaluation simplex is polynomial
interpolation, NOT a bounded board search.
"""
from math import comb
from itertools import permutations, combinations
from functools import lru_cache
from collections import defaultdict
import sys

def choose(n,k):return comb(n,k) if 0<=k<=n else 0

def width(x):
    d=len(x);f={(0,0):1}
    for s in x:
        g=f.copy()
        for (a,b),c in f.items():g[a+1,b]=g.get((a+1,b),0)+c
        f={}
        for (a,b),c in g.items():
            for k in range(min(s,a-b)+1):
                f[a,b+k]=f.get((a,b+k),0)+c*comb(s,k)
    return [f.get((k,k),0) for k in range(d+1)]

def hook(x,a):
    G=width(x);H=width((*x[:-1],x[-1]+1));F=width((*x[:-1],x[-1]+2))
    P=F+[0,0];Q=H+[0]
    for k in range(len(G)):
        P[k+1]+=a*(H[k]+G[k]);Q[k+1]+=a*G[k];P[k+2]+=choose(a,2)*G[k]
    return P,Q,G[-1]

def bezout(f,g):
    n=max(len(f),len(g))-1
    f=f+[0]*(n+1-len(f));g=g+[0]*(n+1-len(g))
    B=[[0]*n for _ in range(n)]
    for i in range(1,n+1):
        for j in range(i):
            c=f[i]*g[j]-f[j]*g[i]
            for l in range(i-j):B[n-i+l][n-1-j-l]+=c
    return B

def hermite(c):
    d=len(c)-1;s=[d]
    for k in range(1,2*d-1):
        z=sum(c[j]*s[k-j] for j in range(1,min(k-1,d)+1))
        if k<=d:z+=k*c[k]
        s.append(-z)
    return [[s[i+j] for j in range(d)] for i in range(d)]

def det(M):
    a=[r[:] for r in M];n=len(a);prev=1;sign=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z=a[i][j]*p-a[i][k]*a[k][j];assert z%prev==0;a[i][j]=z//prev
        prev=p
    return sign*a[-1][-1]

@lru_cache(None)
def simplex(n,d):
    if n==0:return ((),)
    return tuple((i,)+t for i in range(d+1) for t in simplex(n-1,d-i))

@lru_cache(None)
def slices(n,d,j):
    return [[b[:j]+(i,)+b[j:] for i in range(d-sum(b)+1)] for b in simplex(n-1,d)]

def newton(values,n,d):
    for j in range(n):
        for sl in slices(n,d,j):
            v=[values[b] for b in sl]
            for i,b in enumerate(sl):
                values[b]=v[0];v=[v[k+1]-v[k] for k in range(len(v)-1)]
    return {e:c for e,c in values.items() if c}

@lru_cache(None)
def split_terms(a,b):
    return [(k,r,comb(r,a-k)*comb(a-k,r-b)) for k in range(a+1)
            for r in range(max(a-k,b),a-k+b+1)]

def subst(P,i,j):
    Q=defaultdict(int)
    for e,c in P.items():
        for a,b,w in split_terms(e[i],e[j]):
            ee=list(e);ee[i]=a;ee[j]=b;Q[tuple(ee)]+=w*c
    return {e:c for e,c in Q.items() if c}

def ordered(P,perm):
    for i in range(len(perm)-1,0,-1):P=subst(P,perm[i],perm[i-1])
    return {tuple(e[j] for j in perm):c for e,c in P.items()}

def shift(P,g):
    for i,s in enumerate(g):
        if s==0:continue
        Q=defaultdict(int)
        for e,c in P.items():
            for k in range(max(0,e[i]-s),e[i]+1):
                ee=e[:i]+(k,)+e[i+1:];Q[ee]+=c*comb(s,e[i]-k)
        P={e:c for e,c in Q.items() if c}
    return P

def dominates(a,b):return all(i>=j for i,j in zip(a,b))

def minima(C):
    assert C and all(c>0 for c in C.values())
    out=[]
    for e in sorted(C,key=lambda e:(sum(e),e)):
        if not any(dominates(e,f) for f in out):out.append(e)
    return out

def valid(P,C):
    if any(v<0 for v in P.values()):return False
    G=minima(C);d=max(map(sum,G));supp=[e for e,v in P.items() if v>0 and sum(e)<=d]
    return all(any(dominates(g,e) for e in supp) for g in G)

def replay(Ps,C,tree):
    assert C and all(c>0 for c in C.values())
    Ps=[P for P in Ps if not valid(P,C)]
    if tree==0:
        assert not Ps
        return 1
    i,j,a,b=tree
    assert i!=j and 0<=i<len(next(iter(C))) and 0<=j<len(next(iter(C)))
    return replay([subst(P,i,j) for P in Ps],subst(C,i,j),a)+replay([subst(P,j,i) for P in Ps],subst(C,j,i),b)

def polys(kind):
    n,m=(3,4) if kind=='one' else (4,5) if kind=='hook' else (5,5)
    def matrix(x):
        if kind=='width':return hermite(width(x))
        P,Q,c=hook(x,1) if kind=='one' else hook(x[:-1],x[-1]+2)
        return bezout(Q[::-1],P[:-1][::-1]) if kind=='one' else bezout(P[::-1],Q[::-1])
    Ps=[]
    for i in range(1,m+1):
        d=i*i if kind=='one' else i*(i-1)
        Ps.append(newton({x:det([r[:i] for r in matrix(x)[:i]]) for x in simplex(n,d)},n,d))
    d=5 if kind=='width' else 3
    C=newton({x:width(x[:d])[-1] for x in simplex(n,d)},n,d)
    return Ps,C

HOOK_TREES={
    (0,1,2,3):[0,3,0,[1,3,0,[2,3,0,0]]],
    (0,2,1,3):[0,3,0,[1,3,0,0]],
    (1,0,2,3):[0,3,0,[1,3,0,[2,3,0,0]]],
    (1,2,0,3):[0,3,0,[1,3,0,0]],
    (2,0,1,3):[0,3,0,[1,3,0,0]],
    (2,1,0,3):[0,3,0,[1,3,0,0]],
}
HOOK_SHIFTS={(1,2,3,0),(1,3,2,0),(2,1,3,0),(2,3,1,0),(3,1,2,0),(3,2,1,0)}

def run_hook():
    for kind in ('one','hook'):
        Ps,C=polys(kind);n=3 if kind=='one' else 4;leaves=0
        for perm in permutations(range(n)):
            pp=[ordered(P,perm) for P in Ps];cc=ordered(C,perm)
            if kind=='hook' and perm in HOOK_SHIFTS:
                for g in minima(cc):
                    tree=[0,2,0,0] if perm in ((1,2,3,0),(2,1,3,0)) else 0
                    leaves+=replay([shift(P,g) for P in pp],shift(cc,g),tree)
            else:leaves+=replay(pp,cc,HOOK_TREES.get(perm,0) if kind=='hook' else 0)
        print(kind,'PASS:',leaves,'terminal cones',flush=True)

if __name__=='__main__':run_hook()
