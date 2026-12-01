"""Exact recurrence for bounded mark multiplicities and rational split bound."""
from math import comb

def moments(N,E,J):
    K=E+J-1
    old=[[[0]*(K+1) for _ in range(E+1)]];old[0][0][0]=1
    ans=[None]
    for n in range(1,N+1):
        W=[[sum(R[e][k] for R in old) for k in range(K+1)] for e in range(E+1)]
        ans.append(W)
        if n==N:break
        cumul=[[0]*(K+1) for _ in range(E+1)];new=[]
        for r in range(n+1):
            v=[[W[e][k]+cumul[e][k] for k in range(K+1)] for e in range(E+1)]
            new.append(v)
            if r<n:
                for e in range(1,min(E,n-1)+1):
                    for j in range(1,min(r,J)+1):
                        c=comb(r,j)
                        for k in range(e+j-1,min(K,J*e)+1):
                            cumul[e][k]+=c*old[r][e-1][k-j]
        old=new
    return ans

checks=0
for J in (1,2,3):
    E=32;M=moments(E+7,E,J);K=E+J-1
    for e in range(2,E+1):
        for s in range(2,7):
            n=e+s;ell=(e+s-2)//(s-1);h=ell//2;L=ell-h;m=h//2
            if J==1:
                if h<2:continue
                A=h*L;B=2*n*n
            else:
                if h<4*J:continue
                A=(J+1)*L*h**J;B=2*4**J*n**(J+1)
            for k in range(e,e+J):
                assert s*M[n+1][e][k]*B**m>=M[n][e][k]*(A+B)**m,(J,e,s,k)
                checks+=1
    print('J',J,'cumulative checks',checks,flush=True)
print('PASS',checks)
