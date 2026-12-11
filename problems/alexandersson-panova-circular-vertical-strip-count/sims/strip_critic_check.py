"""Independent exact trace DP vs first-return rational GF and wide formulas."""
from math import comb
from itertools import product

def choose(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def direct(m, N, w):
    M = [[0 if j+1<i else (w if i<m-1 and j>=i else 1)
          for j in range(m)] for i in range(m)]
    P = [[int(i==j) for j in range(m)] for i in range(m)]
    out = []
    for _ in range(N):
        P = [[sum(P[i][k]*M[k][j] for k in range(m)) for j in range(m)] for i in range(m)]
        out.append(sum(P[i][i] for i in range(m)))
    return out

def via_den(m,N,w):
    def subshift(A,B,c):
        out=A+[0]*max(0,len(B)+1-len(A)); out=out[:]
        for j,b in enumerate(B): out[j+1]-=c*b
        return out
    d0,d1=[1,-1],[1,-(w+1)]
    if m==1: d=d0
    elif m==2: d=d1
    else:
        for _ in range(3,m+1):
            d=subshift(subshift(d1,d1,w-1),d0,1)
            d0,d1=d1,d
        d=d1
    # -z D'/D: exact recurrence from multiplying by D.
    a=[0]*(N+1)
    for n in range(1,N+1):
        a[n]=-(n*d[n] if n<len(d) else 0)-sum(d[j]*a[n-j] for j in range(1,min(n+1,len(d))))
    return a[1:]

def wide(m,n,w):
    return sum((m*choose(n,j)*choose(n-1,j-1)+2*choose(n,j)*choose(n-1,j)-choose(2*n,2*j))*w**j
               for j in range(n+1))

cases=0
for m in range(1,11):
    for w in range(0,7):
        a=direct(m,24,w)
        assert a==via_den(m,24,w),(m,w)
        for n,value in enumerate(a,1):
            assert value>=wide(m,n,w),(m,n,w)
            if n<=m+1: assert value==wide(m,n,w),(m,n,w)
            if n==m+2: assert value==wide(m,n,w)+n*w*w,(m,n,w)
            if n==m+3: assert value==wide(m,n,w)+n*(4*w*w+2*m*w**3),(m,n,w)
            cases+=1
print(f'PASS {cases} exact integer trace comparisons; stable and first two corrections checked')
