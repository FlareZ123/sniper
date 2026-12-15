#!/usr/bin/env python3
"""Exact D=12 exclusion for first-zero-one four-pair threshold cores."""
from fractions import Fraction

D = 12
W = 2 * D + 1

def endpoint_rows():
    rows = []
    for b in range(1, D):
        for h in range(2, D):
            for bp in range(b + 1, D):
                for hp in range(b + 2, h):
                    if h < bp + 2 or b + h > D - 2 or bp + hp > D - 2:
                        continue
                    den = (bp-b)*h*(hp-1) - b*(bp+1)*(h-hp)
                    if den <= 0:
                        continue
                    num = 2*h*hp*(bp-b)
                    if num % den:
                        continue
                    t = num // den
                    if t >= 5:
                        rows.append((b,h,bp,hp,t,den))
    return rows

def q(t,z):
    return 8*z*z + t*(4*z-1)

EXPECTED = [
    (1,5,3,3,5,12), (1,6,2,3,12,3),
    (1,6,3,3,6,12), (1,7,2,3,21,2),
    (1,7,3,3,7,12), (1,8,2,3,48,1),
    (1,8,3,3,8,12), (1,9,2,4,6,12),
    (1,9,3,3,9,12), (1,9,5,3,6,36),
    (2,6,3,4,24,2), (2,6,4,4,6,16),
    (2,8,3,5,10,8), (2,8,4,4,16,8),
    (2,8,5,4,8,24), (3,7,5,5,7,20),
]

def t_data(row):
    b,h,bp,hp,t,_ = row
    z = t*(b+1) - hp*(t-2-4*b)
    n = 2*b*hp*W*W*(t+2)
    return z,n,Fraction(n,z)

def positive_solutions(coeffs,target):
    a,b,c = coeffs
    out=[]
    for x in range(1,target//a+1):
        for y in range(1,(target-a*x)//b+1):
            rem=target-a*x-b*y
            if rem>0 and rem%c==0 and rem//c>=1:
                out.append((x,y,rem//c))
    return out

def main():
    rows=endpoint_rows()
    assert rows == EXPECTED, (rows,EXPECTED)
    classified=[(r,*t_data(r)) for r in rows]
    integral=[(r,v.numerator) for r,z,n,v in classified
              if z>0 and v.denominator==1 and v>0]
    expected=[
        (EXPECTED[1],8750),(EXPECTED[2],2500),(EXPECTED[6],3750),
        (EXPECTED[9],2500),(EXPECTED[10],16250),(EXPECTED[12],5000),
        (EXPECTED[13],7500),(EXPECTED[14],3125)]
    assert integral==expected, integral
    checks=0
    for row,T in integral:
        b,h,bp,hp,t,_=row
        target=T-(t+2)*D*W
        assert target>0
        for f in range(1,D-b-h):
            coeffs=(q(t,D-b),q(t,f+h),q(t,h))
            sols=positive_solutions(coeffs,target)
            assert not sols,(row,f,target,coeffs,sols)
            checks+=1
    assert checks==17
    print("PASS D=12: 16 endpoint candidates; 8 positive integral T cases; 17 exact positive-run exclusions")

if __name__=="__main__":
    main()
