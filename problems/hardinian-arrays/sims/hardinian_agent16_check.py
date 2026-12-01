#!/usr/bin/env python3
"""Independent integer row-DP and endpoint determinant checks for Hardinian arrays."""
from collections import defaultdict
from itertools import combinations
from math import comb, factorial
from functools import lru_cache

def row_counts(k,r,N):
    """Literal height rules, independent of the path bijection."""
    def nextrows(i,prev):
        def dfs(j,row):
            if j>k:
                yield row;return
            if i==j==1:
                yield from dfs(j+1,(0,));return
            low=max(0,max(i,j)-r-1);high=max(i,j)-1
            predecessors=([prev[j-1]] if prev is not None else [])+([row[-1]] if j>1 else [])+([prev[j-2]] if prev is not None and j>1 else [])
            for u in predecessors:
                low=max(low,u);high=min(high,u+1)
            for x in range(low,high+1):
                yield from dfs(j+1,row+(x,))
        yield from dfs(1,())
    dp={None:1};out={}
    for i in range(1,N+1):
        new=defaultdict(int)
        for p,c in dp.items():
            for q in nextrows(i,p):new[q]+=c
        dp=new
        out[i]=sum(c for p,c in dp.items() if p[-1]==max(i,k)-r-1)
    return out

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def det(M):
    """Bareiss integer elimination with row pivots."""
    n=len(M)
    if n==0:return 1
    M=[list(a) for a in M];d=1;sgn=1
    for k in range(n-1):
        i=next((i for i in range(k,n) if M[i][k]),None)
        if i is None:return 0
        if i!=k:M[k],M[i]=M[i],M[k];sgn=-sgn
        p=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                a=M[i][j]*p-M[i][k]*M[k][j]
                assert a%d==0;M[i][j]=a//d
            M[i][k]=0
        d=p
    return sgn*M[-1][-1]

@lru_cache(None)
def U(k,r,T):
    s=len(T);v=0
    for L in range(s,min(r,k-1)+1):
        for a in combinations(range(2,k+1),L):
            for exits in combinations(range(2,k+1),L-s):
                v+=det([[C(t-2,t-i) for t in T]+[C(u-2,k-i) for u in reversed(exits)] for i in a])
    return v

def H(n,k,r):
    if n<k:n,k=k,n
    if n<=r:return 0
    total=0
    for s in range(min(r,k-1)+1):
        for T in combinations(range(2,k+1),s):
            a=U(k,r,T)
            if not a:continue
            for B in combinations(range(2,n+1),r):
                for Y in combinations(range(k+1,n+1),r-s):
                    total+=a*det([[C(t-2,t-b) for t in T]+[C(k-1,y-b) for y in Y] for b in B])
    return total

def predicted_top(k,r):
    u0=U(k,r,());uk=U(k,r,(k,))
    if r%2==0:return u0-uk
    N=2**(k-1)*(1+(r//2)*(k-1))
    return N*(u0-uk)+2**(k-2)*uk-sum(2**(t-2)*(U(k,r,(t,))-U(k,r,(t,k))) for t in range(2,k))

def genbin(a,b):
    p=1
    for i in range(b):p*=a-i
    return p//factorial(b)

def main():
    tests=0;tops=0
    for k in range(1,6):
        for r in range(0,5):
            vals=row_counts(k,r,8)
            for n in range(1,9):
                a=H(n,k,r)
                assert a==vals[n],(r,n,k,a,vals[n]);tests+=1
    print('independent literal height DP vs LGV:',tests,flush=True)
    for k in range(2,7):
        for r in range(2,8):
            D=r+(r//2)*(k-1);N=k+D+2
            vals=row_counts(k,r,N)
            num=[sum((-1)**j*comb(r+1,j)*vals[k+m-j] for j in range(min(m,r+1)+1)) for m in range(N-k+1)]
            top=predicted_top(k,r)
            assert top>0 and num[D]==top and num[D+1:]==[0,0],(r,k,num,top)
            assert all(U(k,r,(t,))-U(k,r,(t,k))<=U(k,r,(k,)) for t in range(2,k))
            cutoff=k+(r//2)*(k-1)
            m=cutoff-1-k
            pol=sum(num[i]*genbin(m-i+r,r) for i in range(D+1))
            assert pol-vals[cutoff-1]==(-1)**r*top
            for n in range(cutoff,min(N,cutoff+r+2)+1):
                m=n-k
                assert vals[n]==sum(num[i]*genbin(m-i+r,r) for i in range(D+1))
            tops+=1
    print('sharp cutoff, top coefficient, failure at predecessor:',tops,'parameter pairs')

if __name__=='__main__':main()
