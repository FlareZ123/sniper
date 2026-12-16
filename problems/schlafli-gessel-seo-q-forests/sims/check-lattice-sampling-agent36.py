"""Exact rational diagnostics for the interpolation bound, Agent 36."""
from fractions import Fraction as F
from math import floor
from itertools import product
def test_exponents():
    count=0
    for d,s in product([F(-101,10),F(-7,2),F(-2),F(-3,4),F(0),F(1,2),F(4,3),F(9)],(0,1)):
        kappa=floor(d+s)
        A=d+s+F(1,2)-kappa
        H=max(0,-kappa); E=F(H*(H+1),2)
        B=-F(kappa*(kappa+1),4)+(s+d)*kappa/2-d*s/2
        ks=[max(i,2*i+kappa) for i in range(40)]
        ss=[sum(ks[:i]) for i in range(40)]
        ds=[max(0,-i-kappa) for i in range(40)]
        es=[sum(ds[:i]) for i in range(40)]
        for i,j in product(range(40),repeat=2):
            k=ks[j]
            xi=(j*k-ss[j]+ss[i]+max(0,ks[i]-k)-i*i
                -(F(s)-F(1,2))*i-F(k*(k+1),4)+F(s*k,2)
                -d*(i+F(s,2)-F(k,2)))
            rhs=(B+A*(j-i)+2*max(0,i-j)+es[i]-es[j]
                 +ds[j]*(A-1)/2-F(ds[j]**2,4)
                 +(ds[i]-ds[j] if i>j else 0))
            assert xi==rhs
            assert xi>=B-E+F(abs(i-j),2)
            count+=1
    return count
def poly_mult(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c
def test_cardinals():
    p=F(1,2); Q=F(1)
    for l in range(1,21):Q*=1-p**l
    Q*=1-p**20
    count=0
    for kappa in (-9,-4,-1,0,1,7):
        for N in range(1,10):
            ks=[max(i,2*i+kappa) for i in range(N+1)]
            ss=[sum(ks[:i]) for i in range(N+1)]
            ts=[p**(-k) for k in ks]
            for j in range(N+1):
                a=[F(1)]
                for l in range(N+1):
                    if l!=j:a=poly_mult(a,[-ts[l]/(ts[j]-ts[l]),1/(ts[j]-ts[l])])
                assert abs(a[0])<=Q**(-2)*p**(j*ks[j]-ss[j])
                for i,v in enumerate(a):
                    assert abs(v)<=Q**(-3)*p**(j*ks[j]-ss[j]+ss[i]+max(0,ks[i]-ks[j]))
                    count+=1
    return count
if __name__=="__main__":
    print("exact exponent identities and bounds:",test_exponents())
    print("exact cardinal coefficient bounds:",test_cardinals())
