#!/usr/bin/env python3
"""Conjecture 10.1 odd assertion, convention A: exact finite closures."""

def p_restricted(k,N):
    p=[1]+[0]*N
    for i in range(1,k+1):
        for j in range(i,N+1):p[j]+=p[j-i]
    return p

def threshold(k,L,C=0):
    return 3*(k-1)*(L+C+k*(k+1)//2-1)

def reduced_k(s):
    return {16:9,18:6,20:5,22:4,24:4,26:4}.get(s,3)

def verify_reduced():
    total=0
    for s in range(16,64,2):
        k=reduced_k(s)
        a=s//2-5;d=a+2
        N=threshold(k,s+2)
        P=p_restricted(k,N-1)
        T=P.copy()
        for i in [s+1,s+2]:
            for j in range(i,N):T[j]+=T[j-i]
        v=lambda j:P[j] if j>=0 else 0
        assert all(T[n]-v(n-d)-v(n-a)+v(n-a-s)>=0 for n in range(N)), s
        total+=N
    return total

def small_tail():
    return max(3*(s+2)//2-1+threshold(s,s+2,max(0,5-s//2)) for s in range(2,16,2))

def counts(N):
    # m=(n-1)/2; A has distinct lower odds; B distinct lower evens.
    P=[1]+[0]*N
    A=[0]*(N+1);B=A.copy()
    for t in range(1,N+1):
        for j in range(t,N+1):P[j]+=P[j-t]
        for k in range(1,t+1,2):
            f=(k+1)*t-(k*k+1)//2
            if f>N:continue
            for j in range(f,N+1):A[j]+=P[j-f]
        for l in range(1+(t%2),t,2):
            # t-l odd, lower evens nonempty
            f=((2*l+1)*t-l*l-1)//2
            if f>N:continue
            for j in range(f,N+1):B[j]+=P[j-f]
    return A,B

def direct(N):
    # independent computation in original weight units by maximum lower part.
    X=2*N+1
    A=[0]*(X+1);B=A.copy()
    for kind,T in [('A',A),('B',B)]:
        D=[1]+[0]*X
        lo=3 if kind=='A' else 2
        for k in range(lo,X+1,2):
            R=[0]*(X+1)
            for j in range(k,X+1):R[j]=D[j-k]
            for j in range(X,k-1,-1):D[j]+=D[j-k]
            for i in range(k+1,X+1,2):
                for j in range(i,X+1):R[j]+=R[j-i]
            for j in range(X+1):T[j]+=R[j]
    return A[1::2],B[1::2]

if __name__=='__main__':
    c=verify_reduced()
    N=small_tail()
    print('finite reduced series coefficients:',c,'PASS')
    print('small s tail threshold m:',N)
    A,B=counts(N-1)
    a,b=direct(80)
    assert A[:81]==a and B[:81]==b
    print('independent DP overlap m=0..80 PASS')
    assert all(B[m]>A[m] for m in range(8,N))
    print('exact strict residual m=8..%d PASS (%d cases)'%(N-1,N-8))
    print('m=0..10:',[(m,A[m],B[m]) for m in range(11)])
    print('last gap:',B[-1]-A[-1])
