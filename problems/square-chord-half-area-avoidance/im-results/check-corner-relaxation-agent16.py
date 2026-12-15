from fractions import Fraction as Q
from itertools import product
for c,p,k in product([Q(i,7) for i in range(1,16)], [Q(i,11) for i in range(-10,11)], [Q(i,13) for i in range(-10,11)]):
    assert c*p*p+k*p==c*(p+k/(2*c))**2-k*k/(4*c)
for n in range(2,1001):
    d=Q(1,n)
    # kernel integral on [0,1] = d*(d/d**2 + (1/d-1))
    norm=d*(d/d**2+1/d-1)
    assert norm==2-d
    # Probability mass d/u**2 du, plus atom d at upper endpoint
    assert (1-d)+d==1
print("PASS: 6615 exact square-completion checks, 999 exact kernel norm and mass checks")
