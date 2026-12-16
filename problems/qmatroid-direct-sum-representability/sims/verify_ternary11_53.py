"""Literal independent certificate for U_{2,6}(3) + U_{1,2}(3), m=11."""
from itertools import product
q=3;m=11
f=(2,0,1,0,0,0,0,0,0,0,0) # X^11+X^2+2
zero=(0,)*m; one=(1,)+(0,)*(m-1); X=(0,1)+(0,)*(m-2)
r=(2,1,0,0,2,2,1,2,2,1,2)
a=(2,0,1,1,2,0,2,0,0,1,0)
b=(2,0,2,1,1,1,1,2,0,0,2)
c=(1,2,2,1,0,1,1,2,1,1,0)
d=(1,0,0,1,0,1,1,1,1,2,0)
def add(x,y):return tuple((a+b)%q for a,b in zip(x,y))
def scale(x,s):return tuple(a*s%q for a in x)
def sub(x,y):return add(x,scale(y,2))
def mul(x,y):
    z=[0]*(2*m-1)
    for i,a in enumerate(x):
        for j,b in enumerate(y):z[i+j]=(z[i+j]+a*b)%q
    for i in range(2*m-2,m-1,-1):
        t=z[i]
        for j,a in enumerate(f):z[i-m+j]=(z[i-m+j]-t*a)%q
    return tuple(z[:m])
def power(x,n):
    z=one
    while n:
        if n&1:z=mul(z,x)
        x=mul(x,x);n//=2
    return z
assert all((t**m+ t*t+2)%q!=0 for t in range(q))
assert power(X,q**m)==X # prime extension degree; no linear factors => irreducible
assert r not in [scale(one,s) for s in range(q)]
G=[(one,zero),(zero,one),(a,b),(scale(b,2),a),(c,d),(scale(d,2),c)]
def det(u,v):return sub(mul(u[0],v[1]),mul(u[1],v[0]))
def rank(rows):
    A=[list(v) for v in rows];k=0
    for j in range(m):
        p=next((i for i in range(k,len(A)) if A[i][j]),None)
        if p is None:continue
        A[k],A[p]=A[p],A[k];A[k]=[v*A[k][j]%q for v in A[k]]
        for i in range(k+1,len(A)):
            h=A[i][j];A[i]=[(a-h*b)%q for a,b in zip(A[i],A[k])]
        k+=1
    return k
n=0
for p in range(6):
    for tail in product(range(q),repeat=5-p):
        u=(0,)*p+(1,)+tail
        x,y=zero,zero
        for t,(g,h) in zip(u,G):x=add(x,scale(g,t));y=add(y,scale(h,t))
        assert (x,y)!=(zero,zero)
        z=[det((x,y),G[i]) for i in range(6) if i!=p]
        assert rank(z+[mul(r,v) for v in z])==10,(p,tail)
        n+=1
assert n==(q**6-1)//(q-1)==364
print('PASS: irreducibility, nonbase ratio, 364 literal F3-projective ten-rank checks')
