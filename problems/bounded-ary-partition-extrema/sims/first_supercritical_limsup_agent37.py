#!/usr/bin/env python3
"""Exact diagnostics for first-supercritical limsup (Python 3 + sympy)."""
from sympy import Matrix, symbols, cancel, fraction, rem, factor

def mat(L, r, d):
    coords=[]
    for i in range(L+2):
        q,s=divmod(d-i,L)
        j=-q+(3 if s<r else 0)
        assert 0<=j<5
        coords.append(j)
    return Matrix([[coords[a:a+L+(i>=3)].count(j) for j in range(5)]
                   for i,a in enumerate((0,1,2,0,1))])

def T(L,d):
    if d==0:
        return Matrix([[0,L-1,0,1,0],[0,L-1,0,0,1],[0,L-2,1,0,1],
                       [0,L-1,0,1,1],[0,L-1,1,0,1]])
    if d==1:
        return Matrix([[1,L-2,0,1,0],[0,L-1,0,1,0],[0,L-1,0,0,1],
                       [1,L-1,0,1,0],[0,L-1,0,1,1]])
    return Matrix([[d,L-d-1,0,1,0],[d-1,L-d,0,1,0],[d-2,L-d+1,0,1,0],
                   [d,L-d,0,1,0],[d-1,L-d+1,0,1,0]])

def rev(v):
    return Matrix([v[2],v[1],v[0],v[4],v[3]])

def eq(a,b,poly=None):
    for v in a-b:
        num=fraction(cancel(v))[0]
        if poly is not None:
            num=rem(num,poly,t)
        assert num==0,(v,factor(num))

t=symbols('t',positive=True)
x=1/(t**3-t+1); h=x*(1-1/t+1/t**2)
A,C=1-x,1-x/t; E=1+A/t; D=1+E/t; L=t-E/t
p2=(t*t-1)**2-2*(t**3-t+1)
a=Matrix([A,1,C,D,E]); b=rev(a)
c=Matrix([1,A,A-x/t**2,D,E-h])
e=Matrix([1,C,1-2*x/t,E,E-x/t]); f=rev(e)
assert cancel(D-E-t*x)==0
eq(T(L,1)*a,t*b); eq(T(L,0)*b,t*a); eq(T(L,0)*a,t*c)
eq(T(L,2)*a,t*f); eq(T(L,L-1)*c,t*e)
eq(c-a,Matrix([x,-x,-h,0,-h]))
eq(e-a,Matrix([x,-x/t,-x/t,-t*x,-x/t]))
eq(e-b,Matrix([x/t,-x/t,x*(1-2/t),0,-x*(t+1/t)]))
eq(a-T(L,L-1)*e/t,x*Matrix([0,1+1/t**2,1-1/t+2/t**2,
                            t+1-1/t+1/t**2,1-1/t+2/t**2]))
v=(x+h)/t; w=x*(3*t*t-t+1)/t**4
e2=b+Matrix([x/t,-x/t,-v,0,-v])
g2=rev(c)+Matrix([x/t**2,-x/t**2,-w,0,-w])
eq(T(2,1)*a,t*b,p2); eq(T(2,0)*a,t*c,p2)
eq(T(2,1)*c,t*e2,p2); eq(T(2,1)*e2,t*g2,p2)

checks=0
for L0 in range(2,13):
    for r in range(1,L0):
        N=1800; values=[1]; sums=[0,1]
        for n in range(1,N):
            q,d=divmod(n,L0)
            z=sums[q+1]-sums[max(0,q-L0+1-(d<r))]
            values.append(z); sums.append(sums[-1]+z)
        def win(n,w):
            return 0 if n<0 else sums[n+1]-sums[max(0,n-w+1)]
        def state(n):
            return [win(n,L0),win(n-1,L0),win(n-2,L0),
                    win(n,L0+1),win(n-1,L0+1)]
        matrices=[mat(L0,r,d) for d in range(L0)]
        if r==1:
            assert matrices==[T(L0,d) for d in range(L0)]
            J=Matrix.eye(5)[[2,1,0,4,3],:]
            assert J*matrices[0]*J==matrices[1]
        for n in range(N):
            q,d=divmod(n,L0); M=matrices[d]
            assert [sum(int(M[i,j])*z for j,z in enumerate(state(q)))
                    for i in range(5)]==state(n)
            checks+=1
        if r>=2:
            s=L0-r; U,V,W=symbols('U V W')
            xv=[U]*r+[V]*s+[W]*2
            winv=lambda j,w: sum(xv[j:j+w])
            M=Matrix([[r,s,1],[r-1,s,1],[r-1,s,2]])
            assert Matrix([winv(0,L0+1),winv(1,L0),winv(1,L0+1)])==M*Matrix([U,V,W])
            z=symbols('z')
            assert factor(M.charpoly(z).as_expr()-(z-1)*(z*z-(L0+1)*z+s))==0
print(f'PASS symbolic uniform and base-two identities; {checks} exact five-window transitions')
