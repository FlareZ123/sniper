"""Exact replay of return recurrence, advanced-cofactor identity, and final bounds."""
from sympy import symbols, Poly, cancel, ZZ
from sympy.polys.rings import ring
from math import comb, factorial
from itertools import product

a,z,k,t,u,v,s=symbols('a z k t u v s'); l=a+z; c0=2*k+t
C=(6*a**4+16*a**3*z+15*a**2*z**2+8*a*z**3+2*z**4)/12
Rs=s*a*((2*s-4)*a+(s-3)*z)/(2*l)+s*(s-1)*(s-2)*C/l**3+s*c0*a+l*s*c0*(s/2-1)+l*s*c0*c0/2+s*(s-1)*c0*a*a/(2*l)
U=(2*k*k+k-1+(2*k+1)*t)*a+(k*k+k*t)*z
W=Poly(cancel(l**3*(Rs+k*z-(2*s-1)*U)),a,z)
count=0
for _,q in W.terms():
    for d in (0,1,2):
        p=Poly(q.subs(s,2*k+t+d).subs(k,u+1),u,t)
        assert all(co>=0 for co in p.coeffs()),(d,p)
        count+=len(p.coeffs())
    for tt in (0,v+1):
        p=Poly(q.subs(s,2*k+t-1).subs({k:u+1,t:tt}),u,v)
        assert all(co>=0 for co in p.coeffs()),p
        count+=len(p.coeffs())
for t0 in (0,1):
    p=Poly(cancel((l*(Rs+k*z-(2*s-1)*U)).subs({s:2,k:1,t:t0})),a,z)
    assert all(co>=0 for co in p.coeffs());count+=len(p.coeffs())
print('nonnegative exact polynomial certificate coefficients:',count)
# Independent return sequence from direct affine P' production.
R,A,Z=ring('a,z',ZZ); N=19
row={0:R.one}; m=[R.one]
for n in range(N):
    nxt={}
    for i,w in row.items():
        for p in range(i+2):
            for j in range(i+2-p):
                h=i+1-p-j
                q=w*comb(i+1,p)*(factorial(i+2-p)//factorial(j+1))*A**h*Z**p
                nxt[j]=nxt.get(j,R.zero)+q
    row=nxt;m.append(row[0])
for n in range(N):
    assert m[n+1]==(n+1)*(A+Z)*m[n]+A*A*m[n].diff(A)+A*sum((m[j]*m[n-j] for j in range(n+1)),R.zero)
print('return recurrence checks:',N)
def det(M):
    M=[row[:] for row in M];n=len(M);sign=1;prev=R.one
    for k in range(n-1):
        if not M[k][k]:
            for i in range(k+1,n):
                if M[i][k]:M[i],M[k]=M[k],M[i];sign=-sign;break
            else:return R.zero
        p=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                M[i][j]=(p*M[i][j]-M[i][k]*M[k][j]).exquo(prev)
            M[i][k]=R.zero
        prev=p
    return sign*M[-1][-1]
count=0
for kk,tt in product(range(1,6),range(5)):
    I=list(range(kk));J=list(range(tt,tt+kk));D=det([[m[i+j] for j in J] for i in I]);J[-1]+=1
    adv=det([[m[i+j] for j in J] for i in I]);N0=kk*(kk-1+tt)
    correction=R.zero
    for q in range(1,tt):
        II=[0]+list(range(q,q+kk));JJ=[0]+list(range(tt-q,tt-q+kk))
        correction+=det([[m[i+j] for j in JJ] for i in II])
    assert adv==((N0+kk)*(A+Z)+(2*kk-1+tt)*A)*D+A*A*D.diff(A)-A*correction,(kk,tt)
    bound=((2*kk*kk+kk-1+(2*kk+1)*tt)*A+(kk*kk+kk*tt)*Z)*D
    assert all(co>=0 for co in (bound-adv).values())
    count+=1
print('advanced-cofactor identities and bounds:',count)
