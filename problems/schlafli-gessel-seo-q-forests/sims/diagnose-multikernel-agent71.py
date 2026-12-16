#!/usr/bin/env python3
"""Synthetic compact-perturbation example for the multiple-kernel theorem.
This is a numerical diagnostic only, not a q-SGS singularity certificate.
Requires mpmath. The rank-three kernel is known algebraically.
"""
import mpmath as mp
mp.mp.dps = 180
p = mp.mpf('0.6')
a = [p, p**5, p**9]
r = len(a)
# V_j(i)=(-a_j)^i. B=G-GV (V^T G V)^(-1) V^T G.
Gvgram = mp.matrix(r)
for i in range(r):
    for j in range(r):
        Gvgram[i,j] = (1 + mp.fsum(p**(k*k)*((-a[i])**k+(-a[j])**k) for k in range(1,80)))/(1-a[i]*a[j])
Vgram = mp.matrix([[1/(1-x*y) for y in a] for x in a])
Q = [None]*r
for j in reversed(range(r)):
    v = mp.matrix([int(i==j) for i in range(r)])
    for k in range(j+1,r):
        v -= Q[k]*(Q[k].T*Vgram*v)[0]
    Q[j]=v/mp.sqrt((v.T*Vgram*v)[0])
C = mp.fprod(1-p**(2*k) for k in range(1,700))
T = lambda x: mp.fprod(1+p**(2*k+1)*x for k in range(700))
constants=[]
for j in range(r):
    c=Q[j][j]
    constants.append(c*c*C*T(-a[j])**2/(1-a[j]**2)*mp.fprod(((a[i]-a[j])/(1-a[i]*a[j]))**2 for i in range(j)))
for N in (6,10,14,18,22):
    G=mp.matrix([[p**((i-j)**2) for j in range(N)] for i in range(N)])
    W=mp.matrix([[mp.fsum(p**((i-k)**2)*(-x)**k for k in range(i+80)) for x in a] for i in range(N)])
    B=G-W*Gvgram**-1*W.T
    e=mp.eigsy(B,eigvals_only=True)
    ratio=[e[r-1-j]/(constants[j]*a[j]**(2*N)) for j in range(r)]
    print(N, *(mp.nstr(x,12) for x in ratio))
