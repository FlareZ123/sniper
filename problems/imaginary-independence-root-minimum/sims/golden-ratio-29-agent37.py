#!/usr/bin/env python3
"""Exact 29-vertex golden-ratio imaginary-root witness, standard-library only."""
r=13
m=16
M=[2242,8191,932,2328,4104,255,5161,4351,7287,388,6239,5635,3199,2816,1042,96]
A=[57980,58656,56345,43333,12165,30083,29321,46448,7866,50513,37814,57628,42468,22779,10855,7823]
if not (len(M)==len(A)==m and all(0<=M[i]<(1<<r) and 0<=A[i]<(1<<m) and not (A[i]>>i&1) for i in range(m))
        and all((A[i]>>j&1)==(A[j]>>i&1) for i in range(m) for j in range(m))):
    raise ValueError('invalid graph masks')
adj=[((1<<r)-1)^(1<<i) for i in range(r)]+[(A[i]<<r)|M[i] for i in range(m)]
for i in range(r):
    for j in range(m):
        if M[j]>>i&1: adj[i]|=1<<(r+j)
def cliques(a):
    c=[0]*(len(a)+1)
    def visit(v,k):
        c[k]+=1
        while v:
            bit=v&-v
            v-=bit
            i=bit.bit_length()-1
            visit(v&a[i],k+1)
    visit((1<<len(a))-1,0)
    while c[-1]==0:c.pop()
    return c
c=cliques(adj)
f=[1,0,3,0,1]
q=[1,29,231,719,1171,1167,757,323,88,14,1]
conv=[sum(f[j]*q[i-j] for j in range(len(f)) if 0<=i-j<len(q)) for i in range(len(f)+len(q)-1)]
if c!=conv or c!=[1,29,234,806,1865,3353,4501,4543,3530,2150,1022,365,91,14,1] or cliques(A)!=[1,16,64,70,19,1]:
    raise RuntimeError('exact clique or factor check failed')
print('PASS: 29 vertices, exact clique vector',c)
