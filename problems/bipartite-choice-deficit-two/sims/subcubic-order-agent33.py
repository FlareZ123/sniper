"""Exact rational arithmetic for the Agent33 subcubic high-girth proof."""
from fractions import Fraction as F
from math import factorial
P=F(632121,10**6)
assert sum(F(1,factorial(i)) for i in range(11))+F(1,factorial(11))*F(12,11)<1/(1-P)
q1,q2,q3=F(3,4),F(19,27),F(175,256)
C=q1*q3/q2**2
assert C>1 and q3<q2 and q2>q1*q1
assert (q3/q2)**2/q2/C**3>1
def bound(n,a,m,k=5,b=0):
    r=n-a
    j=((k-1)*max(0,2*n-5*a+b)+2*k-1)//(2*k)
    return q2**r*(q3/q2)**(m-2*r)*C**j
def check(n,a,m,k=5,b=0):
    return bound(n,a,m,k,b)>=P**((n-1)//2)
def moore_max(n,g):
    m=(3*n-1)//2
    while m>=n:
        d=F(2*m,n)
        M=(1+d*sum((d-1)**i for i in range((g-1)//2)) if g%2
           else 2*sum((d-1)**i for i in range(g//2)))
        if M<=n:return m
        m-=1
    return None
assert q1**2*q2**11*q3**12>P**20
for n in range(41,81,2):
    a=(3*n+7)//8
    assert 2*n-5*a>=0 and check(n,a,(3*n-1)//2),n
for n in range(9,41,2):
    m=moore_max(n,9)
    if m is not None:assert check(n,(3*n+7)//8,m),n
for n in range(9,41,2):
    m=moore_max(n,8)
    if m is None:continue
    a=(3*n+7)//8
    if n<=31:a=max(a,5*n//13+1) # Published 2020 enumeration.
    if n==37:
        assert m==55 and a==14
        assert check(n,a,m-1,9) and check(n,a+1,m,9) and check(n,a,m,9,1)
    else:assert check(n,a,m,9),n
fail=[]
for n in range(5,41,2):
    a=(3*n+5)//8 if n in (11,19) else (3*n+7)//8
    m=moore_max(n,5)
    if m is not None and not check(n,a,m):fail.append(n)
assert fail==[5,7,11,13,15,19,21,23,29,37]
x,y,z=F(1,3),F(1,3),F(3,7)
a,b,c,d=1-x-z,1-x-y,1-y,1-z
W=a*b*c*d+x*c*d+y*a*d+z*b*c+y*z+x*y*d+x*z*c
assert W==F(793,1323)<F(3,5)
print("PASS: all residue classes, girth 9 and girth 8, leaf-pair obstruction.")
print("Conservative small girth-5 unresolved orders:",fail)

# Stronger girth-six theorem; exceptional comparisons use analytic exchange arguments.
def by_j(n,a,m,j):
    r=n-a
    return q2**r*(q3/q2)**(m-2*r)*C**j>=P**((n-1)//2)
for n in range(7,41,2):
    a=(3*n+7)//8
    if n<=31:a=max(a,5*n//13+1)
    m=moore_max(n,6)
    if m is None:continue
    if n==7:assert m==7 and by_j(n,a,m,1)
    elif n==15:
        assert (a,m)==(6,22) and check(n,7,22,7)
        assert by_j(n,a,19,0) and by_j(n,a,20,1) and by_j(n,a,21,2) and by_j(n,a,22,2)
    elif n==23:
        assert (a,m)==(9,34) and check(n,10,34,7) and check(n,a,33,7) and by_j(n,a,34,2)
    elif n==37:
        assert (a,m)==(14,55) and check(n,15,55,7) and check(n,a,54,7) and check(n,a,55,7,1)
    else:assert check(n,a,m,7),n
print("PASS: strengthened girth-six theorem (published census plus new analytic exchanges).")
