"""Exact finite rounding checks for the regular TI theorem."""
from fractions import Fraction as F

def check(d):
    count=0
    for n in range(6,35):
        if d==5 and n%2: continue
        k=n//6
        for i in range(n+1):
            for b in range(i+1):
                if i+b>n or (2*d-1)*i>(d-1)*n or (d-1)*b+n>(d+1)*i or b<=2*k:
                    continue
                c=n-i-b
                excess=d*i-d*b-c
                assert excess>=0
                A=min(c//d,excess//((d-1)*(d-2)))
                if d==4:
                    p=F(10*max(0,4*b-3*i)+52*b-26*i-13*A,156)
                else:
                    p=F(103*b-63*i-21*A,140)
                assert p>b-2*k-1,(d,n,i,b,A,p)
                count+=1
    print(f"d={d}: PASS {count} feasible triples")

if __name__=="__main__":
    check(4)
    check(5)
