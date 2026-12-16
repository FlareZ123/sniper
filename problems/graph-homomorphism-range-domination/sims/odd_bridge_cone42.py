"""Exact finite sufficient-cone diagnostics; not an all-parameter proof."""
import itertools
from functools import lru_cache

@lru_cache(None)
def U(k,t):
    a=[1]*(k+1)
    for _ in range(t):
        a=[(a[i-1] if i>0 else 0)+(a[i+1] if i<k else 0) for i in range(k+1)]
    return a

@lru_cache(None)
def M(k,t):
    A=[[int(i==j) for j in range(k+1)] for i in range(k+1)]
    for _ in range(t):
        A=[[(A[i][j-1] if j else 0)+(A[i][j+1] if j<k else 0)
            for j in range(k+1)] for i in range(k+1)]
    return A

def stretch(k,a,b,d):
    u,v=U(k,a),U(k,b)
    A,B=M(k,d),M(k,a+b+d)
    l=k//2
    C=[[0]*(l+1) for i in range(l+1)]
    for i in range(k+1):
        for j in range(k+1):
            C[min(i,k-i)][min(j,k-j)]+=u[i]*A[i][j]*v[j]-B[i][j]
    return C

def merge(k,a,b):
    u,v,w=U(k,a),U(k,b),U(k,a+b)
    l=k//2
    A=[[0]*(l+1) for i in range(l+1)]
    for i in range(k+1):
        for j in (i-1,i+1):
            if 0<=j<=k:
                A[min(i,k-i)][min(j,k-j)]+=2*u[i]*v[j]-w[i]-w[j]
    return A

def tails(A,p=None,q=None):
    n=len(A)
    for i in range(n):
        if p is not None and i%2!=p: continue
        for j in range(n):
            if q is not None and j%2!=q: continue
            yield sum(A[x][y] for x in range(i,n,1 if p is None else 2)
                      for y in range(j,n,1 if q is None else 2)),i,j

def check(kernel,k):
    A,B=kernel(k),kernel(k-1)
    if k%2==0:
        for p,q in [(0,1),(1,0)]:
            for s,i,j in tails(A,p,q):
                assert s>=0, ("P",k,p,q,i,j,s,A)
        n=len(B)
        C=[[0]*n for _ in range(n)]
        for i in range(len(A)):
            for j in range(len(A)):
                C[min(i,n-1)][min(j,n-1)]+=A[i][j]
        C=[[C[i][j]-B[i][j] for j in range(n)] for i in range(n)]
    else:
        C=[[A[i][j]-B[i][j] for j in range(len(A))] for i in range(len(A))]
    for s,i,j in tails(C):
        assert s>=0, ("S",k,i,j,s,C)

if __name__=="__main__":
    n=0
    for a,b,d,k in itertools.product(range(1,10,2),range(1,10,2),range(1,16,2),range(2,20)):
        check(lambda h: stretch(h,a,b,d),k)
        n+=1
    print("PASS stretch",n)
    n=0
    for a,b,k in itertools.product(range(1,30,2),range(1,30,2),range(2,30)):
        check(lambda h: merge(h,a,b),k)
        n+=1
    print("PASS merge",n)
