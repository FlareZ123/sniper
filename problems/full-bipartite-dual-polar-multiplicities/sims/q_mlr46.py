#!/usr/bin/env python3
"""Exact certificate for the all-rank field-parameter MLR theorem.

Python 3, standard library only.  The unbounded estimates and finite
polynomial signs are separate.  Each finite sign is a polynomial identity
in q=2+u, E=2+v, not a sampled parameter test.
"""
from fractions import Fraction as F
from math import comb


def bounds():
    # rho table (bounds in units of 1/1000)
    L=[0,500,500,749,803,903,933,967,978,989,993,996,997]
    U=[0,2000,1334,1334,1144,1110,1051,1035,1017,1012,1006,1004,1003]
    for j in range(1,len(L)):
        l,u=F(L[j-1],1000),F(U[j-1],1000)
        lower=(1-F(1,2**j))/max(1,(1+u)/2)
        upper=1/min(1,(1+l)/2)
        assert F(L[j],1000)<=lower<=upper<=F(U[j],1000)
    for j in [10,12]:
        l,u=F(L[j],1000),F(U[j],1000)
        assert l<=(1-F(1,2**(j+1)))/max(1,(1+u)/2)
        assert 1/min(1,(1+l)/2)<=u

    # signed bounds on (Q d/dQ log rho_j)/(Q/(1-Q)); j=1 exactly -1.
    ll=[0,-1000,-667,-811,-486,-410,-233,-167,-93,-61,-34,-22,-12,-8,-5]
    uu=[0,-1000,667,382,464,260,216,120,85,47,31,18,12,7,5]
    assert all(-1000<=l<=u<=1000 for l,u in zip(ll,uu))
    for j in range(2,len(ll)):
        c=F(U[min(j-1,12)],1000+U[min(j-1,12)])
        lb=-F(j,2**j-1)-c*max(0,F(uu[j-1],1000))
        ub=c*max(0,-F(ll[j-1],1000))
        assert F(ll[j],1000)<=lb<=ub<=F(uu[j],1000)
    for j in [10,12,14]:
        b=F(max(-ll[j],uu[j]),1000)
        c=F(U[min(j,12)],1000+U[min(j,12)])
        assert F(j+1,2**(j+1)-1)+c*b<=b

    # central t>=14: derivative of S_0, divided by d*w
    u10=F(1006,1000); l12=F(997,1000); u12=F(1003,1000)
    b10=F(34,1000); b12=F(12,1000); b14=F(5,1000)
    central1=(2+2*b12)*u12**2
    central2=u10**4*(F(2,9)+F(1,9)*(2+F(4,3)+4*b10))
    central3=F(4,3)**3*F(18,441)/(1-F(4,3)*F(14,9)/225)
    A=central1+central2+central3
    assert A<F(14,5)
    assert l12*l12>F(99,100)
    # S_1: upper bound on the tail divided by v_1=w*c
    tail1=u10**4/F(21)+F(4,3)**3/F(21*105)/(1-F(4,3)/225)
    assert u12**2+tail1<F(11,10)
    assert (2-2*b12)*l12**2>F(19,10)
    assert b14<F(1,100)
    A0,B0,C0,D0=F(14,5),F(99,100),F(19,10),F(11,10)
    assert A0/(1+B0)**2>C0/3
    for qlo,qhi in [(F(0),F(1,4)),(F(1,4),F(3,8)),(F(3,8),F(9,20)),(F(9,20),F(1,2))]:
        w=F(1,4)/(1-qhi)**2;c=qlo/(1+qlo)
        val=F(99,100)-A0*w/(1+B0*w)+C0*w*c/(1+D0*w*c)
        assert val>0
        print('central margin',qlo,qhi,val)

    # k>=1, t>=14
    m1=(3+2*b12)*(u12**2/3)/(1+u12**2/3)
    m2=u10**4/F(63)*(8+4*b10)
    m3=F(4,3)**3*F(21,3*21*105)/(1-F(4,3)*F(32,21)/225)
    assert m1+m2+m3<F(19,20)
    print('large-t inner budget',m1+m2+m3)
    # k>=3 any t
    m1=(1+F(4,3))*F(4,45)/(1+F(4,45))
    m2=F(4,3)**2*F(12,15*93)
    assert m1+m2+m3<F(1,3)
    print('large-k budget',m1+m2+m3)
    print('central A, S1 upper',A,u12**2+tail1)


