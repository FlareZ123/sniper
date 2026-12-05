#!/usr/bin/env python3
"""Exact enumeration of graph planes of the rank-three twisted product cone.
q=3,4,5 are the only finite gaps in the degree-six polynomial argument.
"""
from rank3_minimal import Field
from itertools import product

def plane_test(q):
    p,m=(2,2) if q==4 else (q,1)
    E=Field(p,3*m);h=q*q+q+1
    F=[0]+E.exp[::h];H=E.exp[::q-1]
    assert len(F)==q and len(H)==h
    basis=[1,E.exp[1],E.exp[2]]
    # Coordinates on the F_q-basis 1,g,g^2, canonical projective representatives.
    pts=[]
    for i in range(3):
        for c in product(F,repeat=2-i):
            v=[0]*i+[1]+list(c);u=0
            for a,b in zip(v,basis):u=E.add(u,E.mul(a,b))
            assert u
            pts.append((v,u))
    assert len({E.log[u]%h for _,u in pts})==h
    mul=E.mul;add=E.add;pow=E.pow
    for k in range(1,q-1):
        lam=E.exp[k];delta=pow(lam,h)
        allowed={};
        for v,u in pts:
            allowed[u]={add(mul(a,u),mul(mul(lam,pow(a,-1)),pow(u,q))) for a in H}
            assert len(allowed[u])==h
        bs=[allowed[u] for u in basis]
        # Use mixed-coordinate tests first for strong early rejection.
        tests=sorted(((v,u) for v,u in pts if u not in basis),key=lambda vu:(sum(c!=0 for c in vu[0]),vu[0]))
        valid=set()
        for z in product(*bs):
            for v,u in tests:
                w=0
                for a,b in zip(v,z):w=add(w,mul(a,b))
                if w not in allowed[u]:break
            else:valid.add(z)
        expected=set()
        for a in H:
            for A,B in [(a,mul(lam,pow(a,-1))),(mul(lam,a),pow(a,-1))]:
                expected.add(tuple(add(mul(A,u),mul(B,pow(u,q))) for u in basis))
        zero_ok=delta==(-1%p) # -1 is the prime-field element, q=4 never.
        if zero_ok:expected.add((0,0,0))
        print('planes',q,'lambda exponent',k,'norm',delta,'count',len(valid),'expected',len(expected),'extra',len(valid-expected),'missing',len(expected-valid),flush=True)
        if valid!=expected:
            print('unexpected',valid-expected,flush=True)
        assert valid==expected
if __name__=='__main__':
    for q in (3,4,5):plane_test(q)
