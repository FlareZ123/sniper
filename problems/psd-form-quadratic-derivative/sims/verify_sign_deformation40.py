#!/usr/bin/env python3
"""Exact all-orbit reserves and spherical-reserve endpoints (Agent 40)."""
from pathlib import Path
from fractions import Fraction as F
from verify_all_sign_endpoints40 import problem, labels
from verify_sign_multiplier40 import solve


def check_deformations():
    seen=set();ok=[];nweights=neq=0
    epsilon=F(1,1000)
    for line in Path(__file__).with_name('interior_endpoint_data40.txt').read_text().splitlines():
        mtext,rest=line.split(': ',1);m=int(mtext)
        cases=rest.split(';');assert len(cases)==m-1
        for k,case in enumerate(cases,1):
            assert (m,k) not in seen;seen.add((m,k))
            if case=='-':continue  # no claim for this boundary stratum
            C,b=problem(m,k)
            assert all(q>0 for p,q in C)  # all feasible strata have positive low sum
            assert len({p for p,q in C if p})>=min(k,3)
            # Subtract a strict positive weight from EVERY orbit column.
            br=[v-epsilon*sum(col[i] for col in C.values()) for i,v in enumerate(b)]
            js=labels(case);assert len(js)==len(set(js))
            M=list(map(list,zip(*(C[j] for j in js))))
            w=solve(M,br);assert all(x.sign()>0 for x in w)
            weights={j:epsilon for j in C}
            for j,x in zip(js,w):weights[j]+=x
            assert all((v-epsilon).sign()>=0 if hasattr(v,'sign') else v>=epsilon for v in weights.values())
            for i,v in enumerate(b):assert sum(weights[j]*col[i] for j,col in C.items())==v
            ok.append((m,k));nweights+=len(C);neq+=len(b)
    assert seen=={(m,k) for m in range(2,15) for k in range(1,m)}
    missing=seen-set(ok)
    assert missing=={(9,8),(11,10),(12,10),(12,11),(13,11),(13,12),(14,12),(14,13)}
    assert len(ok)==83
    print(f'PASS {len(ok)} all-orbit reserves, {nweights} weights >=1/1000, {neq} exact equations')


def moments(m,alpha,kappa):
    # Normalized cubic moments, divided by m after summing each invariant.
    P=15*(1-alpha-kappa)
    U=7*m+8-15*m*alpha-3*(m+4)*kappa
    V=3*m*(m+4)-15*m*m*alpha-(m+4)*(m+2)*kappa
    return P,U,V


def check_radial():
    # m: (sharp spherical reserve, active adjacent-support edge index)
    table={3:(F(2,5),2),4:(F(1,3),2),5:(F(7,27),3),6:(F(1,5),3),7:(F(3,17),4),8:(F(1,8),4),9:(F(5,41),5),10:(F(1,13),5),11:(F(1,15),5),12:(F(1,23),6),13:(F(1,37),6),14:(F(1,53),7),15:(F(0),7),16:(F(0),7)}
    for m,(kappa,s) in table.items():
        P,U,V=moments(m,F(0),kappa);assert V>0
        u,v=U/V,P/V
        lam=(u-F(1,s+1))/(F(1,s)-F(1,s+1))
        assert 0<=lam<=1
        assert u==lam/s+(1-lam)/(s+1)
        assert v==lam/F(s*s)+(1-lam)/F((s+1)**2)
        # The active supporting functional is nonzero and has strictly
        # positive radial value, so increasing kappa cannot work.
        assert s*(s+1)*P-(2*s+1)*U+V==0
        P0,U0,V0=moments(m,F(0),F(0))
        P1,U1,V1=moments(m,F(0),F(1))
        assert s*(s+1)*(P0-P1)-(2*s+1)*(U0-U1)+(V0-V1)>0
    # Binary exact endpoint: pure and mixed both 5, represented by one
    # equal-coordinate atom.  For larger kappa pure-minus-mixed is negative.
    a=15*(1-F(2,3));b=7-3*F(2,3);assert a==b==5
    # Exact combined reserves in dimensions six and seven, using vertices.
    for m,verts in [(6,[(F(0),F(0)),(F(1,9),F(0)),(F(0),F(1,5))]),(7,[(F(0),F(0)),(F(1,15),F(0)),(F(1,39),F(2,13)),(F(0),F(3,17))])]:
        for a,b in verts:
            P,U,V=moments(m,a,b);assert V>0
            assert all(s*(s+1)*P-(2*s+1)*U+V>=0 for s in range(1,m))
            assert (m+1)*U-V-m*P>=0
    print('PASS 16 sharp radial endpoints (m=1,2 direct), combined reserve polygon vertices m=6,7')

if __name__=='__main__':
    check_deformations();check_radial()
