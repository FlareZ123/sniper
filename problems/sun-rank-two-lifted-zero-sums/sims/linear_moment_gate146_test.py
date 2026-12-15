#!/usr/bin/env python3
"""Exact scalar regressions for linear-in-Q moment and split-index bound."""
from itertools import product
from fractions import Fraction


def cutoff():
    bi=737280000000; Q=16*bi; J=Q*Q
    C0=120; C1=482; E=(2+4*C0)*J*J
    K=(8*C1+24*C0)*Q+2
    D0=201840100; R=8*K*D0; S=2+J*(2*R+1)**2
    M=max(8*S*D0,2*bi)
    T=(128*bi)**2; I=T*J**3
    D=6*(S+1)*T*R*R
    Cgs=J*(T-1).bit_length(); Cs=Cgs+2*(S+Cgs)*R
    Cg=J*(I-1).bit_length(); C=Cg+2*(S*J+Cg)*R
    P=max(100000,bi,Q,80*J,8*Q**3,8*(E+5)*D0,2*M,
          M*D*(Cs+2)+1,64*M*(C+J+2),128*bi*(C+J+2),
          64*(C+J+2),I*R+1)
    assert K==79461089280000002
    assert R==128307473651073027229441600
    assert len(str(S))==79
    assert 10**353<P<10**354
    assert Fraction(2,128)==Fraction(1,64)
    assert 1-2*Fraction(1,16)==Fraction(7,8)
    print("Explicit split-index cutoff:",len(str(P)),"digits; < 10^354")


def walk_charge():
    # Exhaust bounded toy monotone block increments with arbitrary overshoots.
    # The number of distinct coarse residue boxes is represented by J.
    # If greedy selections use at most J boxes, the charge bound must hold.
    n=0
    for r,J in product(range(1,5),range(1,6)):
        for increments in product(range(2*r+2),repeat=5):
            dev=[max(0,d-r) for d in increments]
            cur=total=0; selected=1
            for d in increments:
                total+=d
                if total-cur>r:
                    assert total-cur<=2*r+max(0,d-r)
                    cur=total; selected+=1
            if selected<=J:
                assert total<=2*J*r+sum(dev)
                n+=1
    print("Greedy walk overshoot cases:",n,"PASS")


def determinants():
    # Exact lattice-coordinate determinant scales by I, not I squared.
    n=0
    for a,c in product(range(1,8),repeat=2):
        I=a*c
        for b in range(a):
            # basis ((a,0),(b,c))/I
            for u,v in product(product(range(-2,3),repeat=2),repeat=2):
                U=(Fraction(a*u[0]+b*u[1],I),Fraction(c*u[1],I))
                V=(Fraction(a*v[0]+b*v[1],I),Fraction(c*v[1],I))
                assert u[0]*v[1]-u[1]*v[0]==I*(U[0]*V[1]-U[1]*V[0])
                n+=1
    print("Hermite lattice determinant cases:",n,"PASS")


if __name__=="__main__":
    cutoff()
    walk_charge()
    determinants()
