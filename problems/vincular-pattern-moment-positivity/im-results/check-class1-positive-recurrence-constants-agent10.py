"""Exact constants for positive-propagation Class 1 contraction through 9/10."""
from fractions import Fraction as F
for lo,Q,D,U,X0,M,J,r in [(F(4,5),F(17,20),4100,8200,8,10,10,F(1,2)),
                          (F(17,20),F(9,10),800000,1600000,16,16,17,F(1,3))]:
    p=F(1);c=F(1);R0=F(0);KH=F(0);RT=F(0);P0=F(1);PM=F(1)
    N=40
    for j in range(1,N+1):
        p*=1-Q**j;c*=Q**j/(1-Q**j);P0*=1+Q**j*X0;PM*=1+Q**j*M
        R0+=c/((1+(1-Q**j)*X0)*P0)
        rj=c/((1+(1-Q**j)*M)*PM)
        if j<=J:KH+=F(1,M**j)/(p*(1+(1-Q**j)*M))
        else:RT+=rj
    rat=Q**(N+1)/(1-Q**(N+1));tail=c*rat/(1-rat)
    d=p*(1-Q**(N+1)/(1-Q))
    bound=(1+U*(RT+tail))/((1-Q)*(1+M))+F(99,100)*KH
    assert d>F(1,D) and R0+tail<r and 1+r*U<U
    assert lo**J*M>=1 and bound<F(99,100)
    assert bound<(F(949,1000) if Q==F(17,20) else F(887,1000))
    print("PASS exact band",lo,Q)
q=F(89,100);m=30;x=m+1-q
v=1+(1-q*q)*x-q*q*(1-q)**2*x*x
assert q.numerator>m+3 and v==-F(1429473077361,10**12)
print("PASS explicit rational q=89/100")