# Sparse bivariate polynomials (u-degree, v-degree) -> positive integer.
# Direct sparse multiplication for building the recurrence; exact
# carry-free Kronecker encoding for the larger determinant products.
ONE={(0,0):1}
ZERO={}

def add(*ps):
    out={}
    for p in ps:
        for ij,c in p.items():out[ij]=out.get(ij,0)+c
    return {ij:c for ij,c in out.items() if c}

def mul(p,q):
    out={}
    for (i,j),c in p.items():
        for (r,s),d in q.items():
            k=(i+r,j+s);out[k]=out.get(k,0)+c*d
    return {ij:c for ij,c in out.items() if c}

def qpow(n):return {(i,0):comb(n,i)*2**(n-i) for i in range(n+1)}
def diff(p):return {(i-1,j):i*c for (i,j),c in p.items() if i}

def degree(p,d):return max((ij[d] for ij in p),default=0)

def checkdet(a,b):
    da,db=diff(a),diff(b)
    stride=degree(a,0)+degree(b,0)+1
    count=stride*(degree(a,1)+degree(b,1)+1)
    # Every product coefficient is <= its total coefficient sum.  Use
    # strictly larger base, aligned to bytes, to preclude carries.
    bound=max(sum(da.values())*sum(b.values()),sum(a.values())*sum(db.values()))
    width=max(1,(bound.bit_length()+7)//8)
    base=1<<(8*width)
    assert base>bound
    def encode(p):
        arr=bytearray(width*count)
        for (i,j),c in p.items():
            assert c>=0 and 0<=i<stride and c<base
            off=width*(i+j*stride)
            arr[off:off+width]=c.to_bytes(width,'little')
        return int.from_bytes(arr,'little')
    ab=(encode(da)*encode(b)).to_bytes(width*count,'little')
    ba=(encode(a)*encode(db)).to_bytes(width*count,'little')
    nonzero=0;constant=None
    for pos in range(0,len(ab),width):
        x=int.from_bytes(ab[pos:pos+width],'little')
        y=int.from_bytes(ba[pos:pos+width],'little')
        assert x>=y,(pos//width % stride,pos//width//stride,x-y)
        if pos==0:constant=x-y
        nonzero+=x>y
    assert constant is not None and constant>0
    return nonzero,constant

def finite():
    # Centered Laurent polynomial f_D(k).  f_{-1} absent; use D0,D1
    # directly, then the positive monomer-dimer recurrence.
    p0=[ONE]
    p1=[ONE,{(0,0):1,(0,1):1},ONE]
    checks=total=0
    for D in range(2,16):
        mon=mul(qpow(D-1),{(0,0):1,(0,1):1})
        dim=mul(add(qpow(D-1),{(0,0):-1}),add(ONE,mul(qpow(D-2),{(0,0):2,(0,1):1})))
        p=[ZERO for _ in range(2*D+1)]
        for i,x in enumerate(p1):
            p[i]=add(p[i],x);p[i+1]=add(p[i+1],mul(mon,x));p[i+2]=add(p[i+2],x)
        for i,x in enumerate(p0):p[i+2]=add(p[i+2],mul(dim,x))
        assert all(c>0 for x in p for c in x.values())
        assert p==p[::-1]
        for k in range(min(D,3)):
            if D-k>13:continue
            n,c=checkdet(p[D+k],p[D+k+1]);checks+=1;total+=n
            print('finite',D,k,n,c)
        p0,p1=p1,p
    print('finite cases',checks,'positive nonzero coefficients',total)
    assert checks==38 # D-k=1..13, k=0..2, exclude D=1

if __name__=='__main__':
    bounds();finite()
