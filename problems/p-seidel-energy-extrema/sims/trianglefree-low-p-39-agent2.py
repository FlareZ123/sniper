"""Exact scalar minorant for d=3, p=14/9 using ninth powers."""
from fractions import Fraction as F
from math import comb
S=10**30

def iroot(n,k):
    lo=0;hi=1<<((n.bit_length()+k-1)//k)
    while hi-lo>1:
        m=(lo+hi)//2
        if m**k<=n:lo=m
        else:hi=m
    return lo

def add(a,b):return a[0]+b[0],a[1]+b[1]
def scale(a,q):return (a[0]*q,a[1]*q) if q>=0 else (a[1]*q,a[0]*q)
def mul(a,b):
    v=[x*y for x in a for y in b];return min(v),max(v)
def const(a):return F(a),F(a)
def powbound(m,n,k):
    a=iroot(m**n*S**k,k);return F(a,S),F(a+1,S)
def poly_mul(a,b):
    c=[const(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]=add(c[i+j],mul(x,y))
    return c

def bernstein_bounds(p,a,b):
    n=len(p)-1
    r=[]
    for k in range(n+1):
        v=const(0)
        for j in range(k,n+1):v=add(v,scale(p[j],comb(j,k)*a**(j-k)*(b-a)**k))
        r.append(v)
    out=[]
    for k in range(n+1):
        v=const(0)
        for j in range(k+1):v=add(v,scale(r[j],F(comb(k,j),comb(n,j))))
        out.append(v)
    return out

d=3;p=F(14,9);c=F(25,1000)
L=powbound(7,14,9);M=powbound(5,14,9)
a=scale(add(add(L,M),const(-2)),F(1,2*d*d))
b=scale(add(add(L,scale(M,-1)),const(-4*p*d)),F(1,2*d**3))
P=[const(1),const(2*p),a,add(b,const(-c*d*d)),const(0),const(c)]
PP=[const(1)]
for j in range(9):PP=poly_mul(PP,P)
D=[scale(x,-1) for x in PP]
for j in range(15):D[j]=add(D[j],const(comb(14,j)*2**j))
# Exact divisibility follows from interpolation at -d,0,d and derivative at 0.
quot=[const(0)]*(len(D)-4)
for j in range(len(quot)-1,-1,-1):
    quot[j]=scale(D[j+4],-1)
    D[j+2]=add(D[j+2],scale(quot[j],-d*d))
assert all(x[0]<=0<=x[1] for x in D[:4])
mins=[]
for i in range(96):
    vals=bernstein_bounds(quot,F(-3)+F(i,16),F(-3)+F(i+1,16))
    mins.extend(v[0] for v in vals)
assert min(mins)>0,min(mins)
print('d3 p14/9,',len(mins),'positive Bernstein coefficients; lower margin',float(min(mins)))
