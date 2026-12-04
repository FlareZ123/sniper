"""Exact degree-two coefficient and integer witness checks (Python 3)."""
from fractions import Fraction
from itertools import combinations
from functools import reduce
Z=(0,0,0,0); I=(1,0,0,1); X=(0,1,1,0)
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def scale(k,a): return tuple(k*x for x in a)
def mm(a,b):
    p,q,r,s=a; u,v,w,z=b
    return (p*u+q*w,p*v+q*z,r*u+s*w,r*v+s*z)
def tr(a): return a[0]+a[3]
def sm(xs): return reduce(add,xs,Z)
def jm(a,b): return tuple(sm(mm(a[i],b[k-i]) for i in range(k+1)) for k in range(3))
def js(xs): return tuple(sm(a[k] for a in xs) for k in range(3))
def jp(a,p): return reduce(jm,[a]*p,(I,Z,Z))
def coef(m,p,v):
    a=[]
    for i,t in enumerate(v):
        base=(0,0,0,1) if i==0 else (1,0,0,0) if i==p else I
        jet=(t*t,0,0,0) if i==0 else (0,0,0,t*t) if i==p else Z
        a.append((base,scale(t,X),jet))
    powers=[jp(b,m-1) for b in a]
    return ((m-1)*sum(tr(jm(b,c)[2]) for b,c in zip(a,powers))
            +m*tr(reduce(jm,a)[2])-tr(jm(js(a),js(powers))[2]))
def formula(m,p,v):
    y=v[0]+v[p]; u=sum(v[1:p]); w=sum(v[p+1:]); t=u+w
    return (m-2)*y*y-m*y*t+2*(m-1)**2*sum(v[i]**2 for i in range(m) if i not in (0,p))-2*(m-1)*t*t+m*u*w
count=0
for m in range(4,17):
    for p in range(1,m//2+1):
        for indices in [(i,) for i in range(m)]+list(combinations(range(m),2)):
            v=[int(i in indices) for i in range(m)]
            assert coef(m,p,v)==formula(m,p,v)
            count+=1
assert coef(11,2,[3,1,3]+[1]*8)==-2
for m in range(4,17):
    N=m-2; D=2*(m-1)**2; c=2*(m-1)+Fraction(m*m,4*N)
    rho=Fraction(N*(m-1)**2*(m*m-8*m+8),m*(4*m*m-11*m+8))
    for p in range(1,m//2+1):
        r=p-1; s=N-r
        if r==0: nonnegative=D/Fraction(N)>=c
        else:
            a=D/Fraction(r)-c; b=D/Fraction(s)-c; cross=c-Fraction(m,2)
            nonnegative=a>=0 and b>=0 and a*b-cross*cross>=0
        assert nonnegative==(r*s>=rho)
        if m<=6: assert nonnegative
        if p==2: assert nonnegative==(m<=10)
def power(a,n): return reduce(mm,[a]*n,I)
d=100; S=d**4
P=(9*d*d+1,3*d**3,3*d**3,S+1)
Q=(S+1,3*d**3,3*d**3,9*d*d+1)
R=(S,d**3,d**3,S)
A=[P,R,Q]+[R]*8
assert all(a[0]>0 and a[0]*a[3]-a[1]*a[2]>0 for a in A)
m=len(A)
G=(m-1)*sum(tr(power(a,m)) for a in A)+m*tr(reduce(mm,A))-tr(mm(sm(A),sm(power(a,m-1) for a in A)))
assert G==-1389841744943103972614533980704723099492376740570857239007612242774797042695984159968
print(f'PASS {count} exact jet basis cases; separation criterion m=4..16; m=11 PD witness G={G}')
