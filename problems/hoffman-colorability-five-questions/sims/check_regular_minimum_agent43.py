"""Exact integer check for the 36-vertex Hoffman-colorable graph."""
from itertools import product

H = list(product(range(6), range(2)))
R = {(0,0),(1,0),(1,1),(3,0)}
T = {(0,1),(3,1),(5,0),(5,1)}
def add(a,b):
    return ((a[0]+b[0])%6,(a[1]+b[1])%2)
assert not ({add(a,b) for a in R for b in R} & T)
idx = {x:i for i,x in enumerate(H)}
n=36
A=[[0]*n for _ in range(n)]
for u,v,D in [(0,1,R),(1,2,R),(0,2,T)]:
    for x in H:
        for d in D:
            i,j=12*u+idx[x],12*v+idx[add(x,d)]
            A[i][j]=A[j][i]=1
assert all(sum(row)==8 for row in A)
def mul(X,Y):
    return [[sum(a*b for a,b in zip(row,col)) for col in zip(*Y)] for row in X]
B=mul(A,A)
C=mul(B,A)
assert all(C[i][i]==0 for i in range(n))
assert all(C[i][j]+2*B[i][j]-8*A[i][j]==16 for i in range(n) for j in range(n))
# The polynomial identity gives all nonprincipal eigenvalues in {-4,0,2}.
# Connectedness follows from multiplicity one of 8.
# trace and trace(A^2) yield multiplicities 10,9,16.
assert 8+16*2-10*4==0
assert 8**2+16*2**2+10*4**2==n*8
assert 1+16+10+9==n
print("PASS: exact 36-vertex Hoffman witness, degree 8, spectrum 8, 2^16, 0^9, (-4)^10")

# Verify constants in the final order-33 analytic obstruction.
from fractions import Fraction
r,n=4,33
a=Fraction(2,3)
d=2*r*(r-2*a)+r*a*a
t=3*r*(2*r-a)**2
assert d==Fraction(208,9) and t/n==Fraction(176,9)
assert 2*t/n-d==16
assert 2*r*(r-4)+4*r==16 # d at a=2
assert 5*(11*4-4**2)**2 < 4**6
print("PASS: exact final order-33 obstruction constants")
