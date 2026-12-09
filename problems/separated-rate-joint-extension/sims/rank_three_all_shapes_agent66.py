#!/usr/bin/env python3
"""Exact finite three-row Schur negativity test for integer shifted Bernoulli.
No floating point, no tilt grid, no symbolic dependencies.
"""
import argparse
from itertools import product

def det3(a,b,c):
    return (a[0]*(b[1]*c[2]-b[2]*c[1])
            -a[1]*(b[0]*c[2]-b[2]*c[0])
            +a[2]*(b[0]*c[1]-b[1]*c[0]))

def cubic_coeff(c, xs, powers):
    lo=xs[0]
    A=[]; B=[]
    for j in xs:
        g=j-lo
        den,num=powers[g]
        u=(c+1)**2*den
        A.append((u,u*j,u*j*(j-1)))
        B.append((num*(c+1)**2,num*j*c*(c+1),num*j*(j-1)*c*c))
    z=[0,0,0,0]
    for choices in product((0,1), repeat=3):
        z[sum(choices)]+=det3(*(B[i] if choices[i] else A[i] for i in range(3)))
    return z

def negative_possible(a,b,c,d):
    assert a>0 and d>0
    if b>=0 and c>=0:
        return False
    return b*b*c*c-4*a*c**3-4*d*b**3-27*d*d*a*a+18*a*b*c*d>0

def check(c):
    C=c*(c+1)
    N=6*C
    powers=[(c**i,(c+1)**i) for i in range(N+3)]
    count=0
    for n in range(1,N):
        for l3 in range(n//3+1):
            for l2 in range(l3,(n-l3)//2+1):
                l1=n-l2-l3
                z=cubic_coeff(c,(l3,l2+1,l1+2),powers)
                assert not negative_possible(*z), (c,n,(l1,l2,l3),z)
                count+=1
    k=2*C
    a,b,e,d=cubic_coeff(c,(k,k+1,k+2),powers)
    num,den=4*(c+1)+1,4*(c+1)-1
    assert num*c**k<den*(c+1)**k
    assert a*den**3+b*num*den**2+e*num**2*den+d*num**3<0
    return count

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--max-c",type=int,default=5)
    args=parser.parse_args()
    assert args.max_c>=1
    total=0
    for c in range(1,args.max_c+1):
        count=check(c)
        total+=count
        print(f"c={c}: {count} lower-degree partitions excluded, exact positive-tilt rectangle negative")
    print(f"PASS: {total} lower-degree partitions, {args.max_c} explicit negative rectangles")
if __name__=="__main__":
    main()
