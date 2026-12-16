"""Exact standard-library certificate for a quartic-class pair in degree 8."""
from math import isqrt
from itertools import product

def prime(p): return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def trim(a):
    a=list(a)
    while a and not a[-1]: a.pop()
    return a
def add(a,b,p=None):
    c=[(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
    return trim(c if p is None else [x%p for x in c])
def scale(a,c,p=None): return trim([x*c if p is None else x*c%p for x in a])
def mul(a,b,p=None):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c if p is None else [x%p for x in c])
def divmodpoly(a,b,p):
    a=trim([x%p for x in a]); b=trim([x%p for x in b]); q=[0]*max(0,len(a)-len(b)+1)
    assert b
    inv=pow(b[-1],-1,p)
    while len(a)>=len(b):
        d=len(a)-len(b); c=a[-1]*inv%p; q[d]=c
        a=add(a,[0]*d+scale(b,-c,p),p)
    return trim(q),a
def mod(a,b,p):return divmodpoly(a,b,p)[1]
def powpoly(a,e,f,p):
    z=[1]
    while e:
        if e&1:z=mod(mul(z,a,p),f,p)
        a=mod(mul(a,a,p),f,p);e//=2
    return z
def xgcd(a,b,p):
    u,v=[1],[];s,t=[],[1]
    while b:
        q,r=divmodpoly(a,b,p)
        a,b=b,r;u,v=v,add(u,scale(mul(q,v,p),-1,p),p);s,t=t,add(s,scale(mul(q,t,p),-1,p),p)
    inv=pow(a[-1],-1,p);return scale(a,inv,p),scale(u,inv,p),scale(s,inv,p)
def cert_irred(f,p):
    n=len(f)-1; assert prime(p) and f[-1]%p==1
    pp=[q for q in range(2,n+1) if n%q==0 and prime(q)]
    x=[0,1];rs=[x]
    for j in range(n):rs.append(powpoly(rs[-1],p,f,p))
    assert rs[n]==x
    print('mod',p,'degree',n,'Frobenius residues:',rs)
    for q in pp:
        j=n//q;h=add(rs[j],[0,-1],p);g,u,v=xgcd(f,h,p)
        assert g==[1] and add(mul(f,u,p),mul(h,v,p),p)==[1]
        print('Bezout at',j,':',u,v)
    return rs

p=853;k=4;N=32;I=333;a=[-4,4];b=[-18,18]
A=[-16,0,1];Q1=[1348,36,1];Q2=[1348,-36,1];Q=mul(Q1,Q2)
D=1839760;c=287763
Phi0=scale([1416,0,1],c);H=[2,0,1]
Phi=add(Phi0,mul(Q,H));F=add(mul(A,Phi),[p**4])
assert prime(p) and p%4==1 and p**4-1==D*c and I*I%p==p-1
assert add(Q,scale(mul(A,[1416,0,1]),-1))==[D]
assert add(F,[-1])==mul(Q,add(mul(A,H),[c]))
assert all(F[i]==0 for i in range(1,len(F),2)) and all(F[i]>0 for i in range(0,len(F),2))
for aj in a:assert sum(c*aj**i for i,c in enumerate(F))==p**4
assert len(set(t%p for t in a))==2
print('Phi',Phi,'F',F)
cert_irred(Phi,p);cert_irred(F,3)
W=[]
for bs in b:
    row=[]
    for aj in a:
        t=(aj-bs)*pow(N,-1,p)%p
        R=(t-I)*(t+I)**3%p
        assert R
        row.append(pow(R,(p-1)//4,p))
    W.append(row)
assert W[0][1]==W[1][0]==1 and all(W[j][j]**2%p==p-1 for j in (0,1))
print('W',W)
print('PASS: irreducible, totally imaginary, exact units, quartic symbols')
