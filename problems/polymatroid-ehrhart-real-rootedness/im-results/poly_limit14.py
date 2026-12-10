"""Exact Bernstein positivity certificate for three infinite rank-two independence families.
Python >=3.8, standard library only. All calculations, including the tail, are exact.
"""
from math import comb, factorial
from fractions import Fraction
from hashlib import sha256
import sys
if hasattr(sys, 'set_int_max_str_digits'): sys.set_int_max_str_digits(0)


def mul_linear(p,a):
    z=[0]*(len(p)+1)
    for i,x in enumerate(p): z[i]+=x; z[i+1]+=a*x
    return z


def rows(offset,n):
    R=[[1]]
    for i in range(n): R.append(mul_linear(R[-1],offset-i))
    return R


def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
      for j,y in enumerate(q): z[i+j]+=x*y
    return z


def polys(K,D,x):
    B=rows(-3,K); C=rows(D-1,D+K+2)
    den=factorial(K)*factorial(D+K+2)
    N=2*K+D
    out=[[0]*(N+1) for _ in range(3)]
    for k in range(K+1):
      for e in range(2):
       for r in range(min(k,3-e)+1):
        for i in range(r+1):
         u=k-r; v=D-1+k+r+e-i; shift=1-e+i
         divisor=factorial(u)*factorial(v)
         assert den%divisor==0
         w=(den//divisor)*comb(3,i)*factorial(D)
         p=mul(B[u],C[v]); assert len(p)+shift<=N+1
         for j in range(min(k,2)+1):
          z=w*x**(k-j)*factorial(k)//factorial(k-j)
          for t,c in enumerate(p): out[j][t+shift]+=z*c
    return den,out


def bern_scaled(p,d0):
    N=len(p)-1
    fact=[factorial(i) for i in range(N+1)]
    a=[p[j]*d0**(N-j)*fact[j]*fact[N-j] for j in range(N+1)]
    return [sum(a[j]*comb(i,j) for j in range(i+1)) for i in range(N+1)]


def polyval(p,t):
    z=Fraction(0)
    for a in reversed(p): z=z*t+a
    return z


def hcoef(d,D,k):
    v=0
    for e in range(2):
      for r in range(min(k,3-e)+1):
       for i in range(r+1):
        u=k-r; w=D-1+k+r+e-i
        if k+e<=d-3+i and k+r+e<=d+i and u<=d-3 and 0<=w<=d+D-1:
         v+=comb(3,i)*comb(d-3,u)*comb(d+D-1,w)
    return v


def direct(d,D,K,x,j):
    # D! d^(-D) times jth derivative wrt y of R(y/d^2), truncated at K.
    return sum(Fraction(factorial(D)*hcoef(d,D,k)*factorial(k)*x**(k-j),factorial(k-j)*d**(D+2*k)) for k in range(j,K+1))


def certify(D,K,x,d0):
    assert d0>=K+4 and x<0
    den,(P0,P1,P2)=polys(K,D,x)
    for d in [d0,d0+17]:
        for j,P in enumerate([P0,P1,P2]):
            assert polyval(P,Fraction(1,d))/den==direct(d,D,K,x,j)
    # Bernstein coefficients strictly positive for polynomial 10^22(S0*S2-S1^2)-1.
    Q=[10**22*(a-b) for a,b in zip(mul(P0,P2),mul(P1,P1))]
    Q[0]-=den**2
    B=bern_scaled(Q,d0)
    assert min(B)>0
    # Unnormalized scaling factor <= (1+D/d0)^D < 4.
    assert Fraction(d0+D,d0)**D<4
    # Uniform derivative majorant U_j, using 2^k/[k! (D+k)!] times D!.
    def U(k,j): return Fraction(factorial(D)*2**k*(-x)**(k-j),factorial(k-j)*factorial(D+k)) if k>=j else 0
    # From k=K+1 onwards, successive ratio <= 1/2 for all three j.
    assert 4*(-x)<=(K)*(D+K+2)
    for j in range(3):
        assert 4*sum(U(k,j) for k in range(K+1))<10**11
        assert 8*U(K+1,j)<Fraction(1,10**40)
    # Product error <=4*M*E+2*E^2 < 10^-22, M=10^11, E=10^-40.
    assert 4*10**11*Fraction(1,10**40)+2*Fraction(1,10**80)<Fraction(1,10**22)
    print(f'D={D}, K={K}, x={x}, d0={d0}; {len(B)} positive Bernstein coefficients; '
          f'min sign positive, max bit length {max(v.bit_length() for v in B)}')
    print('  Bernstein-vector sha256:',sha256(('\n'.join(map(str,B))+'\n').encode()).hexdigest())
    print('  two independent direct coefficient evaluations, derivative and tail bounds PASS')

if __name__=='__main__':
    certify(27,80,-291,5000)
    certify(28,85,-308,1800)
    certify(29,90,-325,1200)
