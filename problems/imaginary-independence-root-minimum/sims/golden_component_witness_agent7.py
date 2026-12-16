#!/usr/bin/env python3
"""Independent exact check of the order-77 cap-11 construction."""
rows = [
    (1, 0, 4, (0,1,0,0)),
    (9, 805306368, 2, (0,9,2,0)),
    (11, 35184372088832, 1, (0,11,1,0)),
    (11, 14530386789822496, 1, (-12,9,-9,25)),
    (11, 18014398509414905, 1, (-40,-82,-107,-169)),
    (11, 18014398509481907, 1, (84,-80,210,-175)),
    (11, 36028797018963967, 1, (-33,120,-99,319)),
]
def count(n, g):
    a = [0]*n
    for j in range(1,n):
        for i in range(j):
            if (g >> (j*(j-1)//2+i)) & 1:
                a[i] |= 1<<j
                a[j] |= 1<<i
    c=[0]*(n+1)
    for s in range(1<<n):
        if all((s & ~(a[i]|(1<<i))) == 0 for i in range(n) if (s>>i)&1):
            c[s.bit_count()]+=1
    while len(c)>1 and c[-1]==0:c.pop()
    return c
def rem(c):
    v=c[:]
    while len(v)<4:v.append(0)
    for j in range(len(v)-1,3,-1):
        a=v[j]
        v[j-2]-=3*a
        v[j-4]-=a
        v[j]=0
    return tuple(v[:4])
N=0; C=[1]+[0]*11; Y=[0]*4
for n,g,m,y in rows:
    assert 1<=n<=11 and 0<=g<2**(n*(n-1)//2)
    c=count(n,g);r=rem(c);assert (r[0]-1,*r[1:])==y
    print(n,g,m,c,y)
    N+=n*m
    for j in range(1,len(c)):C[j]+=m*c[j]
    for j in range(4):Y[j]+=m*y[j]
assert N==77 and Y==[-1,0,0,0] and rem(C)==(0,0,0,0)
print("EXACT",N,C)
