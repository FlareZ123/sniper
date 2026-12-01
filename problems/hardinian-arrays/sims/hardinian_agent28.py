from math import comb, factorial
from itertools import combinations
from collections import defaultdict

def C(a,b): return comb(a,b) if 0<=b<=a else 0

def det(A):
    n=len(A)
    if n==0:return 1
    A=[list(a) for a in A]; prev=1; sign=1
    for k in range(n-1):
        if A[k][k]==0:
            j=next((i for i in range(k+1,n) if A[i][k]),None)
            if j is None:return 0
            A[j],A[k]=A[k],A[j];sign=-sign
        p=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=A[i][j]*p-A[i][k]*A[k][j]; assert x%prev==0
                A[i][j]=x//prev
        for i in range(k+1,n):A[i][k]=0
        prev=p
    return sign*A[-1][-1]

def upper(k,r,T):
    s=len(T); ans=0
    for l in range(s,min(r,k-1)+1):
        for A in combinations(range(2,k+1),l):
            for U in combinations(range(2,k+1),l-s):
                ans+=det([[C(t-2,t-a) for t in T]+[C(u-2,k-a) for u in U[::-1]] for a in A])
    return ans

def lower(n,k,r,T):
    s=len(T);ans=0
    for B in combinations(range(2,n+1),r):
        for Y in combinations(range(k+1,n+1),r-s):
            ans+=det([[C(t-2,t-b) for t in T]+[C(k-1,y-b) for y in Y] for b in B])
    return ans

def count(n,k,r):
    if n<k:return count(k,n,r)
    if n<=r:return 0
    return sum(upper(k,r,T)*lower(n,k,r,T) for s in range(min(r,k-1)+1) for T in combinations(range(2,k+1),s))

def brute(n,k,r):
    if n<k:return brute(k,n,r)
    if n<=r:return 0
    dp={():1}
    for i in range(n):
        nd=defaultdict(int)
        for old,num in dp.items():
            def go(row):
                j=len(row)
                if j==k:
                    nd[tuple(row)]+=num;return
                lo=max(0,max(i,j)-r);hi=min(max(i,j),n-1-r)
                if i:lo=max(lo,old[j]);hi=min(hi,old[j]+1)
                if j:lo=max(lo,row[-1]);hi=min(hi,row[-1]+1)
                if i and j:lo=max(lo,old[j-1]);hi=min(hi,old[j-1]+1)
                for x in range(lo,hi+1):go(row+[x])
            go([])
        dp=nd
    return sum(v for a,v in dp.items() if a[-1]==n-r-1)

def square_gram(n,r):
    if n<=r:return 0
    P=[[C(i,j) for j in range(n-1)] for i in range(n-1)]
    ix=list(combinations(range(n-1),r))
    return sum(sum(det([[P[u][i] for i in I] for u in U]) for I in ix)**2 for U in ix)

def coeff(n,rmax):
    m=n-1
    A=[[0]*m for _ in range(m)]
    for u in range(m):
        A[u][0]=1-2**u
        for v in range(m-1): A[u][v+1]=2*A[u][v]+comb(u+v+1,v+1)
    assert all(A[u][v]==-A[v][u] for u in range(m) for v in range(m))
    B=[[A[u][v]+2**(u+v) for v in range(m)] for u in range(m)]
    V=[a[:] for a in B]; Bt=list(zip(*B)); traces=[0]; e=[1]
    for j in range(1,rmax+1):
        traces.append(sum(V[i][i] for i in range(m)))
        v=sum((-1)**(t-1)*e[j-t]*traces[t] for t in range(1,j+1))
        assert v%j==0
        e.append(v//j)
        if j<rmax: V=[[sum(a*b for a,b in zip(row,col)) for col in Bt] for row in V]
    return e

def polynomial(n,k):
    if k==1:return (n-1)*(n-2)//2
    a,b,c=[(4,-20,25),(40,-279,497),(480,-4354,10098),(6400,-71990,206573),(90112,-1212288,4150790),(1306624,-20460244,81385043)][k-2]
    return a*n*n+b*n+c

if __name__=='__main__':
    total=0
    for n in range(1,9):
        for k in range(1,n+1):
            for r in range(min(n,4)):
                x=count(n,k,r);y=brute(n,k,r)
                assert x==y,(n,k,r,x,y)
                if n==k and n<=7:assert x==square_gram(n,r),(n,k,r,x)
                total+=1
        print('n',n,'OK',flush=True)
    print('all',total,'exact checks passed')
    for n in range(2,9):
        assert coeff(n,n-1)==[count(n,n,r) for r in range(n)]
    print('all-defect determinant checked at n=2..8')
    for k in range(1,8):
        start=max(3,2*k-1)
        for n in range(start,start+3):
            assert count(n,k,2)==polynomial(n,k),(n,k)
        if k>=2: assert count(2*k-2,k,2)!=polynomial(2*k-2,k),(k,)
    print('21 polynomial checks and six sharp-cutoff checks passed')
