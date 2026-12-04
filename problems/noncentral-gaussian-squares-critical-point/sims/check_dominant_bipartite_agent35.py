#!/usr/bin/env python3
"""Exact degree-four positivity certificates for the dominant-source theorem.

Uses only Python's standard library. Coefficients in ascending degree; no
floating point, no sampling or external CAS. Each transformed polynomial is
nonnegative coefficientwise, proving its inequality on 0 <= delta <= 5/4.
"""
from fractions import Fraction as F
from math import comb, gcd, lcm
from functools import reduce


def add(a,b):
    p=[F(0)]*max(len(a),len(b))
    for i,c in enumerate(a): p[i]+=c
    for i,c in enumerate(b): p[i]+=c
    return p


def sc(a,c): return [c*x for x in a]


def mul(a,b):
    p=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): p[i+j]+=x*y
    return p


def transform(p,D=F(5,4)):
    # (1+x)^4 p(D*x/(1+x)).
    assert len(p)<=5
    q=[F(0)]*5
    for j,c in enumerate(p):
        for i in range(5-j): q[i+j]+=c*D**j*comb(4-j,i)
    den=reduce(lcm,(x.denominator for x in q),1)
    ints=[int(x*den) for x in q]
    g=reduce(gcd,ints,0)
    assert g>0
    return tuple(x//g for x in ints)


EXPECTED={
  1:((0,1024,4112,4552,1089),(0,761856,2866688,2480608,15401),
     (0,172032,792576,746656,5987),(4096,21504,35136,20144,1791)),
  2:((0,5120,22912,29844,9477),(0,10240,42496,44232,4251),
     (0,10240,48384,52488,3069),(512,2752,4918,3273,495)),
  3:((0,768,3632,5112,1863),(0,21504,93056,104016,13599),
     (0,3072,14848,17808,2547),(3072,16896,31808,23136,4527)),
  4:((0,12544,61312,90292,35649),(0,351232,1603936,2008576,467997),
     (0,150528,719104,863424,104973),(6272,35168,68522,52753,11877)),
  5:((0,200704,1002512,1520712,632529),(0,802816,3793664,5078880,1483407),
     (0,2408448,11355904,13450464,1223883),(802816,4573184,9131456,7308624,1794411))
}


def certificate(n,z,kind):
    A=[F(1),F(1)]
    d=[F(0),F(1)]
    k=n+3
    den=add([F(3)],sc(A,n-1))
    num=sc(add(mul(z,den),mul(A,add(sc(d,n),z))),k-1)
    E=add(A,z)
    if kind==1:
        f2=mul(z,add(z,add(sc(A,2),[F(-1)])))
    else:
        f2=sc(mul(E,add(E,[F(-1)])),F(n,n+2))
    p=add(sc(mul(mul(den,den),f2),k*k),sc(mul(num,num),-1))
    return transform(p)


def main():
    count=0
    for n,q in [(1,F(7,24)),(2,F(1,2)),(3,F(3,4)),(4,F(3,4)),(5,F(3,4))]:
        assert 0<=q*F(5,4)<=n
        cases=[([F(0)],2),([F(0),q],2),([F(0),q],1),([F(n)],1)]
        got=tuple(certificate(n,z,i) for z,i in cases)
        assert got==EXPECTED[n],(n,got)
        assert all(c>=0 for row in got for c in row)
        count+=len(got)
        print(n,*got)
    assert 2*F(9,4)*F(5,4)<6
    print(f'PASS {count} exact degree-four positivity certificates; all n>=6 analytic')

if __name__=='__main__': main()
