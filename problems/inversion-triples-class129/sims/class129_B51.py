"""Independent Class129 diagnostic; requires sympy; no finite-check premise."""
import sympy as s
from collections import Counter
from itertools import combinations

t,u=s.symbols('t u')
X=(u-1-t*u*u)/(t*u*(u-1)); Y=(u-1)*X; rho=u-1; z=u*X
A,B,G=s.symbols('A B G')
D=(X*A-Y*B)/(X-Y); E=1-(X*B-Y*A)/(X-Y)
f=D*(2*t*t*z**3+t*t*z*z-3*t*z*z+t*z+z-1)+E*t*t*z*z+G*(t*z-t*t*z*z)-t*t*z*z+2*t*z*z-t*z-z+1
g=(u-X)*(1-Y)*A-rho*(u-rho*Y)*(1-X)*B-(1-rho)*(u+Y)*(1-X)*(1-Y)-(1-rho)*Y*G
ratio=s.factor(s.diff(f,A)/s.diff(g,A))
assert ratio!=0 and s.cancel(f-ratio*g)==0
print('A kernel elimination exact:',ratio)
x,y=s.symbols('x y')
def ach(k,b):
    return [(k+1,b+1)]+[(i,i) for i in range(1,min(b+1,k)+1)]+[(k,i) for i in range(1,min(b+1,k-1)+1)]
def bch(h,d):
    return [(i,h+1-i) for i in range(1,h+2)]+[(h+1,j) for j in range(1,d+1)]
for k in range(10):
    for b in range(k+1):
        if b==0 and k>0: continue
        hd=sum(x**a*y**c for a,c in ach(k,b) if a!=c)
        right=(x**(k+1)*y**(b+1) if b<k else 0)+sum(x**k*y**i for i in range(1,b+2))-(x**k*y**k if k>0 and b==k else 0)-(x**k*y**k if b==k-1 else 0)-(x**k*y**(k+1) if b==k else 0)
        assert s.expand(hd-right)==0
print('Child decomposition PASS')
pats=[{(1,0,0),(1,1,0),(2,0,1)},{(1,0,1),(1,1,0),(2,0,1)},{(1,1,0),(1,2,0),(2,1,0)},{(1,0,0),(1,2,0),(2,1,0)}]
def norm(a):
    d={x:i for i,x in enumerate(sorted(set(a)))}
    return tuple(d[x] for x in a)
def grow(L,P):
    return [a+(z,) for a in L for z in range(len(a)+1) if all(norm((x,y,z)) not in P for x,y in combinations(a,2))]
L=[[()] for P in pats]; A=Counter({(0,0):1}); B=Counter({(0,0):1})
for n in range(10):
    c=[len(l) for l in L]
    assert len(set(c))==1 and c[0]==sum(A.values())==sum(B.values())
    if n:
        assert A==Counter((a.count(0),next((i for i,x in enumerate(a) if x),len(a))) for a in L[1])
        assert B==Counter((n-max(a),max(a)-(sorted(a)[-2] if n>1 else 0)) for a in L[2])
    print(n,c[0])
    if n==9: break
    L=[grow(l,p) for l,p in zip(L,pats)]; a1=Counter(); b1=Counter()
    for (k,b),c in A.items():
        for l in ach(k,b): a1[l]+=c
    for (h,d),c in B.items():
        for l in bch(h,d): b1[l]+=c
    A,B=a1,b1
print('literal four-class checks PASS')
