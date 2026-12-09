#!/usr/bin/env python3
"""Exact standard-library certificate for the cubic return-moment theorem.
All arithmetic is rational. No finite-rank extrapolation: the proof supplies
an analytic all-N tail and the exact all-index Jacobi identity.
"""
from fractions import Fraction as Q
from math import comb
K = 4
ZERO = (0,)*K
ONE = (1,0,0,0)

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mul(a,b): return tuple(sum(a[j]*b[i-j] for j in range(i+1)) for i in range(K))
def sc(a,c): return tuple(c*x for x in a)
def div(a,b):
    c=[]
    for i in range(K):
        c.append((Q(a[i])-sum(b[j]*c[i-j] for j in range(1,i+1)))/b[0])
    return tuple(c)
def sh(a,i): return (0,)*i+a[:K-i]
def logs(a):
    _,b,c,d=div(a,(a[0],0,0,0))
    return b,c-b*b/2,d-b*c+b**3/3

def jacobi(h):
    B=[(2,1,0,0)]; L=[ZERO]; w=Q(1)
    for i in range(1,h+1):
        old=w; w*=Q(2*i,2*i+1); delta=1/w-1/old
        B.append((4*i+3,Q(4*i+3,3),Q(i,9),(12*(1/w-1)-i)/135))
        L.append(sc((1,Q(2,3),Q(1,6),(16-32*delta)/1080),2*i*(2*i+1)))
    return B,L

def s_weights(h):
    B,L=jacobi((h+1)//2)
    A=[ZERO,B[0]]
    for b,l in zip(B[1:],L[1:]):
        A.append(div(l,A[-1])); A.append(add(b,sc(A[-1],-1)))
    return A[:h+1]

def proof_certificate():
    # Analytic tail arithmetic and uniform recurrence constants.
    assert Q(23,1080)+Q(37,540)+Q(1,108)+Q(1,216)+Q(5,108)==Q(3,20)<Q(1,6)
    assert Q(1,270)+Q(13,540)+Q(1,108)+Q(1,216)+Q(5,108)==Q(19,216)<Q(1,6)
    assert Q(134**2,216)-Q(11*134,18)-Q(2,3)>0
    assert Q(2*134,216)-Q(11,18)>0
    A=s_weights(133)
    log=[None]+[logs(a) for a in A[1:]]
    # For 13 <= N <= 133, one lower-bound test per possible support height.
    # Monotonicity then covers every N>=max(13,h) for this h.
    for h in range(1,134):
        n=max(13,h)
        v=log[1:h+1]
        a=min(x[0] for x in v)
        b=min(x[1]/x[0] for x in v)
        c=min(x[2]/x[0] for x in v)
        x=sum(t[0] for t in v)+(n-h)*a
        assert x/3+b>=0 and x*x/6+b*x+c>=0,(h,n)
    # All positive compositions of N, hence all down-height profiles.
    num=0
    for n in range(1,13):
        for mask in range(1<<(n-1)):
            counts=[];last=0
            for j in range(1,n):
                if mask>>(j-1)&1:
                    counts.append(j-last);last=j
            counts.append(n-last)
            s1,s2,s3=[sum(c*log[j][k] for j,c in enumerate(counts,1)) for k in range(3)]
            assert s1>=0 and s1*s1/2+s2>=0 and s1**3/6+s1*s2+s3>=0,(n,counts)
            num+=1
    assert num==4095
    print('133 prefix bounds and 4095 compositions PASS')
    B,L=jacobi(160)
    assert all(B[i][3]>=0 for i in range(160)) and B[160][3]<0
    assert B[1][3]==Q(1,27) and L[1][3]==0
    print('first negative cubic diagonal: i=160 (exact)')

def moment_diagnostic(N=40):
    # Independent literal polynomial recurrence, retaining every x degree.
    f=[ONE];m=[ONE]
    for n in range(1,N+1):
        h=[ZERO]*(n+1)
        for j,c in enumerate(f):
            for i in range(max(0,j+2-K),j+2):
                h[i]=add(h[i],sc(sh(c,j+1-i),comb(j+1,i)))
        for i in range(n-1,-1,-1):
            h[i]=add(h[i],sc(h[i+1],i+2))
        f=h;m.append(f[0])
    B,L=jacobi(N)
    v=[ONE]+[ZERO]*N
    for n in range(N+1):
        assert v[0]==m[n],(n,v[0],m[n])
        if n==N:break
        w=[ZERO]*(N+1)
        for j in range(n+1):
            w[j]=add(w[j],mul(v[j],B[j]))
            w[j+1]=add(w[j+1],v[j])
            if j:w[j-1]=add(w[j-1],mul(v[j],L[j]))
        v=w
    print(f'{N+1} independent cubic moment identities PASS')

if __name__=='__main__':
    proof_certificate();moment_diagnostic()
