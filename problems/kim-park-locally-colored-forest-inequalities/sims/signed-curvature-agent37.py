#!/usr/bin/env python3
"""Independent exact check: signed log-convexity, ratio curvature, scalar cutoffs."""
from fractions import Fraction as Q
from math import factorial

N=1000
f=[1]+[0]*N
t=[0]*(N+1)
D=[0]*(N+1)
for n in range(1,N+1):
    p=sum(f[i]*f[n-1-i] for i in range(n//2))
    if n%2:
        x=f[(n-1)//2]
        p+=x*(x+1)//2
    t[n]=p
    D[n]=sum(i*t[i] for i in range(1,n+1) if n%i==0)
    z=sum(D[i]*f[n-i] for i in range(1,n+1))
    assert z%n==0
    f[n]=z//n

for name,c,start,fail,curv in [
    ('forest',f,1,{},[4]),
    ('tree',t,2,{3:-2,5:-21,7:-21},[4,6,8,10,12])]:
    det={n:c[n-1]*c[n+1]-c[n]**2 for n in range(start,N)}
    assert {n:z for n,z in det.items() if z<=0}==fail
    K={n:c[n-2]*c[n-1]*c[n+1]-2*c[n-2]*c[n]**2+c[n-1]**2*c[n] for n in range(start+1,N)}
    assert [n for n,z in K.items() if z>0]==curv
    assert all(z!=0 for z in K.values())
    print(name,len(det),len(K),curv)

R=Q(1,3)
J=6
z=4*R*R
S=z**(J+1)/(1-z)
L=S*(J+1+z/(1-z))
M=S*((J+1)**2+2*(J+1)*z/(1-z)+z*(1+z)/(1-z)**2)
b1=sum((2*n+1)*f[n]*R**(2*n+1) for n in range(J+1))+2*sum(n*t[n]*R**(2*n)/(1-R**n) for n in range(1,J+1))+R*(2*L+S)/4+L/(2*(1-R**(J+1)))
b2=sum((2*n+1)*2*n*f[n]*R**(2*n+1) for n in range(J+1))+2*sum(n*t[n]*R**(2*n)*(n*(2-R**n)/(1-R**n)**2-1/(1-R**n)) for n in range(1,J+1))+R*(4*M+2*L)/4+M/(1-R**(J+1))**2
assert b1==Q(465990040533833,479692849360725)<Q(972,1000)
assert b2==Q(19286222775511900534987,9621857458319767786125)<3
r=Q(27,100)
assert r*sum((1+r+r*r)**j/factorial(j) for j in range(5))>1
assert 800*4096*16<2**26
assert 2**32*300**5*81**299<100**299
assert 81*301**5<100*300**5
c=Q(105,8)*(1-Q(26,N))-Q(135,8)*(1+Q(23,N))*(1+Q(30,N))+Q(27,4)*(1-Q(18,N))**3
assert c==Q(348688221,250000000)>1
assert 128*N**6*81**(N-1)<100**(N-1)
assert 81*(N+1)**6<100*N**6
assert 2**36*N**9*81**(N-2)<100**(N-2)
assert 81*(N+1)**9<100*N**9
assert 2*320**3<2**26
print("PASS",b1,b2,c)
