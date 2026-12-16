"""Exact independent q-adic valuation checks for normalized Mallows--Riordan minors."""
from itertools import combinations
from math import comb,factorial,prod
from fractions import Fraction

def moments(N,B):
    z=1<<B
    qbr=[0]
    for i in range(1,N+1):
        qbr.append(qbr[-1]*z+1)
    a=[1]
    for n in range(N):
        a.append(sum(comb(n,k)*qbr[k+1]*a[k]*a[n-k] for k in range(n+1)))
    f=factorial(N)
    return [x*(f//factorial(n)) for n,x in enumerate(a)]

def det(M):
    n=len(M); sign=1; prev=1
    for k in range(n-1):
        if M[k][k]==0:
            j=next((j for j in range(k+1,n) if M[j][k]),None)
            if j is None:return 0
            M[k],M[j]=M[j],M[k];sign=-sign
        p=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                d=M[i][j]*p-M[i][k]*M[k][j]
                M[i][j],rem=divmod(d,prev)
                assert rem==0
        prev=p
    return sign*M[-1][-1]

def run(N=10,maxr=5):
    f=factorial(N)
    # Sum of coefficients of each scaled entry is <= f*(N+1)^N.
    # Therefore each determinant coefficient has absolute value < 2^(B-1).
    B=((factorial(maxr)*(f*(N+1)**N)**maxr).bit_length()+8)//8*8+8
    a=moments(N,B);mask=(1<<B)-1
    counts={}
    for r in range(1,maxr+1):
        count=0
        for m in range(r-1,N-r+2):
            # I[0]=0 without loss (translate its minimum to J), I[-1]=m.
            for I in combinations(range(m+1),r):
                if I[0]!=0 or I[-1]!=m: continue
                for J in combinations(range(N-m+1),r):
                    h=det([[a[i+j] for j in J] for i in I])
                    E=[i+j+1 for i,j in zip(I[::-1],J[::-1])]
                    val=sum(k*e for k,e in enumerate(E))
                    lc=Fraction(f**r,prod((k+1)**e for k,e in enumerate(E)))
                    assert lc.denominator==1
                    assert h% (1<<(B*val))==0
                    assert (h>>(B*val))&mask==lc
                    count+=1
        counts[r]=count
    print('PASS exact normalized leading coefficients:',counts,'total',sum(counts.values()))
    return counts
if __name__=='__main__': run()
