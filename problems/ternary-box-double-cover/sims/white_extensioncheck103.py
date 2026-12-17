#!/usr/bin/env python3
"""Pure rational recursive dual replay through d=20."""
from white_profile103 import LOW,CUTS,row,cmin,F,dot
from pathlib import Path
import json,sys

def verify(path):
    low=dict(LOW)
    for d,mu,terms,answer,ceiling in json.load(open(path)):
        v=[F(mu)*2**k for k in range(d+1)];L=F(mu)*2*3**d
        for tag,w in terms:
            q=F(w);assert q>=0
            if tag[0]=='cut':r,a,b=CUTS[tag[1]];assert r<d
            elif tag[0]=='odd':r=tag[1];a=[F(1,2),F(1,3)];b=1
            elif tag[0]=='slice':r=tag[1];assert r<d;a=[1]*(r+1);b=low[r]
            elif tag[0]=='hull':
                r,a=tag[1:];assert r>=3 and all(x>=0 for x in a)
                assert min(cmin(r,3,0),cmin(r,5,0))==0
                assert min(cmin(r,0,9),cmin(r,0,11))==0
                b=min(dot(a,(2*i,j,cmin(r,i,j))) for i in range(6) for j in range(12) if (i+j)%2 and 3*i+j>=3)
            else:raise ValueError(tag)
            assert 1<=r<=d
            v=[x+q*y for x,y in zip(v,row(d,r,a))];L+=q*b
        assert max(v)<=1 and L==F(answer) and -(-L.numerator//L.denominator)==ceiling
        low[d]=ceiling
        print(d,ceiling,L)
    assert list(range(8,21))==sorted(k for k in low if k>=8)
    print('PASS: all thirteen recursive exact duals')
if __name__=='__main__':verify(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('white_extension103.json'))
