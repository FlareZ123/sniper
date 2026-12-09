#!/usr/bin/env python3
# Exact rational verification of the power-basis defect formula and witness.
from math import comb, factorial, gcd
from fractions import Fraction as Q

def a(r):
    return [comb(r+1, 2*j)*factorial(2*j)//factorial(j) if 2*j<=r+1 else 0 for j in range(7)]
def d(r):
    base=a(r-1)
    return [sum(base[i]*2**i*comb(i,j-i) for i in range((j+1)//2,j+1)) for j in range(7)]
def e(root,base):
    out=[1]+[root*base[j-1]//j for j in range(1,7)]
    assert all(j*out[j]==root*base[j-1] for j in range(1,7))
    return out
def v(r,f):
    log=[0]*7
    for j in range(1,7): log[j]=j*f[j]-sum(log[i]*f[j-i] for i in range(1,j))
    return [r]+log[1:]
def inv(a):
    n=len(a);b=[[Q(x) for x in row]+[Q(int(i==j)) for j in range(n)] for i,row in enumerate(a)]
    for i in range(n):
        p=next(j for j in range(i,n) if b[j][i]);b[i],b[p]=b[p],b[i]
        q=b[i][i];b[i]=[x/q for x in b[i]]
        for j in range(n):
            if i!=j:
                q=b[j][i];b[j]=[x-q*y for x,y in zip(b[j],b[i])]
    return [row[n:] for row in b]
P=inv(list(map(list,zip(*(v(r,a(r)) for r in range(1,8))))))
def power(r,f):
    p=[sum(x*y for x,y in zip(row,v(r,f))) for row in P]
    return [sum(i**j*p[i-1] for i in range(1,8)) for j in range(1,8)]
def expected(r,x,U,w):
    b=Q(-20*U,7)
    return [r*x**(j-1) for j in range(1,5)]+[r*x**4+b,r*x**5+b*Q(1204*x-1131,420),r*x**6+b*(Q(76440*x*x-152215*x+158889,13860)-Q(476*w,55))]
for r in range(1,9):
    assert power(r,a(r))==[r**j for j in range(1,8)]
    assert power(r,d(r))==expected(r,2*r-3,r*(r-1)*(r-2)*(r-3),0)
Es={6:e(72,a(5))};Es[7]=e(126,d(6));Es[8]=e(240,Es[7])
for r,x,U,w in [(6,11,1080,1),(7,17,7560,4),(8,29,75600,16)]:
    assert power(r,Es[r])==expected(r,x,U,w)
H=inv([[20160,0,14520],[0,240,120],[0,0,7800]])
def hv(b,x,U=0,w=0):
    vec=[b,b*x,65*b*x*x-102*U*w]
    return [sum(i*j for i,j in zip(row,vec)) for row in H]
# Membership of all ordinary generators follows from the congruence proof;
# checking one complete period of 2*3*5*7 times 8 also checks the formula.
for r in range(4,4+2520):
    x=2*r-3;b=r*(r-1)*(r-2)*(r-3)*x//gcd(x,r)
    assert all(z.denominator==1 for z in hv(b,x))
for r,x,er,U,w,d0,a0,expect in [(7,11,6,1080,1,7,-5,(1613,4,57)),(10,17,7,7560,4,1,-1,(1484,47,36)),(16,29,8,75600,16,14,-8,(1120,60,10))]:
    assert x*a0+r*d0+er==0
    b=r*(r-1)*(r-2)*(r-3)*d0+U
    assert [int(z%1*m) for z,m in zip(hv(b,x,U,w),(1820,65,65))]==list(expect)
assert Q(476,55)*Q(13860,76440)==Q(102,65)
# r, signed A_(2r-3), signed D_r, signed exceptional component
witness=[(4,-32,40,0),(5,5,-7,0),(6,28,-42,0),(7,7,13,-28),(10,-1,1,1),(8,-16,26,0),(9,-9,15,0),(11,11,-19,0),(12,-4,7,0)]
parts={1:[0]*7,-1:[0]*7}
for r,ac,dc,ec in witness:
    x=2*r-3;er={7:6,10:7,16:8}.get(r,0)
    assert x*ac+r*dc+er*ec==0
    for mult,col in [(ac,v(x,a(x))),(dc,v(r,d(r)))]+([(ec,v(er,Es[er]))] if er else []):
        if mult:
            p=parts[1 if mult>0 else -1]
            for i,z in enumerate(col):p[i]+=abs(mult)*z
assert parts[1]==parts[-1] and parts[1][0]==1268
print('Power-basis defect identities, exceptional residues and witness verified.')
print(parts[1])
