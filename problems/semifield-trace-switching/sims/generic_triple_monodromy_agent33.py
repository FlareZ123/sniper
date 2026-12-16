#!/usr/bin/env python3
"""Verify explicit transposition-branch witnesses in all characteristics.

Requires SymPy for the integer discriminant and the adjacent
`generic_triple_count_agent33.py` for finite field arithmetic.
"""
from sympy import symbols, expand, Poly, discriminant, diff, factorint
try:
    from generic_triple_count_agent33 import Field, polynomial
except ImportError:
    from generic_count import Field, polynomial


def integer_witness():
    z,c=symbols('z c')
    a,b,g,d=2,8,3,1
    r1,r2,r3=z,z-c,z-d
    D=r1*r2-(a+b)*r3
    M=b*r1*r1+a*g*r2*r2-4*a*b*g
    L=a*b*r3*r3+(a-b)**2*g
    E=M-L
    f=E*E-(a+b)*r3*E*D+L*D*D
    Q=16*z**4-140*z**3-120*z**2+1660*z+3100
    assert expand(f.subs(c,-1)-(z-5)**2*Q)==0
    assert Q.subs(z,5)==900
    assert diff(f,c).subs({c:-1,z:5})==-240
    disc=discriminant(Q,z)
    assert disc==-3837405611520000
    exceptional={2,3,5,13,23}
    for x in [a,b,g,a-b,16,900,240,disc]:
        assert set(factorint(abs(x)))<=exceptional
    print('Integer branch witness PASS; excluded primes:',sorted(exceptional))


def finite_witness(q,params,z0,expectedQ,expectedFc):
    F=Field(q); add,mul,neg=F.add,F.mul,F.neg
    def A(*x):
        u=0
        for v in x:u=add[u][v]
        return u
    def M(*x):
        u=1
        for v in x:u=mul[u][v]
        return u
    def S(x,y):return A(x,neg[y])
    a,b,g,c,d=params
    assert a and b and g and a!=b
    r1=z0;r2=S(z0,c);r3=S(z0,d)
    ab=A(a,b);D=S(M(r1,r2),M(ab,r3))
    L=A(M(a,b,r3,r3),M(S(a,b),S(a,b),g))
    MM=S(A(M(b,r1,r1),M(a,g,r2,r2)),M(4%F.p,a,b,g))
    E=S(MM,L);Ec=neg[M(2%F.p,a,g,r2)];Dc=neg[r1]
    Fc=A(M(2%F.p,E,Ec),neg[M(ab,r3,A(M(Ec,D),M(E,Dc)))],M(2%F.p,L,D,Dc))
    f=polynomial(F,a,b,g,c,d)
    Q=expectedQ
    assert f==F.polymul(Q,F.polymul([neg[z0],1],[neg[z0],1]))
    assert F.eval(Q,z0)!=0
    Qprime=F.trim([M(i%F.p,Q[i]) for i in range(1,len(Q))])
    assert len(F.gcd(Q,Qprime))==1
    assert Fc==expectedFc and Fc!=0
    print('q=',q,'mod=',F.mod,'params=',params,'z0=',z0,'Q=',Q,'Fc=',Fc,'PASS')

if __name__=='__main__':
    integer_witness()
    finite_witness(8,(4,6,5,4,6),3,[3,3,4,2,5],3)
    finite_witness(9,(3,7,3,4,4),0,[4,6,4,5,4],6)
    finite_witness(25,(24,21,21,6,18),3,[8,16,5,20,2],21)
    finite_witness(13,(2,11,1,4,7),3,[4,12,4,12,9],1)
    finite_witness(23,(2,21,1,4,12),3,[6,3,20,12,19],2)
