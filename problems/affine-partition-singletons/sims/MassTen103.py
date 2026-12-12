#!/usr/bin/env python3
"""Exact scalar checks for the F17 mass-ten slope/trajectory theorem.
No external packages, numerical solver or random search. The determinant
identity has total degree 11; evaluation on F17^3 proves it over F17 and
its extensions by polynomial interpolation. The recurrence checks are
coefficient identities (degrees at most two in a,b,c,d).
"""
from itertools import product, combinations_with_replacement
from math import comb

P = 17
inv = [0] + [pow(x, -1, P) for x in range(1, P)]

def integral(a, b, c, x, j):
    e1, e2, e3 = a+b+c, a*b+a*c+b*c, a*b*c
    return sum(k * pow(x, i+j+1, P) * inv[i+j+1]
               for i, k in enumerate((0, -e3, e2, -e1, 1))) % P

for a,b,c in product(range(P), repeat=3):
    u = [integral(a,b,c,x,0) for x in (a,b,c)]
    v = [integral(a,b,c,x,1) for x in (a,b,c)]
    det = (u[1]-u[0])*(v[2]-v[0])-(u[2]-u[0])*(v[1]-v[0])
    rhs = ((a-b)*(a-c)*(b-c))**3*(a*b+a*c+b*c)*pow(360,-1,P)
    assert (det-rhs)%P == 0
print('determinant grid: 4913/4913')

triples = [r for r in combinations_with_replacement(range(P),3)
           if sum(r)%P == 1 and sum(r[i]*r[j] for i,j in ((0,1),(0,2),(1,2)))%P == 0]
assert triples == [(0,0,1),(5,14,16),(7,13,15),(11,12,12)]
assert len({x**3%P for x in range(P)}) == P
print('normalized split triples:', triples)

def recurrence_check(a,b,c,d):
    f = (d,c,b,a)
    f2 = [sum(f[i]*f[j] for i in range(4) for j in range(4) if i+j==k)
          for k in range(7)]
    def moment(i,j):
        n = i+j
        value = (1 if j==0 else 0)
        if n>=3 and j<4: value += n*f[j]
        if n==6 and j<7: value += 3*f2[j]
        if n==7 and j<7: value += 7*f2[j]
        return value*pow(comb(n,j),-1,P)%P
    # P_x = X^4-X^3-dX and P_y = Y^4-aY.
    r1 = moment(5,2)-moment(4,2)-d*moment(2,2)
    r2 = moment(4,3)-moment(3,3)-d*moment(1,3)
    r3 = moment(2,4)-a*moment(2,1)
    assert (r1-(b*(3*d-8)-c*c))%P == 0
    assert (r2-(a*(5-6*d)-5*b*c))%P == 0
    assert (r3-(-4*a*c+7*b*b))%P == 0
    return (r1%P,r2%P,r3%P)==(0,0,0)

survivors=[]; recurrence_count=0
for a,b,c,d in product(range(P),repeat=4):
    if not recurrence_check(a,b,c,d): continue
    recurrence_count += 1
    count = sum((a*t**3+b*t*t+c*t+d)%P in (0,3,5,15) for t in range(P))
    # The infinity direction can split only if a=0, since cube is bijective.
    count += int(a==0)
    if count>=8: survivors.append((a,b,c,d))
assert recurrence_count==33
assert survivors==[(0,0,0,0),(0,0,0,3),(0,0,0,5),(0,0,0,15)]
print('recurrence grid: 83521/83521; 33 recurrence survivors; only constant split tensors:',survivors)
