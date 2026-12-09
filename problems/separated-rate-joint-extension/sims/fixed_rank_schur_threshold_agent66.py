#!/usr/bin/env python3
"""Exact Gaussian-cosine moment-polynomial root isolation and local Wronskians.
Requires SymPy. No floating-point sign or root decisions.
"""
import argparse
from math import factorial
import sympy as S
v,y,q,h=S.symbols("v y q h", real=True)

def moment(n):
    if n%2: return S.Integer(0)
    a=n//2
    return S.expand(sum(S.Rational(factorial(n)*(-1)**b,
                     factorial(2*b)*2**(a-b)*factorial(a-b))*v**b
                     for b in range(a+1)))

def blocks(d):
    result=[]
    for parity in (0,1):
        ids=list(range(parity,d,2))
        if ids:
            result.append(S.factor(S.Matrix([[moment(i+j) for j in ids]
                                             for i in ids]).det(method="domain-ge")))
    return result

def H(d):
    return S.expand(S.prod(blocks(d)))

def smallest_positive_root(d):
    intervals=[]
    for f in blocks(d):
        if f.is_constant(): continue
        for (a,b), mult in S.Poly(f,v).intervals(eps=S.Rational(1,10**12)):
            if a>0:
                intervals.append((a,b))
            else:
                assert b<=0, ("interval straddles zero",d,a,b)
    assert intervals
    intervals.sort(key=lambda t:t[0])
    a,b=intervals[0]
    assert all(b<cc or (a==b==cc==dd) for cc,dd in intervals[1:]), (d,intervals)
    return a,b

def local_wronskian(d):
    rows=[]
    for i in range(d):
        row=[]
        for j in range(d):
            f=(1-q)*h**j+q*(h-y)**j
            for _ in range(i):
                f=S.diff(f,h)+q*(1-q)*S.diff(f,q)
            row.append(S.expand(f.subs(h,0)))
        rows.append(row)
    return S.factor(S.Matrix(rows).det())

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--max-d",type=int,default=12)
    args=parser.parse_args()
    assert args.max_d>=4
    assert H(2)==1-v
    assert S.expand(H(3)-2*(v-1)*(2*v-1))==0
    assert S.expand(H(4)-4*(2*v-1)*(2*v**3-9*v**2+12*v-3))==0
    P=q*(1-q)
    W2,W3,W4=[local_wronskian(d) for d in (2,3,4)]
    assert S.expand(W2-(1-y*P))==0
    assert S.expand(W3-(2+(y*y-6*y)*P))==0
    assert S.expand(W4-(12-(y-6)**2*(2*y*P-y*y*P*P)))==0
    for d,w in ((2,W2),(3,W3),(4,W4)):
        assert S.expand(w.subs(q,S.Rational(1,2))-H(d).subs(v,y/4))==0
    print("PASS exact rank 2/3/4 local Wronskians and balanced determinants")
    best=None
    for d in range(2,args.max_d+1):
        a,b=smallest_positive_root(d)
        lo,hi=4*d*a,4*d*b
        if best is None or hi<best[0]:
            best=(lo,hi,d)
        elif lo>best[1]:
            pass
        else:
            raise AssertionError(("refine overlapping threshold intervals",d,(lo,hi),best))
        print(f"d={d:2d} v_d in [{a},{b}], minimum rank {best[2]}, A_d ~ {float((best[0]+best[1])/2):.10f}")
    print("PASS exact real-root isolations and finite running minima")
if __name__=="__main__":
    main()
