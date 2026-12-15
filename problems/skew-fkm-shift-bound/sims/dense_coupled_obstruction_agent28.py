"""Exact arithmetic certificates for Agent28's coupled infinite obstruction.
The proof is in ../im-results/dense-coupled-obstruction-agent28.md.
No floating point and no search over diagrams.
"""
from fractions import Fraction as Q
from math import factorial, prod

def main():
    n=64
    d,m,u2=64*n,192*n,4*n+3
    x2=2*m+u2
    numerator=prod(u2-2*j for j in range(2*d))*prod((x2+2,x2+4,x2+6))*factorial(m)**3
    denominator=prod((u2+2*j)**2 for j in range(1,d+1))*2*x2*x2*factorial(m-d-1)**2*factorial(m+2*d+3)
    assert numerator>4*denominator>0
    print("R_64 > 4: exact integer certificate")
    lead_num=2**6*126**126*192**576
    lead_den=66**132*128**256*320**320
    assert 4*lead_num>9*lead_den
    a=[Q(5,4),Q(7,4)]*3+[Q(2*j-3,252) for j in range(126)]+[Q(j,192) for j in range(1,193)]*3
    b=[Q(2*j+5,132) for j in range(66)]*2+[Q(j,128) for j in range(128)]*2+[Q(j,320) for j in range(4,324)]
    assert len(a)==len(b)==708
    assert min(a)/64>=-Q(1,2) and min(b)>=0
    assert sum(a)==Q(719,2) and sum(b)==Q(721,2)
    assert sum(x*x for x in a)<716
    assert Q(1,64)+Q(716,64**2)==Q(195,1024)
    assert Q(9,4)*(1-Q(195,1024))>Q(9,5)
    print("R_(n+1)/R_n > 9/5 for n >= 64: exact constants")
    assert Q(3,5)<Q(4,5)**2
    assert Q(65,64)*Q(4,5)<1
    assert 2*(1+4096*64)*Q(3,5)**31<Q(1,10)
    assert Q(11,10)**2<4
    print("uniform diagonal bound < 1/10: exact constants")
    assert 3**348*7**63>11**66*2**128*5**160
    print("g(1/32)+h(3)>0: exact entropy sign")
    print("PASS coupled obstruction d=64n,m=192n,C>=194n+2 for n>=64")

if __name__=="__main__":
    main()
