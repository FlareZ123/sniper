#!/usr/bin/env python3
"""Exact 28-vertex golden-ratio imaginary-root witness; standard-library only."""
r=13
m=15
M=[8191,2722,40,4376,3703,1153,3895,3925,11,3415,268,3933,138,4225,2072]
A=[17024,32296,3416,14646,7916,29786,32436,15185,30348,3539,13174,8926,1530,19946,8547]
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
q=[1,28,218,692,1145,1151,751,322,88,14,1]
conv=[sum(f[j]*q[i-j] for j in range(len(f)) if 0<=i-j<len(q)) for i in range(len(f)+len(q)-1)]
if c!=conv or c!=[1,28,221,776,1800,3255,4404,4467,3486,2131,1016,364,91,14,1] or cliques(A)!=[1,15,58,72,25,2]:
    raise RuntimeError('exact clique or factor check failed')
print('PASS: 28 vertices, exact clique vector',c)
