"""Exact arithmetic for the rough C4 x R partial +2 theorem."""
from fractions import Fraction as Q
def moments(a):
    z=Q(1,2**a)
    return 2*z,2*(a+1)*z,2*(a*a+2*a+3)*z
def poly_tail(a,c0,c1,c2):
    x,y,z=moments(a)
    return c0*x+c1*y+c2*z
H=poly_tail(65,0,304,64)/4
R=poly_tail(32,864,1120,256)
assert H==Q(9343,2305843009213693952)
assert R==Q(4955,33554432)
assert Q(68**2,2**64)<Q(1,2**50)
eta=Q(1,1000)
assert R+2*H+Q(1,2**50)<eta
def F(t): return 0 if t==0 else 1 if t==1 else (4*t*t-2*t)//3
def FH(t): return 2 if t==1 else F(t)
def base(q,k): return 2*q*k+Q(8*k*k-4*k,3)
def PE(q,k): return base(q,k)+(Q(2,3)+Q(4,3)*(k==2) if q==3 else Q(8,3)*(k==1))
def PO(q,k): return base(q,k)+(Q(2,3) if q==3 else Q(8,3))*(k==1)
for q in (3,4):
    for k in range(1,65):
        for delta in range(1 if q==3 else 0,2*k+4,2):
            t=min(2*k,k+(delta+1)//2); u=2*k-t
            normal=max(0,(q-delta)*t+FH(t))+max(0,(q+delta)*u+FH(u))
            assert normal<=PE(q,k),(q,k,delta,normal,PE(q,k))
        for w in range(2*k):
            u=2*k-w; t=(u+1)//2; v=u-t
            structural=(q+Q(w,2))*u+F(t)+F(v)
            assert structural<=PE(q,k),(q,k,w,structural)
    if q==3:
        UE=Q(79,12); UO=Q(77,12)
        assert PE(q,1)==8 and PE(q,2)==22
        budget=(UE-PE(q,1)/8-PE(q,2)/16)/8+UO/16+Q(1,16)+eta
        assert budget==Q(11887,12000)
    else:
        UE=UO=Q(23,3)
        budget=UE/16+UO/32+Q(1,16)+eta
        assert budget==Q(3129,4000)
    assert budget<1
    print('q=',q,'upper bound=',budget,'decimal=',float(budget))
