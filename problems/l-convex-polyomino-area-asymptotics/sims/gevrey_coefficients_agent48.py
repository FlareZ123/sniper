#!/usr/bin/env python3
"""Exact Bernoulli recurrence and finite half-integer saddle polynomials."""
from math import factorial,comb
import sympy as S
import sys

def mul(a,b,K):
    return [S.expand(sum(a[i]*b[j-i] for i in range(j+1))) for j in range(K+1)]
def exp0(L,K):
    assert L[0]==0
    Q=[S.S.One]
    for j in range(1,K+1):
        Q.append(S.expand(sum(h*L[h]*Q[j-h] for h in range(1,j+1))/j))
    return Q
def inv(a,K):
    b=[1/S.sympify(a[0])]
    for j in range(1,K+1):
        b.append(S.expand(-sum(a[i]*b[j-i] for i in range(1,j+1))/a[0]))
    return b
def expc(c,K):
    return [S.sympify(c)**j/factorial(j) for j in range(K+1)]
def amplitudes(K):
    y=S.Symbol('y'); L=[S.S.Zero]*(K+1)
    # Bernoulli polynomial at 0 uses B_1=-1/2.
    for d in range(1,K+2):
        for k in range(K+2-d):
            L[d+k-1]-=2*S.Integer(d)**(k-2)*S.bernoulli(k,0)*y**d/factorial(k)
    for a in range(1,(K+1)//2+1):
        for k in range(K+2-2*a):
            L[2*a+k-1]-=S.Integer(-1)**(a+1)*S.Integer(2*a)**(k-1)*S.bernoulli(k,-S.Rational(1,2))*y**(2*a)/(a*factorial(k))
    for a in range(1,K//2+1):
        for k in range(K-2*a+1):
            L[2*a+k]+=S.Integer(-1)**a*S.Integer(-a)**k*y**(2*a)/(a*factorial(k))
    L[0]+=2*y
    Q=exp0(list(map(S.expand,L)),K)
    I=[sum(c*S.factorial(d[0]+1)/2**(d[0]+2) for d,c in S.Poly(q,y).terms()) for q in Q]
    # a_(m+1)/a_m=e^(-m tau)(1-e^(-(m+1)tau))/(1+e^(-(2m+3)tau)).
    a=[S.S.One]+[S.S.Zero]*K; B=a[:]
    for m in range(K):
        num=[0]+[-v for v in expc(-(m+1),K)[1:]]
        den=expc(-(2*m+3),K); den[0]+=1
        a=mul(a,mul(expc(-m,K),mul(num,inv(den,K),K),K),K)
        B=[u+(-1)**(m+1)*v for u,v in zip(B,a)]
    R=[0]+I[:K]
    C=mul([0]+[-v for v in expc(-1,K)[1:]],R,K)
    eta=mul(expc(S.Rational(1,3),K),inv([S.Rational(1,2)**j/factorial(j) if j%2==0 else 0 for j in range(K+1)],K),K)
    A=mul(eta,mul(B,[1]+[-v for v in C[1:]],K),K)
    return I,B,A

def moment(m,k):
    if k>m+2:return S.S.Zero
    return S.Rational((-1)**k*factorial(m+k+2),4**k*factorial(k)*factorial(m+2-k))

def check_polynomial(M):
    w=S.Symbol('w'); D0=w; D1=w**3+3*w
    for n in range(1,2*M+6,2):
        if n==1:D=D0
        elif n==3:D=D1
        else:
            D=S.expand((w*w+2)*D1-D0);D0,D1=D1,D
        if n>=5:
            m=(n-5)//2
            coeff=S.Poly(S.diff(D,w)/n,w)
            for k in range(m+3):
                assert coeff.nth(2*k)==comb(m+k+2,2*k)
                assert coeff.nth(2*k)*(-1)**k*S.Rational(factorial(2*k),4**k*factorial(k))==moment(m,k)
    print('PASS half-integer saddle polynomial recurrence through m=',M)

K=int(sys.argv[1]) if len(sys.argv)>1 else 12
I,B,A=amplitudes(K)
g=S.Symbol('gamma',positive=True)
d=[S.expand(sum(A[m]*moment(m,j-m)/g**(j-m) for m in range(max(0,(j-1)//2),j+1))) for j in range(K+1)]
assert I[:min(K+1,4)]==[S.Rational(1,4),-S.Rational(1,8),S.Rational(17,48),-S.Rational(35,48)][:K+1]
assert A[:min(K+1,5)]==[1,-S.Rational(1,6),-S.Rational(35,72),S.Rational(755,1296),-S.Rational(29375,31104)][:K+1]
expected=[1,-S.Rational(1,6)-3/(2*g),-S.Rational(35,72)+1/(2*g)+3/(4*g*g),S.Rational(755,1296)+175/(72*g)-5/(8*g*g)]
for i in range(min(K+1,len(expected))):assert S.simplify(d[i]-expected[i])==0
check_polynomial(max(20,K))
for j in range(K+1):print('d_%d ='%j,d[j])
print('PASS independent formal recurrence through order',K)
