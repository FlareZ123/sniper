#!/usr/bin/env python3
"""Independent exact scalar checks for the separated-parameter criterion."""
from itertools import product

def main():
    total=0; border=set()
    for n,r,b,a,d,m in product(range(2,7),range(2,7),range(1,25),range(1,13),range(1,13),range(1,9)):
        if m*(n-1)>b: continue
        e=b+a-n-(r-1)*d; p=b+a-n+d-r*m
        if e<0 or p<0 or b+d-r*m>n-2: continue
        bound=2*b-r*m+(3-r)*(a+d)-2*n-1
        for dz in range(d+1):
            for u in range(e+1):
                w=u+r*dz-r*a
                if w<0: continue
                h=p+w+a-1-(r-1)*dz
                assert h<=bound
                if n==3 and r==3 and 2*b-3*m<=7 and h>=0:
                    assert 2*b-3*m==7 and dz==d and u==e and h==0
                    border.add((m,b-m))
                total+=1
    assert border=={(3,5),(5,6),(7,7)}
    for a,d in product(range(1,20),range(1,9)):
        e=11+a-2*d; w=11+d-2*a
        if min(e,w)<0: continue
        assert a<=9 and max(a,d,e,w)<21 and max(d,e)>1
        assert 11+a+d-(a+d-10)==21
    for n,q in product(range(3,20),range(1,100)):
        assert 2*((n-1)*q)-n*q+(3-n)*(q+q)==(4-n)*q
        assert 2*((n-1)*q)-n*q+(2-n)*q+(3-n)*q==(3-n)*q
        if n>=4: assert (4-n)*q<=2*n
        assert (3-n)*q<=2*n-1
    print(f'PASS: {total} degree states; ternary border pairs {sorted(border)}; higher-dimensional and monomial criteria')

if __name__=='__main__':
    main()
