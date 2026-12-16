#!/usr/bin/env python3
"""Exact input construction for pivot.cpp; no numerical optimization dependencies."""
from fractions import Fraction as F
from math import lcm
import sys

DUALS = {
    8: ((-44695124600,147453396536,213617484000,-296708156584),300139509),
    9: ((-18090172782,41589291267,47023318431,-95613952716),271599029),
    10: ((-3626728104090,16180494511910,20778768858910,-27376251259740),277186353103),
}
MODS = {(9,130):(956012550282805477,2305679145646792500),
        (9,135):(956012550282805477,2305679145646792500)}
T = (0,3,0,1)
SCALE = 10**8
COEFF = ((1,3,7,11),(17,19,23,29))
COUNTS = [1,1,3,9,33,130,593,3088,18548,130652]

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def inverse(M):
    A=[[F(v) for v in row]+[F(i==j) for j in range(4)] for i,row in enumerate(M)]
    for i in range(4):
        j=next(j for j in range(i,4) if A[j][i]); A[i],A[j]=A[j],A[i]
        x=A[i][i]; A[i]=[v/x for v in A[i]]
        for j in range(4):
            if j!=i:
                x=A[j][i]; A[j]=[a-x*b for a,b in zip(A[j],A[i])]
    return [r[4:] for r in A]

def main():
    cap,B=map(int,sys.argv[1:3]); rows=[tuple(map(int,l.split())) for l in open(sys.argv[3])]
    assert all(len(r)==8 and r[1]>0 for r in rows)
    assert [sum(r[0]==s for r in rows) for s in range(1,cap+1)]==COUNTS[:cap]
    rows=[r for r in rows if r[0]<=cap]
    assert len({(r[1],*r[2:6]) for r in rows})==len(rows)
    w,D=DUALS[cap]; L=F(dot(w,T),D); R=B-L; assert R>0
    slack=lambda r:F(D*r[0]*r[1]-dot(w,r[2:6]),D*r[1])
    assert all(slack(r)>=0 for r in rows)
    tight=[r for r in rows if slack(r)==0]; assert len(tight)==4
    M=inverse([[F(r[i+2],r[1]) for r in tight] for i in range(4)])
    tr=lambda v:tuple(dot(row,v) for row in M)
    z=tr(T); a=[]
    for i,r in enumerate(rows):
        s=slack(r)
        if s==0 or s>R: continue
        v=tr(tuple(F(x,r[1]) for x in r[2:6])); f=int(s*SCALE); assert f>0
        a.append((f,i,r[0],v))
    a.sort()
    C=lcm(*(x.denominator for v in [z]+[r[3] for r in a] for x in v))
    mods=tuple(map(int,sys.argv[4:6])) if len(sys.argv)>4 else MODS[cap,B]
    assert len(mods)==2 and all(1<m<2**62 and C%m==0 for m in mods)
    def key(v):
        return tuple(sum(x.numerator*(C//x.denominator)%m*c for x,c in zip(v,k))%m for m,k in zip(mods,COEFF))
    print(B,int(R*SCALE),len(a),*mods,*key(z))
    for f,i,c,v in a: print(f,c,*key(v),i)

if __name__=='__main__': main()
