#!/usr/bin/env python3
"""Exact rational certificates for the homogeneous-fibre-size-six theorem.
Run with assertions enabled; no external dependencies."""
from fractions import Fraction as F
from math import comb, factorial

LIMIT=F(557,1000)

# Large N: elementary constants, Stirling bounds and Poisson comparison.
assert 2*F(157,50)*F(2718,1000)*(1-F(111,1000)**2)*F(244,1000)**2>1
assert F(39,25)<2*F(157,50)*F(2718,1000)*F(312,1000)**2
assert 21<F(23,5)**2
assert 101<F(101,10)**2
assert F(31,100)/(1-F(545,100000))<F(312,1000)
assert F(147,500)/(1-F(298,10000))<F(312,1000)
assert 1/(1-F(156,10000))<F(1016,1000)
assert F(312,1000)+F(244,1000)<=LIMIT
assert F(553,1000)+F(16,1000)*F(1,4)==LIMIT
assert sum(F(1,factorial(i)) for i in range(8))>F(2718,1000)
assert sum(F(224,125)**i/factorial(i) for i in range(13))>6
assert LIMIT*F(224,125)==F(15596,15625)

# Poisson left maxima for k=1..4.
D=10**6
for k in range(1,5):
    a,b=k*D,(k+4)*D
    def increasing(j):
        return j*D>=(j-k*D)**2
    assert increasing(a) and not increasing(b)
    while b-a>1:
        j=(a+b)//2
        if increasing(j): a=j
        else: b=j
    assert increasing(a) and not increasing(b)
    A,B=F(a,D),F(b,D)
    bound=(B-k)*B**k/factorial(k)/sum(A**j/factorial(j) for j in range(41))
    assert bound<=(F(31,100) if k==1 else F(147,500)),(k,bound)
print("Poisson left maximum bounds passed")

# Poisson joint bounds for a=1, b=1,2,3.
D=1000
largest=F(0);count=0
for b in (1,2,3):
    for A in range(min(2,b)*D):
        B=A+1; a=F(A,D);bb=F(B,D)
        ex=sum(a**j/factorial(j) for j in range(13))
        v=(bb+(b-a)*bb**b/factorial(b))/ex
        assert v<=F(553,1000),(b,A,v)
        count+=1
        largest=max(largest,v)
assert count==5000 and F(5525,10000)<largest<F(5526,10000)
print("Poisson joint checks:",count)

# Small N, nonzero left index: maximize both deviations separately.
D=10**6
mx=(F(0),None);counts=[0,0,0,0]
for N in range(1,100):
    L=[F(0)];R=[F(0)]
    for k in range(1,N+1):
        def Q(j):
            return (N*j-k*D)**2-N*j*(D-j)
        if 2*k<N:
            if Q(D//2)<=0:
                l=F((N-2*k)*comb(N,k),2**(N+1))
                counts[0]+=1
            else:
                a,b=(k*D+N-1)//N,D//2
                assert Q(a)<=0<Q(b)
                while b-a>1:
                    j=(a+b)//2
                    if Q(j)<=0: a=j
                    else: b=j
                assert Q(a)<=0<Q(b)
                l=F((N*b-k*D)*comb(N,k)*b**k*(D-a)**(N-k),D**(N+1))
                counts[1]+=1
            L.append(l)
        a,b=0,min(k*D//N,D//2)
        if Q(b)>=0:
            assert b==D//2 and N<=2*k
            r=F((2*k-N)*comb(N,k),2**(N+1))
            counts[2]+=1
        else:
            assert Q(a)>0>Q(b)
            while b-a>1:
                j=(a+b)//2
                if Q(j)>=0: a=j
                else: b=j
            assert Q(a)>=0>Q(b)
            r=F((k*D-N*a)*comb(N,k)*b**k*(D-a)**(N-k),D**(N+1))
            counts[3]+=1
        R.append(r)
    v=max(L)+max(R)
    assert v<=LIMIT,(N,v)
    if v>mx[0]: mx=(v,N)
assert counts==[309,2092,2199,2751]
assert mx[1]==98 and F(5488,10000)<mx[0]<F(5489,10000)
print("Small-N deviation maxima:",counts)

# Small N, a=1: directly bound the joint expression over the mu grid.
D=1000
mx=(F(0),None);cnt=0
for N in range(1,100):
    c=[comb(N,b) for b in range(1,min(3,N)+1)]
    den=(N*D)**N*D
    for A in range(min(2*D,N*D//2)):
        B=A+1;Q=N*D-A
        z=Q**(N-len(c));v0=B*z*Q**len(c)
        for b,cb in enumerate(c,1):
            if A>=b*D: continue
            num=v0+(b*D-A)*cb*B**b*z*Q**(len(c)-b)
            assert LIMIT.denominator*num<=LIMIT.numerator*den,(N,A,b)
            cnt+=1
            if num*mx[0].denominator>mx[0].numerator*den:
                mx=(F(num,den),(N,A,b))
assert cnt==486500
assert mx[1]==(99,997,2) and F(5516,10000)<mx[0]<F(5517,10000)
print("Small-N joint intervals:",cnt)

# Explicit seven-fibre counterexample for general homogeneous partitions.
N=6;n=N+1;p=F(1,7);mu=N*p
positive=[k for k in range(n+1)
          if k-k*k+2*k*N*p-n*N*p*p>0]
assert positive==[1,2]
v=mu*(1-p)**N+(2-mu)*comb(N,2)*p**2*(1-p)**4
assert v==F(62208,117649)
assert 2*sum(F(3,4)**(2*j+1)/(2*j+1) for j in range(4))>F(19,10)
assert F(19,10)*v>1
print("Seven-fibre partition counterexample certified.")
