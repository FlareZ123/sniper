#!/usr/bin/env python3
# Exact rational O-sequence boundary test (Agent46's inequality).
import math
Q=4096

def moments(d,b):
    p=[1]*(d+1);q=[1]*(d+1)
    for i in range(1,d+1):p[i]=p[i-1]*b;q[i]=q[i-1]*Q
    w=[math.comb(j+4,4)*p[j]*q[d-j] for j in range(d+1)]
    return sum(w),sum(j*v for j,v in enumerate(w)),sum(j*(j+1)*v for j,v in enumerate(w))

def pass_cell(d,a,b):
    z,m,s=moments(d,b)
    if not m:return True
    if 2*m*m<=s*z:num,den=s*z-m*m,z*z
    else:num,den=s*s,4*m*m
    return num*(Q-a)**2<den*(d*(Q-a)**2+Q*Q)

with open('oseq-bounds.txt','w') as f:
 for d in range(1,51):
    a=0
    while a<3796 and pass_cell(d,a,min(3796,a+16)):a=min(3796,a+16)
    while a<3796 and pass_cell(d,a,a+1):a+=1
    b=3796
    while b>a and pass_cell(d,max(a,b-16),b):b=max(a,b-16)
    while b>a and pass_cell(d,b-1,b):b-=1
    print(d,a,b,file=f)
