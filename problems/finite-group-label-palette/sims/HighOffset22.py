#!/usr/bin/env python3
"""Independent scalar checks of the physical-bit high-degree factor bound."""
from itertools import product

def ceildiv(x,d):return -(-x//d)

def bad(h,L):
    out=[]
    for m in range(h+1):
        a,k=(1,m) if 2*m<=h else (3,h-m)
        for c,p,t in product(range(2),range(h+1),range(h+1)):
            z=c+p+t;C=-p-2*min(p,k)-a*c+3*t
            if C>-4:continue
            for b,j in (product(range(p+1),range(t+1)) if c else [(0,0)]):
                Eb=(b+j)*(p-b+t-j)+b if c else z*z//4
                Eg=p-b if c else 0
                low=max(L if c else max(L,p),h*z-2*(Eb+Eg))
                ex=max(0,p-L) if not c else 0
                # For proper Z, d-2tau >= ((L-2)*d+2*ex)/L.
                S=2*Eg+ceildiv((L-2)*low+2*ex,L)
                if c and p==h and z%2==0:
                    S=min(S,2*max(Eg,ceildiv(h*z,2)-Eb))
                if C+S<=-4:out.append((h,m,c,p,t,b,j,C+S))
    return out

if __name__=='__main__':
    for h in range(8,12):assert bad(h,3)==[]
    expected={4:[(4,2,0,4,0,0,0,-4),(4,2,1,4,0,3,0,-4),(4,3,1,4,0,3,0,-4)],
              5:[(5,3,1,5,0,3,0,-4),(5,3,1,5,0,4,0,-4)],6:[],7:[]}
    for h in range(4,8):assert bad(h,4)==expected[h]
    print('PASS lambda=3 h=8..11; lambda=4 h=4..7 exact exceptional table')
