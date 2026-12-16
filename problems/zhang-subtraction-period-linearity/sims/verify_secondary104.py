#!/usr/bin/env python3
"""Finite exact certificates for the c=46 (mod 84) theorem.
Uses only the Python standard library and literal legal-move mex.
Run without -O. All parameter induction is in the accompanying proof.
"""
from verify_fronts104 import L, R, S, mex

A_DATA=('012340123201','0123401232015320101234012','320101234012')
B_DATA=('340123201012','340123201012450123201012340123201012340123201012345423201010145323232010101454232320101014532323201010145323232010145401232010123','401232010123')
def profile(data,x):
    a,b,e=data
    return int(a[x%12] if x<0 else b[x] if x<len(b) else e[(x-len(b))%12])
def A(x):return profile(A_DATA,x)
def B(x):return profile(B_DATA,x)
def F(i,x):return A(x) if x<60 else B(x-(128+48*(i-33)))
assert len(A_DATA[1])==25 and len(B_DATA[1])==129
for f,d in ((A,3),(B,51)):
    for x in range(-72,180):
        assert f(x)==mex([f(x+d)]+[f(x-s) for s in S]),(d,x)
for x in range(25,37):assert A(x)==B(x-128)
for x in range(-12,0):assert A(x)==B(x+1-128+360)
# The last equality checks the seam mod 12 using an upper-tail representative.

def g(c,N):
    a=bytearray(N)
    for i in range(1,N):
        b=0
        for s in (*S,c):
            if s<=i:b|=1<<a[i-s]
        a[i]=((~b)&(b+1)).bit_length()-1
    return a

def periodic_guard(w,J,b=32):
    return all(w[x]==w[x+12] for x in range(J-b,J+b))
def cyclic_count(w,f):
    d=w+w[:len(f)-1] if len(f)>1 else w
    return sum(d[i:i+len(f)]==f for i in range(len(w)))

def formula(m):
    c=84*m+46;k,r=divmod(m,4)
    if m==0:return 168,38
    u=(27*k+(3,10,16,23)[r])*c+65*k+(-78,-49,-71,-42)[r]
    return u,u-10

def positions(m):
    c=84*m+46;C=c+3;t=m-10
    O=(21+5*t)*c+179*t+809
    D=O-c
    j=33+(C-278)//48
    n=lambda i:D+i*c+864+3*i-12
    H=n(j+1)
    return c,C,t,D,j,H,n

# Stage 1: the one reference seed, its next 34 padded rows, and moving-row anchor.
c,C,t,D,j,H,n=positions(40)
# W34 prefix needed for moving anchor; compute full W34 for pad transfer.
a=g(c,D+35*c);w=[a[D+i*c:D+(i+1)*c] for i in range(35)]
assert w[0]==bytes(L(4,y-77) if y<527 else R(4,y-77-84*t) for y in range(c))
assert all(periodic_guard(z,1572) for z in w)
assert a[n(33):n(34)]==bytes(F(33,x) for x in range(-12,C-12))
print('PASS: 35 first-stage reference rows and exact moving anchor')

# Stage 2: four terminal seed templates and finite checks.
for m in range(40,44):
    c,C,t,D,j,H,n=positions(m)
    u,v=formula(m);D2=H-c
    a=g(c,D2+9*c)
    w=[a[D2+i*c:D2+(i+1)*c] for i in range(9)]
    assert w[0]==bytes(F(j,y-9) for y in range(c)),m
    assert all(periodic_guard(z,500) for z in w),m
    i,x=divmod(u-D2,c)
    assert (i,x)==((3,56),(4,71),(3,32),(3,44))[m%4]
    assert divmod(v-D2,c)==(i,x-10)
    p=c+20
    for seq,L0,f in ((a,u,b'\x01\x04'),(bytes(z!=0 for z in a),v,b'\x00\x01\x01\x01\x00')):
        assert seq[L0-1]!=seq[L0+p-1]
        assert seq[L0:L0+c]==seq[L0+p:L0+p+c]
        period=seq[L0:L0+p]
        assert cyclic_count(period,f)==1
        assert cyclic_count(seq[D2+i*c+500:D2+i*c+512],f)==0
    print('PASS: terminal reference m=',m,'j=',j,'L=',u,'W=',v)

# All remaining positive c in the class. A memory-window equality proves all future equality.
# Once a P-periodic tail is established, test every proper divisor to prove least period.
for m in range(40):
    c=84*m+46;p=c+20;u,v=formula(m)
    a=g(c,max(u,v)+p+c)
    for seq,L0 in ((a,u),(bytes(z!=0 for z in a),v)):
        assert seq[L0-1]!=seq[L0-1+p],(m,L0)
        assert seq[L0:L0+c]==seq[L0+p:L0+p+c],(m,L0)
        period=seq[L0:L0+p]
        for d in range(1,p):
            if p%d==0:assert period!=period[d:]+period[:d],(m,L0,d)
print('PASS: all 40 smaller parameters, including m=0 exception; least nim and outcome periods verified')
