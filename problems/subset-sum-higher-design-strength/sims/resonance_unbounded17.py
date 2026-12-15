#!/usr/bin/env python3
"""Exact polynomial sign certificates for unbounded rank-two quotient lanes.
Only Python standard library; no numerical sampling or external CAS.
All expansions use exact sparse integer polynomial operations.
"""
class P(dict):
    def __init__(self,a=0):
        if isinstance(a,int):super().__init__({(0,0,0):a} if a else {})
        else:super().__init__((k,v) for k,v in a.items() if v)
    def __add__(a,b):
        b=P(b);c=dict(a)
        for k,v in b.items():c[k]=c.get(k,0)+v
        return P(c)
    __radd__=__add__
    def __neg__(a):return P({k:-v for k,v in a.items()})
    def __sub__(a,b):return a+-P(b)
    def __rsub__(a,b):return P(b)+-a
    def __mul__(a,b):
        b=P(b);c={}
        for k,v in a.items():
            for l,w in b.items():
                m=(k[0]+l[0],k[1]+l[1],k[2]+l[2]);c[m]=c.get(m,0)+v*w
        return P(c)
    __rmul__=__mul__
    def __pow__(a,n):
        assert n>=0;c=P(1)
        while n:
            if n&1:c=c*a
            n//=2
            if n:a=a*a
        return c
    def subst(a,x,y,z):
        xs=[P(x)**i for i in range(1+max((k[0] for k in a),default=0))]
        ys=[P(y)**i for i in range(1+max((k[1] for k in a),default=0))]
        zs=[P(z)**i for i in range(1+max((k[2] for k in a),default=0))]
        return sum((c*xs[i]*ys[j]*zs[k] for (i,j,k),c in a.items()),P())
    def divide(a,b):
        b=P(b);h=max(b);d=b[h];a=P(a);q=P()
        while a:
            k=max(a);v=a[k];m=tuple(k[i]-h[i] for i in range(3))
            assert min(m)>=0 and v%d==0
            t=P({m:v//d});q=q+t;a=a-t*b
        return q
x=P({(1,0,0):1});y=P({(0,1,0):1});z=P({(0,0,1):1})
q,r,e=x,y,z
U=(2*q-r)*(4*q-r);F=r*r;A=(4*q-3*r)*e+U;C=e*(e+2*q);T=F
L=F*F*(C-T);N=C*A*A-F*F*T;H=A*A*T-F*F*C;S=A*q+F*e;Z=2*A*A*(C-T)-N;W=N-2*L;V=4*F*L*L-A*N*(N+2*L)
I=q*H*V+S*((H+2*C*F*F)*W*W-4*H*(N-L)*L)-2*C*A*(3*q-r)*F*F*W*Z
fac=r**5*(e+2*q)*(2*e*q-2*e*r+4*q*q-4*q*r+r*r)
red=I.divide(fac);assert red*fac==I
# Shift q=r^2+x; keep the coefficient of each x power as a bivariate polynomial in r,e.
shift=red.subst(x+y*y,y,z)
Cfs=[P({(0,j,k):v for (i,j,k),v in shift.items() if i==n}) for n in range(11)]
assert shift==sum((x**i*p for i,p in enumerate(Cfs)),P())
# All sign coefficients computed exactly; constant term strictly signed for coefficient 0.
cases=[('high',-1,y+1,y+z+2),('low',1,y+z+4,y+4)]+[(f'low{i}',1,y+4,P(i)) for i in (1,2,3)]
print('reduced terms',len(red),'shift terms',len(shift))
for name,sign,rr,ee in cases:
    terms=0;constant=0
    for i,cf in enumerate(Cfs):
        v=sign*cf.subst(P(0),rr,ee)
        assert all(c>=0 for c in v.values()),(name,i)
        if i==0:constant=v.get((0,0,0),0);assert constant>0
        terms+=len(v)
    print(name,'terms',terms,'positive constant',constant)


# Zero-factor families with ell>=1, a=4 or 8.  Here r>a*eta/2, q>=50r.
def inverse_poly(q,r,e,j,B,A,C,T):
    L=B*B*(C*j-T);N=C*A*A*j*j-B*B*T
    H=A*A*T-B*B*C;S=A*q+B*e;Z=2*A*A*j*(C*j-T)-N
    W=N-2*L;V=4*B*L*L-A*N*(N+2*L)
    return q*H*V+S*((H+2*C*B*B)*W*W-4*H*(N-L)*L)-2*C*A*(3*q-r)*B*B*W*Z
for a,js in [(4,(2,3)),(8,(3,4,5,6))]:
    e=y+1;r=(a//2)*e+z+1;q=50*r+x
    U=(2*q-r)*(4*q-r);B=2*r*(a*q-r)*e
    A=4*q*U-e*e*(8*q+(a-6)*r);C=4*q*q-e*e;T=r*(a*q-r)
    for j in js:
        p=inverse_poly(q,r,e,j,B,A,C,T)
        sign=1 if j<=a//2 else -1
        assert all(sign*v>0 for v in p.values())
        assert sign*p.get((0,0,0),0)>0
        print('zero-factor',a,j,'terms',len(p),'sign',sign)
print('PASS: all unbounded sign certificates')
