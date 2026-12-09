from fractions import Fraction as F
def scalar(eta,A,B):
    a=1-eta;b0=1+eta
    assert 0<=eta<=1 and A>=0 and B>=0
    d=a+A-4*B
    assert d<=0 or d*d<=4*A*(a+4*b0)
def bound(eta,A,B,u):
    return eta*u*u+(1-u)*A+u*B
certs=[(F(0),F(5,169),F(11,169),F(0),F(1,4)),
       (F(3,40),F(441,10000),F(23,10000),F(1,4),F(4,13)),
       (F(0),F(1,20),F(1,80),F(4,13),F(1))]
for e,A,B,l,r in certs:
    scalar(e,A,B)
    assert max(bound(e,A,B,l),bound(e,A,B,r))<=F(1,26)
    print(e,A,B,l,r,bound(e,A,B,l),bound(e,A,B,r))
print("PASS: exact 27/26 bound scalar certificates")
