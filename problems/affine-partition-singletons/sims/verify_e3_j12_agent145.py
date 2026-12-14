"""Exact excess-three incidence exclusion at J<=12. Uses A30's pinned catalog.
Generate lacunary.out with lacunary_pencil_agent30.cpp.
No LP solver used in replay.
"""
from itertools import combinations
from math import comb
from pathlib import Path
import sys
from verify_e3_weighted_six_agent30 import pats, features, rhs, columns, dot

def hist(v):
    W=267
    E=489-34*v
    for h6 in range(3+v+1):
        R=W-6*h6; D=5*R-E
        if not 0<=D<=4*R: continue
        for h5 in range(min(R//5,D//20)+1):
            for h4 in range(min((R-5*h5)//4,(D-20*h5)//12)+1):
                for h3 in range(min((R-5*h5-4*h4)//3,(D-20*h5-12*h4)//6)+1):
                    q=D-20*h5-12*h4-6*h3
                    if q%2: continue
                    h2=q//2; h1=R-5*h5-4*h4-3*h3-2*h2
                    if h1<0: continue
                    h=(h1,h2,h3,h4,h5,h6)
                    assert sum((i+1)*x for i,x in enumerate(h))==W
                    assert sum((i+1)*(5-i)*x for i,x in enumerate(h))==E
                    if sum(h[:5])>=33 and sum(h)>=57: yield h

CUTS=[
[-88,-100,-61,-100,-42,46,-48,18,24,65,39,-100,-100,24,39,42,45,61,41,37,30,100,57,36,87,-6,58,-14,100,-100,100,100,-11,-100,-100,38],
[104,-100,-100,-100,-100,-100,-100,16,28,33,33,28,-38,23,29,37,39,44,32,39,36,58,39,35,33,26,40,16,100,-100,100,-47,-27,-14,-16,-26,100],
[110,-1,-21,-35,-100,-52,-100,-3,-5,-5,33,-45,-38,-4,-4,2,-12,-8,-5,9,-15,9,12,-21,-13,-4,43,-27,100,-100,100,100,100,100,-14,100,100],
[1016,415,172,26,-980,-749,-1000,-106,-167,163,313,-366,6,-148,57,223,-215,-108,91,708,-153,-338,491,-373,-395,-415,149,-343,1000,-1000,1000,1000,1000,1000,1000,1000,1000]
]
if __name__=='__main__':
    unit={tuple(map(int,l.split()[1:7])) for l in Path(sys.argv[1]).read_text().splitlines() if l.startswith('P ')}
    assert len(unit)==367
    for v,y in enumerate(CUTS):
        ts=(241+v,66-2*v,v) if v else (241,66)
        C=list(columns(ts,unit))
        H=list(hist(v))
        assert len(H)==len(set(H))==(6496,5376,4022,2679)[v]
        assert len(C)==(461,3527,3527,3527)[v]
        lo=min(dot(y,c) for c in C)
        hi=max(dot(y,rhs(3,h,ts)) for h in H)
        assert lo>=0 and hi<0
        assert (lo,hi)==(0,(-19461,-3630,-2641,-7510)[v])
        print('PASS',v,len(H),len(C),lo,hi)
