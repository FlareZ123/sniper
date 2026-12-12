#!/usr/bin/env python3
"""Independent exact replay of A57 witnesses and A86 stronger bounds."""
from itertools import accumulate

def G_prefix(N):
    p = [0, 1, 2, 2]
    k = 3
    while len(p) <= N:
        assert 0 < k < len(p)
        n = p[k]
        assert n >= 1
        p += [k] * n
        k += 1
    return p

def a_prefix(r,N):
    p = [0,1,2,2,2]
    k=3
    while len(p)<=N:
        assert k+1<len(p)
        z=p[k+1]-p[max(0,k+1-r)]
        assert z>=1
        p += [k]*z
        k+=1
    return p

g=G_prefix(1024)
T=[0]+list(accumulate(g)) # T(n)=sum g[0:n]
A57=[60,170,107,183,49,60,74,89,106,122,142,162,183,22,23,23,23,23,24,25,25,25,26,27]
for r,n in enumerate(A57,3):
    a=a_prefix(r,n)
    S=sum(a[max(0,n+1-r):n+1])
    M=r if r<5 else g[r-1]
    B=(r-1)*S-(r+1)*M
    assert B>0 and B*B>r*n*n*(r-1)**2,(r,n,S,M,B)
ends=[27,28,29,30,31,32,34,36,38,40,43,46,50,55,61,68,77,88,101,118,140,168,205,254,321,413,543,730,1005,1023]
lo=27
for u in ends:
    B=(lo-1)*(2+T[lo])-(lo+1)*g[u-1]
    assert B>0 and B*B>u**3*(lo-1)**2,(lo,u,B)
    lo=u+1
assert lo==1024
for r in range(26,256):
    S=T[r]+2;M=g[r-1];D=(r-1)*S-r*M
    assert D>0 and D*D>r**3*(r-1)**2,r
# Independently selected smaller-window witnesses with asymmetric defect.
witnesses=[58,169,105,181,49,59,73,89,105,122,141,161,27,22,23,22,23,23,24,24,25,25,26]
for r,n in enumerate(witnesses,3):
    a=a_prefix(r,n); S=sum(a[max(0,n+1-r):n+1]);M=r if r<5 else g[r-1]
    D=(r-1)*S-r*M
    assert D>0 and D*D>r*(r-1)**2*n*n,(r,n,S,M,D)
print('PASS: A57 24 small witnesses + 30 contiguous blocks 27..1023; A86 23 small witnesses and all 230 orders 26..255.')
