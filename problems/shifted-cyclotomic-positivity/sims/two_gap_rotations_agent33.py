"""Exact replay of two cyclic rotations; Python 3 + NumPy."""
import itertools
from math import gcd,lcm,prod
import numpy as np

def pair_member(N,b,c):
    if N<0:return False
    g=gcd(b,c)
    if N%g:return False
    N,b,c=N//g,b//g,c//g
    j=(N*pow(b,-1,c))%c if c>1 else 0
    return j*b<=N

def semibit(ds,M):
    mask=(1<<(M+1))-1;bits=1
    for d in ds:
        while d<=M:
            bits=(bits|(bits<<d))&mask
            d*=2
    return bits

def c2(nums,dens):
    M=max(nums)
    for k in range(1,len(dens)+1):
        for I in itertools.combinations(range(len(dens)),k):
            bits=semibit([dens[i] for i in I],M)
            if sum((bits>>n)&1 for n in nums)<k:return False
    return True

def poly(nums,dens):
    D=sum(nums)-sum(dens);assert D>=0
    # Every denominator-series coefficient <= product(1+floor(D/w)).
    # At numerator stage k>=1, positive and negative terms each <=2^(k-1).
    # All intermediate integer coefficient magnitudes fit signed int64.
    bound=prod(D//w+1 for w in dens)*2**max(len(nums)-1,0)
    assert bound<2**63,(D,bound)
    A=np.zeros(D+1,dtype=np.int64);A[0]=1
    for w in dens:
        n,rest=divmod(D+1,w)
        if n>0:
            B=A[:n*w].reshape(n,w)
            np.cumsum(B,axis=0,out=B)
            if rest:A[n*w:]+=B[-1,:rest]
    for w in nums:
        if w<=D:A[w:]=A[w:]-A[:-w]
    return A

def check(R,S,U):
    x,y,z=2**R*19**U,3**S,37
    T=x*y*z;d=T//222;C=T+d
    A=[T//x,T//y,T//z];V=[C//3,C//16,C//38]
    a,b,c=A;v0,v1,v2=V;N=[C-v for v in V];N0,N1,N2=N
    W=A+[d]+V
    assert T==222*d and all(C%m==0 for m in [3,16,38])
    assert all(2*w<C for w in W)
    assert all(T%w==0 and C%w for w in A)
    assert all(C%w==0 for w in [d]+V)
    orig=poly([C-w for w in W],W)
    assert orig.min()>=0 and np.array_equal(orig,orig[::-1])
    D=len(orig)-1
    assert all([nn for nn in [C-w for w in W] if nn%w==0]==[T] for w in A)
    for i in range(3):
        j,k=[j for j in range(3) if j!=i]
        g=gcd(A[j],A[k]);assert C%g and sum((C-w)%g==0 for w in W)==2 and N[i]%g==0
        assert lcm(A[j],A[k])==T
        assert pair_member(N[i],A[j],A[k])==(i==2)
    K=T+C-b-c;H=C-a
    Q0=[K-v0+N0,K-v0]
    Q1=[H+5*v1,H+5*v1-N1]
    result=np.zeros(D+1,dtype=np.int64)
    tests=0
    for j0,q0 in enumerate(Q0):
        for i,q1 in enumerate(Q1):
            nums=[T,q0,q1,N2];dens=[a,b,c,v2]
            assert c2(nums,dens)
            F=poly(nums,dens);assert F.min()>=0
            for j1 in (range(10) if i==0 else range(10,15)):
                shift=j0*v0+j1*v1
                assert shift+len(F)<=D+1
                result[shift:shift+len(F)]+=F
                tests+=1
    nums=[C-a,T,T-b,T-c,N0,N1,N2];dens=[a,d,b,c,v0,v1,v2]
    F=poly(nums,dens);assert F.min()>=0
    result[d:d+len(F)]+=F
    assert np.array_equal(orig,result)
    return C,D+1,tests,int(orig.max()),int(orig.min())

if __name__=="__main__":
    total=0
    for p in [(5,2,1),(6,2,1),(5,3,1)]:
        out=check(*p);total+=out[1]
        print("PASS",p,out)
    print("TOTAL",total,"full coefficient comparisons")
