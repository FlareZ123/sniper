#!/usr/bin/env python3
"""Collision class count and positive-certificate density lower bound.
Usage: python verify_collision5_84.py 10 (or 15) > inputs
       python verify_collision5_84.py covers10 covers15
Only positive covers count; a zero search result proves nothing.
"""
from itertools import product, permutations, combinations
from collections import Counter, defaultdict
from fractions import Fraction
import sys
from verify_distinct5_84 import tests, verify

P=list(product(range(5),repeat=2))
U=[(a,b) for a,b in P if (a*a+b*b)%5]
O=(0,0)
T7=((0,1),(1,0),(4,4))
def canon(B):
    out=[]
    for q,r in permutations(B,2):
        a,b=q;c,d=r;det=(a*d-b*c)%5
        if det:
            h=pow(det,-1,5)
            out.append(tuple(sorted(((h*(d*x-c*y))%5,(h*(-b*x+a*y))%5) for x,y in B)))
    return min(out) if out else None
def mul(u,v):return ((u[0]*v[0]-u[1]*v[1])%5,(u[0]*v[1]+u[1]*v[0])%5)
def orbit(B):return {tuple(sorted(mul(u,v) for v in B)) for u in U}
def supports():
    return {min(orbit(B)) for B in combinations(P[1:],3) if canon(B)==T7}
def classify():
    C=Counter(canon(B) for B in combinations(P[1:],3))
    assert C==Counter({((0,1),(0,2),(1,0)):480,
                      ((0,1),(0,4),(1,0)):240,
                      ((0,1),(1,0),(1,1)):240,
                      ((0,1),(1,0),(1,2)):480,
                      ((0,1),(1,0),(2,2)):240,
                      ((0,1),(1,0),(2,4)):240,
                      T7:80,None:24})
    for B,n in sorted(C.items(),key=lambda z:str(z[0])):
        print(B,n,tests((O,O)+B) if B is not None else 'collinear',file=sys.stderr)
def cases(M):
    q=M//5; assert q in (2,3)
    ds=((1,0),(1,1)) if q==2 else ((1,0),)
    def crt(v,w):return tuple((a+5*((pow(5,-1,q)*(b-a))%q))%M for a,b in zip(v,w))
    for B in sorted(supports()):
        for d in ds:
            for rs in product(product(range(q),repeat=2),repeat=3):
                yield (O,crt(O,d))+tuple(crt(v,w) for v,w in zip(B,rs))
def check(M,path):
    expected=set(cases(M)); good=defaultdict(int); hist=Counter()
    for line in open(path):
        vals=list(map(int,line.split()))
        A=tuple(zip(vals[:10:2],vals[1:10:2]));n=vals[10]
        assert A in expected,A
        expected.remove(A)
        if not n:
            assert len(vals)==11
            continue
        a,b,c=vals[11:14];rest=vals[14:]
        assert n==a*c and n in (10,20,50) if M==10 else n==a*c and n==15
        assert M%a==M%c==((M//c)*b)%a==0
        assert len(rest)==3*(n//5)
        verify(A,a,b,c,list(zip(rest[::3],rest[1::3],rest[2::3])))
        B=tuple(sorted((x%5,y%5) for x,y in A[2:]))
        w=(2 if (A[1][0]%2,A[1][1]%2)==(1,0) else 1) if M==10 else 8
        good[B]+=w;hist[n]+=1
    assert not expected,len(expected)
    print('positive cover counts',M,dict(hist))
    return good
if __name__=='__main__':
    if len(sys.argv)==2:
        for A in cases(int(sys.argv[1])):print(*(z for p in A for z in p))
    else:
        classify()
        H=check(10,sys.argv[1]);J=check(15,sys.argv[2])
        extra=Fraction(0)
        for B in sorted(supports()):
            w=len(orbit(B));h=Fraction(H[B],256);j=Fraction(J[B],6561)
            extra+=w*(h+(1-h)*j)
            print(B,w,H[B],J[B])
        p5=Fraction(25*24*23*22*21,25**5)
        p4=Fraction(10*25*24*23*22,25**5)
        p3=Fraction(15*25*528,25**5)
        base=p5+p4*Fraction(1944,2024)+p3
        bound=base+p4*extra/2024
        print('analytic base',base,float(base),'certified lower bound',bound,float(bound))
        assert base==Fraction(379584,390625)
        assert bound>=Fraction(279209351,284765625)
