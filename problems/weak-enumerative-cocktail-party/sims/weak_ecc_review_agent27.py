"""Independent exact scalar reconstruction for review B (Agent 27)."""
from fractions import Fraction
from math import ceil, factorial
def rectangular(r):
    return min(Fraction(r**(2*r+h)*factorial(2*r+h)*h**h,
                        (2*r+h)**(2*r+h)*factorial(h)*(r-1)**h)
               for h in range(2*r*(r-1)+1))
EXPECTED = {
    1:[1,1],
    2:[2,4,2],
    3:[6,6,11,7],
    4:[24,24,39,41,82],
    5:[120,120,183,282,321,1640],
    6:[720,720,1056,1952,2052,4801,49184],
    7:[5040,5040,7190,12400,16446,25794,129064,2083831],
    8:[40320,40320,56352,92550,140285,191190,615478,5346796,16777216],
    9:[362880,362880,499247,790656,1123550,1741004,4106133,24751728,43409601,387420489],
}
row=[1,1]
entries=len(row)
for m in range(2,10):
    D=max(factorial(m),ceil(rectangular(m))) if m<=7 else m**m
    nxt=[]
    for d in range(m):
        A=min(row[d:])
        B=(A*m**d+(m-1)**d-1)//(m-1)**d
        s=m-d
        nxt.append(min(factorial(m)+s*B,max(s,d+1)*B))
    row=nxt+[D]
    assert row==EXPECTED[m],(m,row)
    assert min(row)>=factorial(m)
    print(m,*row)
    entries+=len(row)
assert entries==54
assert all(v>=factorial(9-d)*9**d for d,v in enumerate(row))
print("PASS",entries,"exact entries; row 9 dominates stronger bound")
