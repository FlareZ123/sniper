"""Finite small-h remainder of the complete fifth scalar exclusion."""
from math import isqrt
from fractions import Fraction as F

def main():
    count=0;roots=[]
    for h in range(7,3600,2):
        if h%3==0 or h%5==0:continue
        count+=1
        D=61*h*h-84*h+24;y=isqrt(D)
        if y*y!=D:continue
        for r,b in ((1,9*h-8),(2,11*h-12)):
            for ss in (b+y,b-y):
                if ss%20==0 and 1<=ss//20<=(5*h-3-2*r)//10:roots.append((h,ss//20,r))
    assert roots==[(19,1,1)],roots
    print('small-h exact profiles',count,'roots',roots)
    for P,R in ((1,3),(3,1)):
        t=F(1,20)
        assert P/t+R/(1-t)>F(20*99,98)
        assert P/t**2>R/(1-t)**2
        t=F(17,100)
        assert P/t+R/(1-t)<20 and 2*(P+R)<20
    for p in (7,11,13,17):assert all((a*a-24)%p for a in range(p))
    assert 25*300**4>2**10*3628800
if __name__=='__main__':main()
