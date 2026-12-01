"""Exact rational replay for the symmetric third-order step-weight obstruction."""
from fractions import Fraction
from math import comb, factorial

def values(n):
    N = 3*n+6
    def r(k):
        return min(n,max(0,(k-2)//3))
    T = sum(comb(N,a)*comb(N-a,b)*8**(r(a+b)-r(a))
            for a in range(N+1) for b in range(N-a+1))
    I = Fraction(T,3**N*factorial(N))
    return factorial(5*n+6)*I,30*factorial(3*n+4)*I

A,B = map(list,zip(*(values(n) for n in range(4))))
assert B == [1,Fraction(293875,118098),Fraction(112975,19683),
             Fraction(1140743680,100442349)]
assert B[0]*B[2]-B[1]**2 == Fraction(-6309786325,13947137604)
assert B[1]*B[3]-B[2]**2 == Fraction(-27776110238125,5931020266101)
# Product reduced modulo rho^2+rho+1, represented by (constant,rho).
def mul(a,b):
    return (a[0]*b[0]-a[1]*b[1],
            a[0]*b[1]+a[1]*b[0]-a[1]*b[1])
p=mul((-3,-2),(Fraction(1,2),Fraction(-1,4)))
assert p == (-2,Fraction(-3,4))
assert Fraction(3,27)*(2*p[0]-p[1]) == Fraction(-13,36)
print("exact compact determinants and cyclotomic negative-mode coefficient verified")

# Independent finite raw certificate. The scaled moments are integers.
def scaled_raw(n):
    N=3*n+6
    def r(k):
        return min(n,max(0,(k-2)//3))
    pow8=[8**k for k in range(n+1)]
    T=sum(comb(N,a)*comb(N-a,b)*pow8[r(a+b)-r(a)]
          for a in range(N+1) for b in range(N-a+1))
    return T*(factorial(5*n+6)//factorial(N))

def bareiss_leading_signs(m):
    N=(len(m)+1)//2
    H=[[m[i+j] for j in range(N)] for i in range(N)]
    prev=1
    signs=[]
    for k in range(N):
        p=H[k][k]
        signs.append((p>0)-(p<0))
        if p==0:
            return signs
        for i in range(k+1,N):
            for j in range(i,N):
                q,r=divmod(p*H[i][j]-H[i][k]*H[k][j],prev)
                assert r==0
                H[i][j]=H[j][i]=q
        prev=p
    return signs
assert bareiss_leading_signs([scaled_raw(n) for n in range(119)]) == [1]*59+[-1]
print("raw leading Hankel determinants: positive through 59, negative at 60")

# Concave tent: independently integrate the selected order statistics.
def tent_B(n):
    N=3*n+6
    P=[Fraction(1)]
    for k in range(1,N+1):
        r=min(n,max(0,(k-2)//3))
        P.append(P[-1]*Fraction(k,k+r))
    return Fraction(30,2**N*N*(N-1))*sum(
        comb(N,k)*P[k]*P[N-k] for k in range(N+1))
b=[tent_B(n) for n in range(11)]
assert b[:4]==[1,Fraction(965,3072),Fraction(65775,585728),
               Fraction(1308385,31195136)]
H=[[b[i+j] for j in range(6)] for i in range(6)]
piv=[]
for k in range(6):
    p=H[k][k];piv.append(p)
    for i in range(k+1,6):
        for j in range(k+1,6):
            H[i][j]-=H[i][k]*H[k][j]/p
assert all(x>0 for x in piv[:5])
assert piv[-1]==Fraction(
    -16555198380778974545473947995460078569499868924344829150081650438083599566843495899,
    35826519740343695461575951187470119563183395443559729215716774234652451792079345789855334400)
print("concave tent compact Hankel: exact negative sixth pivot")
