"""Finite excluded-prime certificate for the exact good-content cap formula.
For each nonzero arrangement inclusion-exclusion state compute the real rational
nullspace of the E-row constraints and its positive-definite restricted Gram.
All denominators and the numerator of the restricted Gram determinant are checked.
"""
from collections import Counter
from math import lcm
from sympy import Matrix, factorint
from arrangement51 import compute
from roots51 import gram
from cap_polynomial51 import smith, norm

def real_rows(H):
    out=[]
    # (a+b*zeta)(x+y*zeta)=(ax-by)+(ay+bx+by)*zeta
    for col in H:
        out.append(tuple(x for a,b in zip(col[::2],col[1::2]) for x in (a,-b)))
        out.append(tuple(x for a,b in zip(col[::2],col[1::2]) for x in (b,a+b)))
    return out

def main():
    Hs=compute(verbose=False);G=Matrix([gram(tuple(int(i==j) for i in range(8))) for j in range(8)])
    assert G.is_symmetric() and G.det()==1
    bad={2,3,5};hist=Counter();det_hist=Counter()
    for H,c in Hs.items():
        A=Matrix(real_rows(H)) if H else Matrix.zeros(0,8)
        V=A.nullspace();h=4-len(H)//2;assert len(V)==2*h
        # Each nullspace basis vector has its own identity entry in the free rows.
        D=lcm(*(int(x.q) for v in V for x in v),1)
        W=Matrix.hstack(*V) if V else Matrix.zeros(8,0)
        B=W.T*G*W;det=B.det();assert det>0
        ps=set(factorint(D))|set(factorint(int(det.p)))|set(factorint(int(det.q)))
        for d in smith(H):ps.update(factorint(norm(d)))
        bad.update(ps);hist[tuple(sorted(ps))]+=1;det_hist[(h,str(det))]+=1
    print('states',len(Hs),'bad primes',sorted(bad),'prime-support hist',sorted(hist.items()),flush=True)
    print('det hist',sorted(det_hist.items()),flush=True)
    assert bad <= {2,3,5},bad
if __name__=='__main__':main()
