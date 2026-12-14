"""Independent exact regression for the Dowling Abel convex-order proof.
Usage: python3 dowling_abel_check_agent78.py [N=50].
The finite checks corroborate, rather than replace, the formal-series proof.
"""
from fractions import Fraction as Q
from math import comb, factorial
from sys import argv
N=int(argv[1]) if len(argv)>1 else 50

def mul(a,b):
    z=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):z[i+j]+=x*y
    return z

def c(s,j):
    if not 0<=j<=s:return Q(0)
    k=min(j,s-j)
    return Q(s,2)**k/factorial(k)

def diff(s,j):return c(s,j)-c(s,j-1)

def power_coeff(a,s):
    if s<a or (s-a)%2:return Q(0)
    return Q(a,s)*Q(s,2)**((s-a)//2)/factorial((s-a)//2)

refinement=0
for a in range(1,N):
    for b in range(a,N-a+1):
        f=mul([c(a,j) for j in range(a+1)],[c(b,j) for j in range(b+1)])
        d=[v-c(a+b,j) for j,v in enumerate(f)]
        assert d==d[::-1] and d[0]==0
        assert all(d[j]>=d[j-1] for j in range(1,(a+b)//2+1))
        refinement+=1

# Direct Abel coefficients, independent of the positivity expansion in proof.
F={}
A={}
for M in range(2,N+2):
    f=[sum((power_coeff(a,s)*power_coeff(a,M-s) for a in range(1,min(s,M-s)+1)),Q(0)) for s in range(M+1)]
    F[M]=f; A[M]=sum(f)
    H=[Q(0)]+[A[M]/(M-1)]*(M-1)+[Q(0)]
    # Coefficients of (H-F)/(x-y)^2 are double prefix sums.
    p=q=Q(0)
    for s in range(M+1):
        p+=H[s]-f[s];q+=p
        assert q>=0,(M,s,q)
    assert p==q==0

weights=0
for n in range(2,N+1):
    M=n+1
    for i in range(1,n//2+1):
        delta=M-2*i
        w=[sum((power_coeff(a,s)*power_coeff(a+delta,M-s) for a in range(1,s+1)),Q(0)) for s in range(M+1)]
        u=[Q(0)]*(M+1)
        for b in range(delta,M-1):
            v=power_coeff(delta,b)
            if v:
                for s in range(1,M-b):u[s]+=v*A[M-b]/(M-b-1)
        assert sum(w)==sum(u)==c(M,i-1)
        p=q=Q(0)
        for s in range(M+1):
            p+=u[s]-w[s];q+=p
            assert q>=0
        assert p==q==0
        for theta in [Q(1),Q(2,3),Q(1,2),Q(1,7),Q(1,30)]:
            # Exact R(n,m), using recursion from m=n (R=theta).
            R=[Q(0)]*(n+1);R[n]=theta
            for m in range(n,0,-1):R[m-1]=R[m]*m/(m-1+theta)
            assert sum(R[:n])==n
            assert all(R[m-1]>=R[m] for m in range(1,n+1))
            assert all(R[m-1]-R[m]>=R[m]-R[m+1] for m in range(1,n))
            assert sum(w[s]*R[n-s] for s in range(1,n))<=sum(w)
            weights+=1

# Reconstruct D by distinguished-block recurrence for actual and formal h.
comparisons=0
for h in [Q(1),Q(3,2),Q(2),Q(3),Q(7),Q(30)]:
    D=[[Q(1)]]
    for n in range(1,N+1):
        d=[Q(0)]*(n+1)
        for s in range(1,n+1):
            w=comb(n-1,s-1)*h**(s-1)*factorial(s-1)
            p=mul([c(s,j) for j in range(s+1)],D[n-s])
            for j in range(n+1):d[j]+=w*p[j]
        D.append(d)
        assert d==d[::-1] and min(d)>0
        for i in range(1,n//2+1):
            E=2*i*d[i]-n*d[i-1]
            assert 0<=E<=Q(n+1,n)**(i-1)*d[i-1]
            assert E<2*d[i-1]
            assert c(n,i)<=d[i]/d[0]<=c(n+1,i)
            assert diff(n,i)<=(d[i]-d[i-1])/d[0]<=diff(n+1,i)
            if h==1:assert E==d[i-1]
        for j in range(1,n):
            assert d[j]**2>d[j-1]*d[j+1]
            comparisons+=1
print('PASS: refinement pairs',refinement,'Abel convex-order degrees',N,'weighted comparisons',weights,'strict LC comparisons',comparisons)
