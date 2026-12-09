#!/usr/bin/env python3
"""Finite high-precision diagnostic only; not a proof of infinite positivity."""
import mpmath as mp
mp.mp.dps = 100
p = mp.mpf(2)/3
N = 85
G = [p**(i*i) for i in range(N)]

def mat(z):
    L = [mp.mpf(0)] + [(1+z*p**n)**(n-1) for n in range(1,2*N+1)]
    return mp.matrix([[G[abs(i-j)]*L[1+i+j] for j in range(N)] for i in range(N)])

def schur(z,vec=False):
    B=mat(z)
    t=mp.lu_solve(B[1:,1:],-B[1:,0])
    val=B[0,0]+(B[0,1:]*t)[0]
    return (val,[mp.mpf(1)]+list(t)) if vec else val

z=mp.findroot(lambda z:schur(z),(mp.mpf("52.15"),mp.mpf("52.16")),tol=mp.mpf("1e-70"))
_,u=schur(z,True)
D=mp.nprod(lambda k:1-p**(2*k+1),[0,mp.inf])
C=mp.nprod(lambda k:1-p**(2*k),[1,mp.inf])
A=-z*p**2*(D/C)**2
print("finite N, z:",N,mp.nstr(z,40))
print("predicted A:",mp.nstr(A,20))
for start in [10,14,18,22,26,30]:
    ix=list(range(start,start+4))
    V=mp.matrix([[1,i*i*p**(2*i),i*p**(2*i),p**(2*i)] for i in ix])
    W=mp.matrix([u[i]/(-p)**i for i in ix])
    c,a,b,d=mp.lu_solve(V,W)
    print(start,"A_fit:",mp.nstr(a/c,15),"c:",mp.nstr(c,15))
assert abs(a/c-A)<mp.mpf(".001")
for n in [7,10,13,16,19,22,25]:
    def ff(y):
        return mp.fsum([u[i]/(-p)**i*(-1)**(i-n)*p**(2*(i-n)**2-2*(i-n))*y**(i-n) for i in range(N)])
    y=mp.findroot(ff,(mp.mpf(".98"),mp.mpf("1.02")),tol=mp.mpf("1e-70"))
    ratio=(y-1)/(n*n*p**(2*n))
    print(n,"support shift coef:",mp.nstr(ratio,15))
C4=mp.nprod(lambda k:1-p**(4*k),[1,mp.inf])
pred=-z*p**2*D**2/C4**4
print("predicted support coef:",mp.nstr(pred,15))
assert abs(ratio-pred)<mp.mpf(".15")
print("diagnostic PASS (finite numerical, not a proof)")
