#!/usr/bin/env python3
"""Exact formal Taylor series of the ellipse Fourier system at the circle.
Truncation through power p is exact because q_k starts at r^k, A(0)=I.
No claim about remainders without the analytic weighted inverse theorem.
"""
from fractions import Fraction as F
import sys

def mul(a,b,p):
    return [sum((a[i]*b[k-i] for i in range(k+1)),F(0)) for k in range(p+1)]
def series(p):
    b=[F(1),F(1,2)]
    for k in range(1,3*p+2):b.append(b[-1]*F(2*k-1,2*k+2))
    q=[[F(0)]*(p+1) for _ in range(2*p+1)];q[0][0]=F(1)
    for k in range(1,p+1):q[k][k]=-b[k]
    for k in range(p+1):
        for m in range(1,(p-k)//2+1):q[k][2*m+k]+=b[m]*b[m+k]
    h=[[F(0)]*(p+1) for _ in range(p+1)];h[0][0]=F(1)
    for d in range(1,p+1):
        for i in range(1,p+1):
            v=-F(16*i*i-1,4*i*i-1)*q[i][d]
            for j in range(1,p+1):
                for k in range(1,d+1):
                    v-=(F(16*i*i-1,4*(i+j)**2-1)*q[abs(i-j)][k]+F(16*i*i-1,4*(i-j)**2-1)*q[i+j][k])*h[j][d-k]
            h[i][d]=v
    assert all(not h[i][d] for i in range(1,p+1) for d in range(p+1) if d<i or (d-i)%2)
    return h
if __name__=='__main__':
    p=int(sys.argv[1]) if len(sys.argv)>1 else 5
    h=series(p)
    for i in range(1,p+1):print('h_%s:'%i, ' + '.join(str(v)+'*r^'+str(k) for k,v in enumerate(h[i]) if v))
