"""Exact arithmetic diagnostics for surplus-two complement and short-row gaps.
The analytic projection and finite reduction are in the linked research note.
No solver, float, or external dependency is used.
"""
from fractions import Fraction as F
from itertools import product

WINDOW=F(8,2501)
def check():
    # All larger p or q are automatic since each proposed coordinate >=1/7.
    regimes=[
      ("three-multiplicity", F(1,7), F(1,2), lambda p,q,r: (F(q,2)>=r if p==0 else F(p,6)+F(q,2)>r), 4),
      ("four-multiplicity k>=3", F(1,5), F(1,2), lambda p,q,r: (F(q,2)>=r if p==0 else F(p,4)+F(q,2)>r), 3),
      ("four-multiplicity k=2", F(1,5), F(2,5), lambda p,q,r: F(p+2*q,4)>r, 2),
      ("four-multiplicity k=1", F(1,7), F(1,7), lambda p,q,r: F(p+q,6)>r, 1),
    ]
    tested=0
    for name,e,t,premise,k in regimes:
        assert 0<e<=F(1,2) and 0<t<=F(1,2)
        assert k*e>=t and t>=e
        for p,q,r in product(range(8),range(8),(F(1,2),F(1))):
            if premise(p,q,r):
                assert p*e+q*t>=r,(name,p,q,r,e,t)
                tested+=1
    for Q,d,f,e,t in [
      (14,3,1,F(1,7),F(1,2)),
      (13,3,2,F(1,7),F(1,2)),
      (13,4,1,F(1,5),F(1,2)),
      (13,4,1,F(1,5),F(2,5)),
      (13,4,1,F(1,7),F(1,7)),
    ]:
        assert F(Q,2)+d*e+f*(1-t)<8-WINDOW
    assert F(13,2)+F(10,7)<8-WINDOW
    rows=[(a,b) for a in range(7) for b in range(7-a) if a+b]
    assert len(rows)==27
    best=F(1)
    positive=0
    for (a,b),(c,d) in product(rows,repeat=2):
        det=a*d-b*c
        if not det: continue
        x,y=F(d-b,det),F(a-c,det)
        assert a*x+b*y==c*x+d*y==1
        if min(x,y)<=0: continue
        positive+=1
        if x+y<F(1,2): best=min(best,F(1,2)-x-y)
    for a,w in product(range(1,7),range(1,3)):
        cost=F(w,a)
        if cost<F(1,2): best=min(best,F(1,2)-cost)
    assert best==F(1,30) and best/7>WINDOW
    # Counterexample to a coefficient-unrestricted three-variable gap:
    # inverse system (0,1,11),(1,4,0),(4,0,1), all RHS 1.
    x,y,z=F(41,177),F(34,177),F(13,177)
    assert y+11*z==x+4*y==4*x+z==1
    assert x+y+z==F(88,177) and F(1,2)-x-y-z<WINDOW
    # A nonnegative LP dual certifies the displayed point is optimal.
    u,v,w=F(13,177),F(41,177),F(34,177)
    assert v+4*w==u+4*v==11*u+w==1
    assert u+v+w==x+y+z
    print(f"PASS: {tested} complement rows, {len(rows)**2} ordered bases, {positive} positive nonsingular bases, short-row gap {best}, unrestricted three-variable obstruction")
if __name__=="__main__":
    check()
