#!/usr/bin/env python3
"""Six-count recovery for strongly regular graphs with one uniform triple class.
Run next to both earlier Agent11 checkers (NetworkX + SymPy).
"""
import importlib.util as il
from pathlib import Path
from fractions import Fraction
import math
import sympy as S
spec=il.spec_from_file_location('z',Path(__file__).with_name('check-sparse-support-recovery-agent11.py'))
z=il.module_from_spec(spec);spec.loader.exec_module(z);b=z.base

def main():
    T=b.representatives();B,C=b.rows(T)
    W={(0,2),(0,3),(1,2),(1,3),(2,3)}
    P=b.sub(set(range(4)),{0,1},W)
    Q=b.sub(set(range(4)),{0,1},W|{(0,1)})
    assert (P,Q)==((4,31,12),(4,63,3))
    forbidden=[k for k in B if k[0]==2 and k[1] in (P,Q) and k[2] in (P,Q)]
    assert len(forbidden)==4
    M=S.Matrix(list(zip(*(b.flow(m) for m in T)))+[r for k,r in B.items() if k[0]<=2 and k not in forbidden])
    assert M.rank()==56
    L=S.Matrix.hstack(*M.nullspace())
    L=L*S.diag(*[math.lcm(*[int(x.q) for x in L[:,j]]) for j in range(6)])
    assert L.rank()==6 and not any(M*L)
    print('rank56 kernel', {hex(m):tuple(L[i,:]) for i,m in enumerate(T) if any(L[i,:])},flush=True)
    # Use existing four-coordinate sparse recurrence in two batches. Only
    # the six-column kernel is changed; core placeholders remain unchanged.
    v,d,l,m=S.symbols('v d l m');x=(v,d,l,m)
    names=[(7,10),(8,10),(9,11),(10,11)]
    supports=[z.support(n,r) for n,r in names]
    assert list(map(len,supports))==[101,80,149,32]
    blocks=[]
    for first,width in [(0,4),(4,2)]:
        z.K={m:tuple(int(c) for c in L[i,first:first+width])+(0,)*(4-width) for i,m in enumerate(T) if any(L[i,:])}
        z.injrep.cache_clear();R=[]
        for (n,r),types in zip(names,supports):
            p={}
            for h in types:
                c=z.poly_coefficient(n,h,r)
                if c:z.add(p,z.inj(n,h),Fraction(c,z.aut(n,h)))
            row=[sum(c[i]*math.prod(u**k for u,k in zip(x,ex)) for ex,c in p.items()) for i in range(z.DIM)]
            assert row[width:]==[0]*(z.DIM-width)
            R.append(row[:width])
        blocks.append(S.Matrix(R))
    A=blocks[0].row_join(blocks[1]);print('sparse rows',A,flush=True)
    assert A==S.Matrix([[-492,0,12,36,24,600],[966,-24,870,2610,1740,-1356],
        [9480*l-8976*m-8424,-240*l+240*m-456,8520*l-8016*m-9360,25560*l-24048*m-29184,17040*l-16032*m-19824,-13200*l+12192*m+19824],
        [-1134,48,-1134,-3234,-2124,-612]])
    for j in range(4):
        J=S.Matrix([r for k,r in C.items() if k[0]==j])*L
        U,p=J.rref();U=U[:len(p),:];assert len(p)==[5,6,6,3][j]
        H=U.col_join(A[:6-len(p),:]);det=S.factor(H.det())
        expected=[-S.Rational(93012,11),1,1,-3456*(630*l-2394*m+90689)][j]
        assert S.expand(det-expected)==0
        print('triple class',j,'rank',len(p),'h',[7,6,6,9][j],'det',det,flush=True)
    assert 90689%6!=0
    # The unrestricted h=10 residual has dimension exactly two. Recover
    # the omitted two root products as supplementary data if available.
    R=S.Matrix([B[k] for k in forbidden])*L;U,p=R.rref();assert len(p)==2
    H=U[:2,:].col_join(A);det=S.factor(H.det());print('h10+two pair-product rows det',det,flush=True)
    assert det!=0
    print('all exact checks PASS',flush=True)
if __name__=='__main__':main()
