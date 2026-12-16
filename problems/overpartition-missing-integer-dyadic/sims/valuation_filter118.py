"""Exact diagnostics for A118's dyadic factor-ratio filter.
All inequalities use integers; finite checks are not the theorem.
"""
from math import isqrt
import argparse

def divisors(n):
    ds=[]
    for a in range(1,isqrt(n)+1):
        if n%a==0:
            ds.append(a)
            if a*a!=n:ds.append(n//a)
    return ds

def S(N,k=2):
    M=1<<k
    return sum((a-u)%M==0 or (a+u)%M==0
               for u in range(1,isqrt(N-1)+1,2)
               for a in divisors(N-u*u))

def KJ(N,k):
    J=K=0
    for u in range(1<<k,isqrt(N-1)+1,1<<k):
        for a in divisors(N-u*u):
            if a%2==0:continue
            b=(N-u*u)//a
            if b%8:continue
            J+=b==2*u
            K+=b>2*u
    return J,K

def filter_rhs(N,k):
    M=N
    while M%2==0:M//=2
    ell=isqrt(N);bd=ell if ell*ell==N and ell%(1<<k)==0 else 0
    J,K=KJ(N,k)
    return 2*len(divisors(M))+2*J+4*K+bd

def exact_stratum(n,j):
    M=1<<(n-2*j);A=1<<(j-1)
    return sum(A*z>v for v in range(1,isqrt(M-1)+1,2) for z in divisors(M-v*v))

def root_all(e,z):
    M=1<<e;X=isqrt(M-1)
    return sum((M-v*v)%z==0 for v in range(1,X+1))

def endpoint_sum(n,k):
    e=n-4*k+2
    if e<=0:return 0
    total=0
    for z in range(1,isqrt((1<<e)-1)+1,2):
        J=(n+1-((z*z).bit_length()-1))//4
        assert J>=k and z*z<1<<(n-4*J+2)
        total+=root_all(n-2*k,z)-root_all(n-2*J-2,z)
    return total

def endpoint_rhs(n,k):
    ell=1<<(n//2) if n%2==0 and 2*k<=n else 0
    return (2+ell+4*(int(n%2==1 and 2*k<n)+int(k==2 and n>6)+endpoint_sum(n,k)))%8

def main(max_n=24,max_N=4096):
    general=strata=high=endpoint=0
    for N in range(8,max_N+1,8):
        for k in range(2,(N&-N).bit_length()):
            assert S(N,k)==filter_rhs(N,k),(N,k,S(N,k),filter_rhs(N,k))
            general+=1
    for n in range(3,max_n+1):
        ss={k:S(1<<n,k) for k in range(2,n+2)}
        for k in range(2,n+1):
            assert ss[k]==filter_rhs(1<<n,k),(n,k)
            assert ss[k]%8==endpoint_rhs(n,k),(n,k,ss[k],endpoint_rhs(n,k));endpoint+=1
            if 2*k<n:
                assert ss[k]-ss[k+1]==4*exact_stratum(n,k),(n,k)
                strata+=1
            if n<=4*k-2:
                ell=1<<(n//2) if n%2==0 and 2*k<=n else 0
                rhs=2+ell+4*sum(S(1<<(n-2*j)) for j in range(k,(n-1)//2+1))
                assert ss[k]==rhs,(n,k,ss[k],rhs);high+=1
        assert ss[n+1]==1
        print(n, 'PASS',ss[2]%8,flush=True)
    print('TOTAL',general,strata,high,endpoint)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-n',type=int,default=22);p.add_argument('--max-N',type=int,default=4096)
    a=p.parse_args();main(a.max_n,a.max_N)
