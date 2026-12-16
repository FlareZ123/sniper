"""Exact integer counts for Kim-Park locally m-colored rooted tree/forest classes.
For weight n add t[n] tree types to the outer multiset product and f[n]
nonempty forest types to the product tracking <=m root groups.
m>=N-1 stabilizes the coefficients needed through N.
"""
from math import comb
import argparse

def counts(N,m):
    m=min(m,N)
    t=[0]*(N+1); f=[0]*(N+1); f[0]=1
    F=[1]+[0]*N; B=[[0]*(N+1) for _ in range(m+1)]; B[0][0]=1
    for n in range(1,N+1):
        t[n]=sum(b[n-1] for b in B)
        old=F[:]
        for k in range(1,N//n+1):
            c=comb(t[n]+k-1,k)
            for i in range(N-k*n+1): F[i+k*n]+=c*old[i]
        f[n]=F[n]
        old=[b[:] for b in B]
        for k in range(1,min(m,N//n)+1):
            c=comb(f[n]+k-1,k)
            for j in range(k,m+1):
                shift=k*n
                for i in range(j-k,N-shift+1):
                    if old[j-k][i]: B[j][i+shift]+=c*old[j-k][i]
    return t,f

def check(N):
    assert N>=12
    t,f=counts(N,2)
    assert t[1:11]==[1,1,3,7,21,60,189,595,1948,6455]
    assert f[1:11]==[1,2,5,13,37,111,345,1105,3624,12099]
    assert t[3]*t[3]>t[2]*t[4] and t[5]*t[5]>t[4]*t[6]
    for m in range(3,N):
        t,f=counts(N,m)
        for n in range(1,N+1):
            assert t[n]<3*f[n-1], (m,n,t[n],f[n-1])
            if n>=12: assert 2*f[n-1]<t[n], (m,n,t[n],f[n-1])
    print(f'PASS both Kim-Park inequalities at all required n<= {N}, all m>=3; stabilization m>={N-1}.')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--N',type=int,default=80);check(p.parse_args().N)
