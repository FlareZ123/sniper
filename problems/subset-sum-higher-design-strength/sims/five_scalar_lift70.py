"""Exact scalar-resonance exclusion at fifth-primary exponent >= 25."""
from fractions import Fraction as F
from math import isqrt
from orderfive70 import geom

def main():
    nchecked=0
    for h in range(7,20000,2):
        if h%5 or h%3==0:continue
        nchecked+=1
        D=61*h*h-84*h+24;w=isqrt(D)
        if w*w!=D:continue
        for r,b in ((1,9*h-8),(2,11*h-12)):
            for ss in (b+w,b-w):
                assert ss%20 or not 1<=ss//20<=(5*h-3-2*r)//10,(h,r,ss)
    print('small scalar profiles',nchecked)
    for r,P5,R5,tlo,thi,lo,hi in [(1,1,3,F(59,1000),F(60,1000),F(58,1000),F(61,1000)),(2,3,1,F(159,1000),F(160,1000),F(158,1000),F(161,1000))]:
        assert P5/tlo+R5/(1-tlo)>F(20*19999,19998)
        assert P5/tlo**2>R5/(1-tlo)**2
        assert P5/thi+R5/(1-thi)<20 and 2*(P5+R5)<20
        assert tlo-F(4,19995)>lo and thi+F(4,19995)<hi
        for v in range(5):
            rr=5*v+r;P=sum(rr-i+1 for i in range(1,rr+1) if i%5);R=sum(i-rr-1 for i in range(rr+1,25) if i%5)
            low=F(3998,3999)*(P/hi+R/(1-lo));high=P/lo+R/(1-hi)
            assert low>508 or high<492,(r,v,low,high)
            for T in range(5):
                p=[0]*5;q=[0]*5
                for i in range(1,25):
                    if i%5==0:continue
                    arr=p if i<=rr else q
                    for j in range((rr-i)%25+1):arr[(T-j)*pow(i,-1,5)%5]+=1
                P5v,Q5v=geom(r,T);W=[x+y for x,y in zip(P5v,Q5v)]
                assert len(set(x-v*y-z for x,y,z in zip(p,W,P5v)))==1
                assert len(set(x-(4-v)*y-z for x,y,z in zip(q,W,Q5v)))==1
                zl,zh=(1-hi)/hi,(1-lo)/lo
                best=max(min((p[i]-p[j])*zl-q[i]+q[j],(p[i]-p[j])*zh-q[i]+q[j]) for i in range(5) for j in range(5))
                assert best>2,(r,v,T,best)
    print('scalar 25-layer: 10 rational interval bounds and 50 primitive vector bounds pass')
if __name__=='__main__':main()
