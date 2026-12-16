#!/usr/bin/env python3
"""Exact rational disk closure certificate for subcubic SP graphs at R=83/50.
No external numerical libraries in the checker. Disk data are integer ten-thousandths.
"""
from fractions import Fraction as Q
from math import isqrt, comb
from functools import lru_cache
import sys

R=Q(83,50)
# Complex rational pairs.
def cadd(a,b):return a[0]+b[0],a[1]+b[1]
def cneg(a):return -a[0],-a[1]
def csub(a,b):return cadd(a,cneg(b))
def cmul(a,b):return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def cscale(a,t):return a[0]*t,a[1]*t
def conj(a):return a[0],-a[1]
def norm2(a):return a[0]*a[0]+a[1]*a[1]
def normup(a):
    z=norm2(a)*10**12
    h=isqrt((z.numerator+z.denominator-1)//z.denominator)
    if h*h<z:h+=1
    return Q(h,10**6)
def csum(xs):
    r=(Q(0),Q(0))
    for x in xs:r=cadd(r,x)
    return r

# Strict positivity of quartic on [0,1] via exact Bernstein subdivision.
def bernstein(p):
    return tuple(sum((p[j]*Q(comb(i,j),comb(4,j)) for j in range(i+1)),Q(0)) for i in range(5))
def positive(b,depth=8):
    if min(b)>0:return True
    if max(b)<=0 or b[0]<=0 or b[-1]<=0 or depth==0:return False
    rows=[b]
    for _ in range(4):rows.append(tuple((a+c)/2 for a,c in zip(rows[-1],rows[-1][1:])))
    return positive(tuple(x[0] for x in rows),depth-1) and positive(tuple(x[-1] for x in rows[::-1]),depth-1)

def check(w,delta,disc):
    cx,cy,r0=disc;c=(Q(cx,10000),Q(cy,10000));r=Q(r0,10000);C=normup(c);M=C+r
    if norm2(c)>r*r or norm2(csub((Q(1),Q(0)),c))>r*r or M*M>=R:return False
    e=cscale(conj(w),-1/R**2)
    # Multiplication by e=-1/w and the linked product e*x*y.
    if normup(csub(cmul(e,c),c))+C*delta/R**2+r/R>=r:return False
    if normup(csub(cmul(e,cmul(c,c)),c))+C*C*delta/R**2+(2*C*r+r*r)/R>=r:return False
    # F_w(z,z)=[2w^2 z+(w-1)z^2]/[w^4+w z^2]. Substitute z=c+r t.
    w2=cmul(w,w);w4=cmul(w2,w2);z=(c,(r,Q(0)),(Q(0),Q(0)))
    z2=(cmul(c,c),cscale(c,2*r),(r*r,Q(0)))
    D=[cadd(w4 if j==0 else (Q(0),Q(0)),cmul(w,z2[j])) for j in range(3)]
    P=[csub(cadd(cscale(cmul(w2,z[j]),2),cmul(csub(w,(Q(1),Q(0))),z2[j])),cmul(c,D[j])) for j in range(3)]
    H=[csub(cscale(csum(cmul(D[i+j],conj(D[i])) for i in range(3-j)),r*r),csum(cmul(P[i+j],conj(P[i])) for i in range(3-j))) for j in range(3)]
    assert H[0][1]==0
    # Uniform perturbation loss in H for |w-w0|<=delta and |z|<=M.
    Dmax=R**4+R*M*M; Nmax=2*R*R*M+(R+1)*M*M; Pmax=Nmax+C*Dmax
    dD=(4*R**3+M*M)*delta;dP=(4*R*M+M*M)*delta+C*dD
    eps=2*r*r*Dmax*dD+2*Pmax*dP
    h0=H[0][0]-eps;h1=H[1];h2=H[2]
    # Four rational charts of the unit t-circle: i^j*(1-s^2+2is)/(1+s^2).
    # Multiply H-eps by (1+s^2)^2 to obtain a quartic.
    for _ in range(4):
        a,b=h1;d,f=h2
        p=(h0+2*a+2*d,-4*b-8*f,2*h0-12*d,-4*b+8*f,h0-2*a+2*d)
        if not positive(bernstein(p)):return False
        h1=(-b,a);h2=(-d,-f)
    return True

def midpoint(sign,i,N):
    s=Q(2*i+1,2*N);d=1+s*s
    return R*sign*(1-s*s)/d,2*R*s/d

# Disk certificate selected by an exploratory optimization, not used in verification.
DISKS = [(1504, 0, 9269), (1341, 700, 9409), (1024, 1135, 9668), (706, 1374, 9912), (418, 1501, 10120), (130, 1504, 10319), (-124, 1452, 10490), (-527, 919, 10773), (-689, 772, 10890), (-869, 428, 11035), (-987, 121, 11139), (-1015, 118, 11169), (-1094, -396, 11271), (-1096, -515, 11294), (-1092, -632, 11319), (-1110, -322, 11325), (-1078, -684, 11353), (-1069, -664, 11357), (-1037, -728, 11339), (-1005, -784, 11321), (-972, -833, 11304), (-915, -935, 11265), (-867, -1009, 11234), (-834, -1047, 11215), (-802, -1083, 11196), (-770, -1116, 11178), (-714, -1187, 11139), (-649, -1268, 11092), (-617, -1298, 11071), (-585, -1328, 11050), (-553, -1357, 11029), (-525, -1380, 11011), (-520, -1379, 11010), (-518, -1377, 11010), (-524, -1374, 11014), (-536, -1368, 11020), (-468, -1415, 10949), (-430, -1442, 10905), (-394, -1468, 10860), (-355, -1494, 10813), (-292, -1530, 10743), (-199, -1575, 10642), (-150, -1601, 10581), (-97, -1627, 10516), (-39, -1652, 10446), (80, -1689, 10316), (161, -1712, 10221), (236, -1732, 10131), (318, -1749, 10034), (466, -1761, 9873), (567, -1767, 9755), (674, -1765, 9631), (838, -1744, 9450), (963, -1720, 9306), (1130, -1668, 9119), (1275, -1608, 8954), (1444, -1515, 8763), (1605, -1398, 8578), (1759, -1256, 8400), (1903, -1085, 8232), (2035, -877, 8077), (2124, -682, 7972), (2196, -458, 7885), (2238, -218, 7834), (2252, 0, 7817)]
RUNS = [[(0, 0), (50, 1), (151, 2), (252, 3), (353, 4), (454, 5), (556, 6), (659, 7), (763, 8), (867, 9), (973, 10), (1080, 11), (1188, 12), (1298, 13), (1409, 14), (1523, 15), (1638, 16), (1756, 17), (1876, 18), (1999, 19), (2125, 20), (2254, 21), (2387, 22), (2524, 23), (2665, 24), (2810, 25), (2961, 26), (3116, 27), (3278, 28), (3446, 29), (3622, 30), (3805, 31), (3997, 32)], [(0, 64), (50, 63), (151, 62), (252, 61), (353, 60), (454, 59), (556, 58), (659, 57), (763, 56), (867, 55), (973, 54), (1080, 53), (1188, 52), (1298, 51), (1409, 50), (1523, 49), (1638, 48), (1756, 47), (1876, 46), (1999, 45), (2125, 44), (2254, 43), (2387, 42), (2524, 41), (2665, 40), (2810, 39), (2961, 38), (3116, 37), (3278, 36), (3446, 35), (3622, 34), (3805, 33), (3997, 32)]]

def verify(N,disks,runs):
    total=0
    for sign,chart in zip((1,-1),runs):
        assert chart[0][0]==0
        for j,(start,index) in enumerate(chart):
            end=chart[j+1][0] if j+1<len(chart) else N
            assert 0<=start<end<=N and 0<=index<len(disks)
            for i in range(start,end):
                assert check(midpoint(sign,i,N),R/N,disks[index]),(sign,i,index)
                total+=1
    assert total==2*N
    print('PASS exact disk closure on all',total,'upper-semicircle arcs')

if __name__=='__main__':
    verify(4096,DISKS,RUNS)
