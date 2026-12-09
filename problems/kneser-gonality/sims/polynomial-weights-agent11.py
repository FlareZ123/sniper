"""Generate exact signed integer weights for one critical-line coefficient."""
from math import comb, factorial, gcd
import sys

def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            r[i+j]+=a*b
    return r

def coeff(m):
    f=factorial(m-1)
    A=[1]
    for j in range(m+1,2*m):
        A=mul(A,[j,m-1])
    H=[[1]]; T=[[1]]
    for i in range(1,m):
        H.append(mul(H[-1],[i,1]))
        T.append(mul(T[-1],[i,m-1]))
    W={}
    for a in range(m):
        for z in range(m-a):
            p=mul(H[a],T[z])
            d=factorial(a)*factorial(z)
            assert f%d==0
            W[a,z]=[f//d*v for v in p]+[0]*(m-len(p))
    return A,W

if __name__=="__main__":
    m,r=map(int,sys.argv[1:])
    assert m>=2 and 0<=r<m
    A,W=coeff(m)
    B=comb(2*m,m)//2
    vals=[B*W[a,z][r]-A[r] for a in range(m) for z in range(m-a)]
    g=0
    for v in vals:
        g=gcd(g,v)
    w=[v//(g or 1) for v in vals]
    # Weight is antitone in path order: both edge runs decrease as heights rise.
    idx={(a,z):i for i,(a,z) in enumerate(W)}
    for a,z in W:
        if a+z+1<m:
            assert w[idx[a+1,z]]>=w[idx[a,z]]
            assert w[idx[a,z+1]]>=w[idx[a,z]]
    print(*w)
