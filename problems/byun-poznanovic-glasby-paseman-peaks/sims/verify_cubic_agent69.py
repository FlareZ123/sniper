from math import comb
from fractions import Fraction as F

def main():
    C=F(7,8)*3*F(49,100)**2*F(37,50)*(1+2*F(49,100)**3)
    assert C==F(1152271768473,2000000000000)
    assert C*(1-F(3,400))>F(9,16)
    assert F(3,2)*F(8,15)**3/(1-F(8,15)**3)**2<F(1,3)
    count=0
    for r in range(1,200):
        d=sum(comb(r,i)**3 for i in range(r+1))
        e=sum(comb(r+1,i)**3 for i in range(r+2))
        old=sum(comb(r-1,i)**3 for i in range(r))
        assert (r+1)**2*e==(7*r*r+7*r+2)*d+8*r*r*old
        for m in (3*r,3*r+1,3*r+2):
            b=[comb(m,i)**3 for i in range(r+2)]
            S=sum(b[:-1]); H=(S+b[-1])*d-S*e
            expect=(m==3*r+2 or (m==3*r+1 and r>=6))
            assert H!=0 and (H>0)==expect, (m,r,H)
            count+=1
    assert count==597
    print("PASS: 597 exact cubic threshold signs, 199 recurrence checks, rational margins")

if __name__=="__main__":
    main()
