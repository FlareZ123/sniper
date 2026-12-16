#!/usr/bin/env python3
"""Replay 205 exact second bands; uses SymPy, not floating point."""
from itertools import combinations
from math import comb, factorial, prod
import sympy as sp
from sympy.polys.rings import ring

R, A, Z = ring("a,z", sp.ZZ)
a, z = sp.symbols("a z")
F = [{(0, 0): 1}]
for n in range(12):
    g = {}
    for (i,u),w in F[-1].items():
        for p in range(i+1):
            c = w*comb(i,p)
            for h in range(i-p+1):
                j=i-p-h+1
                q=(j,u+h)
                g[q]=g.get(q,0)+c*(factorial(i-p+1)//factorial(i-p-h+1))
    F.append(g)
f=[R.from_dict({(u,n-j-u):v for (j,u),v in g.items()})
   for n,g in enumerate(F)]
I=[R.zero]+[R.from_dict({(u+1,n-1-u):v for (j,u),v in F[n].items() if j==1})
            for n in range(1,len(F))]

def det(M):
    if not M:
        return R.one
    M=[row[:] for row in M]
    n,sign,prev=len(M),1,R.one
    for k in range(n-1):
        if not M[k][k]:
            for i in range(k+1,n):
                if M[i][k]:
                    M[i],M[k]=M[k],M[i]
                    sign=-sign
                    break
            else:
                return R.zero
        p=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                M[i][j]=(p*M[i][j]-M[i][k]*M[k][j]).exquo(prev)
            M[i][k]=R.zero
        prev=p
    return sign*M[-1][-1]

def van(L):
    return prod(L[v]-L[u] for v in range(len(L)) for u in range(v))

def binminor(L,P):
    return int(sp.det(sp.Matrix([[comb(i,j) if j<=i else 0 for j in P] for i in L])))

def ccoeff(L):
    r=len(L); B=r*(r-1)//2
    den=binminor(L,range(r))
    m=sp.Rational(sum(L)-B,r)
    c2=sp.Rational(binminor(L,list(range(r-1))+[r+1]),den)
    c11=sp.Rational(binminor(L,list(range(r-2))+[r-1,r]),den)
    return m,c2,c11

lam=a+z
c=a**2/2+2*a*z/3+z**2/3
d=5*a**3/8+25*a**2*z/24+3*a*z**2/4+z**3/4
h2=a*(2*a+z)/2

def K1(rows,cols):
    r=len(rows);B=r*(r-1)//2
    m,u,v=ccoeff(rows);n,p,q=ccoeff(cols)
    corr=(-r*a+r*(r-1)*h2/lam+
          r*(r-1)*(r-2)*(2*lam*d-3*c**2)/lam**3+
          (m+n)*(a*r+3*c*r*(r-1)/lam)+
          lam*(r*(r+1)*(u+p)/2-r*(r-1)*(v+q)/2+r*m*n))
    return R.from_expr(sp.cancel(corr*lam**B*van(rows)*van(cols)/
                                 prod(factorial(i) for i in range(r))))

count=0
for r in range(2,5):
    L=list(combinations(range(6),r));B=r*(r-1)//2
    for k,rows in enumerate(L):
        for cols in L[k:]:
            n0=rows[0]+cols[0]
            if n0<r-1:
                continue
            d0=det([[f[i+j] for j in cols] for i in rows])
            p=K1(rows,cols)
            if n0==r-1:
                num=van(rows[1:])*van(cols[1:])
                fac,rem=divmod(num,prod(factorial(i) for i in range(r-1)))
                assert rem==0
                p+=I[n0+1]*fac*(A+Z)**((r-1)*(r-2)//2)
            observed=R.from_dict({uv:c for uv,c in d0.items() if sum(uv)==B+1})
            assert p==observed,(r,rows,cols,p,observed)
            assert all(c>=0 for c in p.values())
            count+=1
print("PASS",count,"shifted/gapped second bands")
