"""Exact certificates for Kim--Park Conjecture 4.2, lower inequality.
All arithmetic is integral. See accompanying proof for the unbounded tail.
"""
from math import comb, factorial

def mul(a,b,N):
    return [sum(a[i]*b[k-i] for i in range(k+1)) for k in range(N+1)]

def power(a,k,N):
    b=[1]+[0]*N
    for _ in range(k): b=mul(a,b,N)
    return b

def ms_j(F,m,N):
    B=[[1]+[0]*N]
    for j in range(1,m+1):
        b=[sum(F[i]*B[j-k][n-i*k] for k in range(1,j+1)
               for i in range(n//k+1)) for n in range(N+1)]
        assert all(x%j==0 for x in b)
        B.append([x//j for x in b])
    return B

def smallF(t,N):
    F=[1]+[0]*N
    for n in range(1,len(t)):
        old=F[:]
        for k in range(1,N//n+1):
            c=comb(t[n]+k-1,k)
            for i in range(N-k*n+1): F[i+k*n]+=c*old[i]
    return F

def t_small(m):
    t=[0]
    for n in range(1,7):
        t.append(ms_j(smallF(t,n-1),m,n-1)[m][n-1])
    return t

def certificate(m,D,N):
    t=t_small(m)
    F=smallF(t,N+1); B=ms_j(F,m,N+1); P=mul(F,B[m-1],N+1)
    L=[1]+[0]*(N+1)
    for n in range(1,N+2):
        L[n]=-2*F[n-1]+sum(P[i]*L[n-1-i] for i in range(n))
    G=mul(L,F,N+1); F2=mul(F,F,N+1)
    assert G[0]==1 and all(x>=0 for x in G[:18])
    assert all(G[i]>=F2[i] for i in range(12,18))
    R=[a-2*b-sum(t[i]*L[n+1-i] for i in range(1,min(6,n)+1))
       for n,(a,b) in enumerate(zip(mul(L,B[m],N),F))]
    assert all(x>0 for x in R[11:])
    E=[-1]+[R[i-1]-(t[i] if i<=6 else 0) for i in range(1,N+2)]
    neg=[(i,-x) for i,x in enumerate(E) if x<0]
    Fm=power(F,m,N+1)
    required={}
    for i,c in neg:
        assert i+D+5<=N+1
        for d in range(D,D+6):
            required[i+d]=required.get(i+d,0)+c*factorial(m-1)*Fm[d]
    assert all(E[i]>=v for i,v in required.items())
    print(f'PASS m={m}, D={D}, N={N}, t={t[1:]}, R[11:16]={R[11:16]}, min domination ratio={min(E[i]//v for i,v in required.items())}')
    return t,F,B,P,L,G,R,E,F2,Fm

if __name__=='__main__':
    for m,D,N in [(3,24,39),(4,30,43),(5,37,49)]: certificate(m,D,N)
