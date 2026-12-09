"""Exact integer/rational replay of the determinant and sign lemmas."""
from math import factorial as f, prod, comb
from fractions import Fraction as Q
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
spec=spec_from_file_location("nearhook",Path(__file__).with_name("nearhook-agent28.py"))
nearhook=module_from_spec(spec);spec.loader.exec_module(nearhook)
tableau=nearhook.tableau

def rising(x,k):return prod(x+i for i in range(k))
def F(m,a,l):
    return sum((-1)**j*Q(rising(m+j,a-1),f(a+j-1)*f(l-j)) for j in range(2,l+1))
def G(m,b,l):
    return sum((-1)**j*Q(rising(m+j,b-1),f(b+j-2)*f(l-j)) for j in range(2,l+1))
def omega(m,a,b,l):
    return rising(m,l)*rising(m+1,b-1)*(Q(rising(m+b,a-b),f(a))*G(m,b,l)-F(m,a,l)/f(b-1))
def R(a,b,l,j):
    return Q(j*rising(b-j,a-b)*f(b-1)**2*f(a+l-1),f(a)*f(a-1)*(l-1)*f(b+l-2))
def sg(x):return (x>0)-(x<0)

if __name__=="__main__":
    ntest=0
    for a in range(2,13):
        for b in range(2,a+1):
            for l in range(2,11):
                shape=(a,b)+(1,)*(l-2); n=sum(shape);cs=tableau(shape)
                for m in range(1,8):
                    assert omega(m,a,b,l)==sum(c*comb(m+n-1-k,n) for k,c in enumerate(cs) if m>k),(a,b,l,m)
                    ntest+=1
    print("exact tableau vs determinant",ntest)
    nsign=0;good=0
    for a in range(2,36):
        for l in range(2,36):
            L=min(a,l-1)
            assert G(0,a,l)-a*F(0,a,l)>0
            for j in range(1,L+1):
                theta=Q(a*(l-1),a+l-1)
                assert sg(G(-j,a,l)-a*F(-j,a,l))==(-1)**(j+1)*sg(j-theta),(a,l,j)
                nsign+=1
    print("equal-row exact sign tests",nsign)
    nsign=0
    for a in range(3,30):
        for b in range(2,a):
            for l in range(2,30):
                L=min(a-1,l-1)
                if any(R(a,b,l,j)>=1 for j in range(1,min(b-1,L)+1)):continue
                good+=1
                assert Q(rising(b,a-b),f(a))*G(0,b,l)-F(0,a,l)/f(b-1)>0
                for j in range(1,L+1):
                    v=Q(rising(b-j,a-b),f(a))*G(-j,b,l)-F(-j,a,l)/f(b-1)
                    assert sg(v)==(-1)**j,(a,b,l,j)
                    nsign+=1
    print("unequal-row satisfying triples",good,"exact sign tests",nsign)
    assert tableau((3,3,2))==(1,10,20,10,1)
    for m in range(1,12):
        assert Q(m*(m+1)**2*(m+2)**2*(m+3)*(3*m*m+9*m+8),2880)==sum(c*comb(m+7-k,8) for k,c in enumerate(tableau((3,3,2))) if m>k)
