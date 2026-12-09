from fractions import Fraction as Q
from math import comb

def cost(q,d,c):
    p=Q(1); f=Q(0)
    for j in range(d+1):
        z=(q-j)*(q-c)
        f+=(d+1-j)*p*Q(c,c+z)
        p*=Q(z,c+z)
    return f

def guards(q,d):
    e=d-1; r=q-e
    return (r>=4 and r>e and r>2*e-3
            and r*comb(r,3)>2*comb(q-1,3)
            and (q%2 or (r>2*e and 2*r>q+1
                 and r*comb(r-1,2)>2*comb(2*q-3-r,2))))

cases=[(7,3),(8,3),(9,4),(11,4),(13,5),(16,6),(17,7),
       (19,7),(23,8),(25,9),(27,9),(29,10),(31,10),(32,10)]
for q,d in cases:
    ff=[Q(0)]+[cost(q,d,c) for c in range(1,q)]
    assert all(ff[c-1]+ff[c+1]>=2*ff[c] for c in range(1,q-1))
    b=ff[2]+ff[q-2]
    margin=Q(comb(d+3,3))-(q-1)*b
    assert margin>0 and guards(q,d)
    print(q,d,float(margin))
print("PASS: fourteen exact rank and graph guards")
