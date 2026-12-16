#!/usr/bin/env python3
"""Exact all-length rational functions for fixed active-site defects.
Requires SymPy. Run python3 defects68.py K (default 5).
Arithmetic is in Q(C), where z=(C-1)/C^2, so equality is exact,
not a truncated z-series comparison.
"""
from collections import defaultdict
from math import comb
import sys
from sympy import QQ
from sympy.polys.fields import field

K=int(sys.argv[1]) if len(sys.argv)>1 else 5
R,C=field('C',QQ)
z=(C-1)/C**2
zero=R.zero; one=R.one

def conv(a,b,n):
    return [sum((a[i]*b[j-i] for i in range(j+1) if i<len(a) and j-i<len(b)),zero) for j in range(n+1)]
def scale(a,c): return [c*x for x in a]
def plus(a,b): return [x+y for x,y in zip(a,b)]
def inv(a,n):
    assert a[0]
    b=[1/a[0]]
    for i in range(1,n+1):
        b.append(-sum((a[j]*b[i-j] for j in range(1,min(i+1,len(a)))),zero)/a[0])
    return b
def hp(a,d):
    return a[0] if d==0 else sum((comb(d-1,j-1)*a[j] for j in range(1,d+1)),zero)

# P boundary by independent finite forest recurrence.
F=[{(0,0):1}]
for n in range(1,K+1):
    out=defaultdict(int)
    for a in range(n):
        for (u,l),v in F[a].items():
            for (w,L),v2 in F[n-1-a].items():
                for d in range(w+1 if l else 1):
                    out[u+w+1-d,L+1]+=v*v2*(comb(d+l-1,l-1) if l else 1)
    F.append(dict(out))

def psmall(b,d,j):
    return sum((v*z**n*comb(l,j) for n in range(b,b+d) for (s,l),v in F[n].items() if n-s==b and l>=j),zero)

# G[d][j] = [q^d w^j] G(z,q;1+w), d+j<=K.
G=[[C*(C-1)**j for j in range(K+1)]]
A=[C]
for d in range(1,K+1):
    k=K-d
    e=[sum((hp(G[i],m)*psmall(d-i-m,m,j)
             for m in range(1,d+1) for i in range(d-m+1)),zero) for j in range(k+1)]
    h=sum((hp(G[i],d-i) for i in range(d)),zero)
    base=[sum((A[i]*G[d-i][j] for i in range(1,d)),zero)+h*G[0][j]-e[j] for j in range(k+1)]
    gd0=z*C*base[0]/(1-z*C**2)
    A.append(gd0+h)
    base=plus(base,scale(G[0][:k+1],gd0))
    zg0=[z*G[0][j]+(z*G[0][j-1] if j else zero) for j in range(k+1)]
    G.append(conv(zg0,base,k))
    assert G[-1][0]==gd0

# Semi-Baxter walks, red x>=0, blue y>=0, defects h>=0.
# Small-y truncations of U_{r,h}: n=r+h+y.
W=[{(0,0,0):1}]
for n in range(1,2*K+2):
    out=defaultdict(int)
    for (r,y,h),v in W[-1].items():
        for d in range(min(r,K-h)+1): out[r-d,y+1,h+d]+=v
        for b in range(1,y+1): out[r+b,y+1-b,h]+=v
    W.append(dict(out))

Y=[C]
for d in range(1,K+1):
    Y.append(((1-z)*Y[-1]-(1 if d==1 else 0)+z*sum((Y[i]*Y[d-i] for i in range(1,d)),zero))/(1-2*z*C))

# Boundary evaluated at Y(q), truncated to the degree needed for [q^K].
# r+h=s contributes q^s to S(q,Y(q)).
U={}; B=[zero]*(K+1)
for s in range(K):
    k=K-1-s
    yy=Y[:k+1]; zy=scale(yy,z)
    den=scale(zy,-1); den[0]+=1
    rec=inv(den,k)
    iy=inv(yy,k)
    powy=[[one]+[zero]*k]
    powiy=[[one]+[zero]*k]
    for i in range(K+1):
        powy.append(conv(powy[-1],yy,k)); powiy.append(conv(powiy[-1],iy,k))
    for h in range(s+1):
        r=s-h
        num=[one if s==0 else zero]+[zero]*k
        for d in range(1,h+1):
            num=plus(num,conv(zy,U[r+d,h-d],k))
        for b in range(1,r+1):
            small=[zero]*(k+1)
            for j in range(b):
                n=r-b+h+j
                cnt=W[n].get((r-b,j,h),0)
                small=plus(small,scale(powy[j],cnt*z**n))
            sub=plus(U[r-b,h][:k+1],scale(small,-1))
            num=plus(num,scale(conv(powiy[b-1],sub,k),z))
        U[r,h]=conv(num,rec,k)
        for j,v in enumerate(U[r,h]): B[s+j]+=v

# S(1,1)=(Y-q - q(Y-1) S(q,Y))/(1-q)
Ym=Y[:]; Ym[0]-=1
product=conv(Ym,B,max(0,K-1))
num=Y[:]
if K: num[1]-=1
for j in range(1,K+1): num[j]-=product[j-1]
S=[]
for j in range(K+1):
    S.append(num[j]+(S[-1] if j else zero))
    equal=G[j][0]==S[j]
    print('defect',j,'equal:',equal, 'GF:',G[j][0],flush=True)
    assert equal
print('All comparisons are identities in Q(C), not coefficient tests.')
