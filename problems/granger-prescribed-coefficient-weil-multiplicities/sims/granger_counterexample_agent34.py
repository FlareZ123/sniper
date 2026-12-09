#!/usr/bin/env python3
"""Exact arithmetic in Z[x]/Phi_21(x); no packages, no floating point."""
P = (1, -1, 0, 1, -1, 0, 1, 0, -1, 1, 0, -1, 1)
Z = (0,) * 12

def I(n): return (n,) + (0,) * 11

def add(a,b): return tuple(x+y for x,y in zip(a,b))

def neg(a): return tuple(-x for x in a)

def sub(a,b): return add(a,neg(b))

def mul(a,b):
    z=[0]*23
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    for i in range(22,11,-1):
        for j in range(12): z[i-12+j]-=z[i]*P[j]
    return tuple(z[:12])

def power(a,n):
    b=I(1)
    while n:
        if n&1: b=mul(b,a)
        n//=2
        a=mul(a,a)
    return b

def summ(xs):
    s=Z
    for x in xs: s=add(s,x)
    return s

xi=(0,1)+(0,)*10
assert power(xi,21)==I(1)
zeta=[power(xi,3*i) for i in range(7)]
rho=[power(xi,7*i) for i in range(3)]
chi={pow(3,i,7):rho[i%3] for i in range(6)}
chi[0]=Z
G1=summ(mul(chi[x],zeta[x]) for x in range(1,7))
G2=summ(mul(mul(chi[x],chi[x]),zeta[x]) for x in range(1,7))
J=summ(mul(chi[x],chi[(1-x)%7]) for x in range(7))
Jbar=add(I(2),mul(I(3),rho[1]))
assert J==add(I(2),mul(I(3),rho[2]))
assert add(J,Jbar)==I(1) and mul(J,Jbar)==I(7)
assert mul(G1,G2)==I(7) and power(G1,3)==mul(I(7),J)

def A(a,t): return summ(zeta[(a*x**3+t*x)%7] for x in range(7))

def B(a,t): return summ(zeta[(a*(u**3-3*u*v)+t*u)%7] for u in range(7) for v in range(7))

matches=[]
for a in range(1,7):
    for t in range(7):
        aa=A(a,t)
        assert B(a,t)==I(7)
        for s in range(7):
            v=mul(neg(G1),zeta[s])
            if add(add(mul(v,v),mul(aa,v)),I(7))==Z:
                matches.append((a,t,s))
assert matches==[(1,0,0),(6,0,0)]
assert A(1,0)==add(G1,G2)
coef=neg(add(zeta[1],zeta[6]))
assert any(coef[1:])  # actual coefficient = coef/49
print('Exact cubic L-polynomial checks: 42; root tests: 294; matches:',matches)
print('Numerator of forced spectral coefficient (divide by 49):',coef)

def S(a,t,n):
    aa=neg(A(a,t))
    prev,cur=I(2),aa
    for _ in range(2,n+1): prev,cur=cur,sub(mul(aa,cur),mul(I(7),prev))
    return neg(cur)

for n in (7,14,21,28,35,42):
    quadratic=summ(neg(power(neg(summ(zeta[b*x*x%7] for x in range(7))),n)) for b in range(1,7))
    cubic=summ(mul(zeta[-a%7],S(a,t,n)) for a in range(1,7) for t in range(7))
    num=add(I(7**n),mul(I(7),add(quadratic,cubic)))
    assert num[1:]==(0,)*11 and num[0]%343==0
    F=num[0]//343
    print('n=%d F_7(n,0,0,5)=%d error=%d'%(n,F,F-7**(n-3)))
