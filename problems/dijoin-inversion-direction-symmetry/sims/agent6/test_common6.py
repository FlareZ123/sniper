#!/usr/bin/env python3
"""Literal tests of quotient common-nullity formula, residual kernel pair,
and secondary dimension constraint via two-kernel-preserving extension."""
from test_joint_kernel6 import *


def check_common(H):
    O,E,F,R,C,E0,F0,sec,meta=profile(H);a,s,rho,kappa,sigma=meta;d=len(H);r=len(R);m=(d-r)//2;z=a-s
    # Necessary profile inequality from simultaneous exact-kernel extension.
    assert 3*z-2*rho-sigma<=m+2*(r-s),(H,meta,m,r)
    # Column map H*r, represented as a covector on W.
    HR=basis(lin(v,tr(H,d)) for v in R)
    # M=HR cap Omega(E0+F0), contains projected overlap T.
    BO=basis(lin(v,O) for v in (*E0,*F0))
    lam=len(inter(HR,BO))
    rk=rank(matrix(H,R,R));assert kappa<=lam<=min(r-s-rk,kappa+2*(z-rho-kappa-sigma)),(H,meta,lam,r,rk)
    egroup=defaultdict(list);fgroup=defaultdict(list)
    for P in subspaces(E):egroup[inter(P,C)].append(P)
    for Q in subspaces(F):fgroup[inter(Q,C)].append(Q)
    checks=0
    for J,Ps in egroup.items():
        for P in Ps:
            for Q in fgroup[J]:
                if rank(matrix(O,P,Q)):continue
                j0=len(J);x=len(P)-j0;y=len(Q)-j0
                S=basis((*P,*Q));ell=len(S);j=len(inter(S,R));eta=j-j0
                alpha=rank(matrix(O,P,F));beta=rank(matrix(O,E,Q))
                P0=inter(P,E0);Q0=inter(Q,F0)
                B0=basis(lin(v,O) for v in (*P0,*Q0))
                b=len(inter(HR,B0))
                assert len(B0)==x+y-alpha-beta-eta
                W0=orth(O,S); B=list(S); Z=[]
                for v in W0:
                    if rank((*B,v))>len(B):B.append(v);Z.append(v)
                hnew=matrix(H,Z,Z);anew=len(Z)-rank(hnew);rnew=len(Z)-rank(polar(hnew))
                snew=len(inter(null(hnew,len(Z)),null(tr(hnew,len(Z)),len(Z))))
                assert snew==s-j+b,(H,P,Q,snew,s,j,b)
                assert s-j0<=snew<=min(anew,rnew,s-j+min(r-s,x+y-alpha-beta-eta)),(H,P,Q,snew)
                # Actual residual right/left kernel spaces, images of E cap S^perp etc.
                e1=inter(E,W0);f1=inter(F,W0)
                assert len(e1)==a-beta and len(f1)==a-alpha
                # Quotient coordinates via linear solve (unique on S+Z).
                coords={lin(v,tuple(B)):v>>ell for v in range(1<<len(B))}
                er=basis(coords[v] for v in e1);fr=basis(coords[v] for v in f1)
                assert len(er)==a-beta-j0-x and len(fr)==a-alpha-j0-y
                assert len(inter(er,fr))==s-j0
                assert rank(matrix(polar(hnew),er,fr))==rho-alpha-beta
                assert all(form(hnew,u,v)==0 for u in range(1<<len(Z)) for v in er)
                assert all(form(hnew,v,u)==0 for u in range(1<<len(Z)) for v in fr)
                checks+=1
    return checks

if __name__=='__main__':
    rng=random.Random(663021)
    forms=checks=0
    for d in range(1,4):
        for H in product(range(1<<d),repeat=d):
            checks+=check_common(H);forms+=1
    for d in range(4,8):
        for _ in range(130):
            H=tuple(rng.randrange(1<<d) for _ in range(d));checks+=check_common(H);forms+=1
    for d in range(4,7):
        for _ in range(40):
            H=[0]*d;q=rng.randrange(1,d)
            for i in range(q):H[i]=rng.randrange(1<<q)
            if not rank(H):continue
            checks+=check_common(tuple(H));forms+=1
    print('common-nullity, profile and residual pair:',forms,'forms,',checks,'witness pairs')
