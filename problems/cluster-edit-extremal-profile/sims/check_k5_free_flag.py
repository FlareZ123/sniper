"""Exact rational certificate: for K5-free A,
1 - 4 e(A) + 64/9 S(A) - 128/27 T(A) >= 1/100.
No external libraries. Root type bits in lexicographic root-pair order.
Each term (r,l,type,v,weight) is the square of a rooted flag combination.
The weight is an integer divided by SCALE.
"""
from itertools import combinations, permutations
from fractions import Fraction
from collections import Counter

SCALE=100000
CERT=[
(1,2,0,(1,0,0,0,0,-1),31979),
(3,1,0,(0,0,0,1,-1,0,0,0),123711),
(3,1,3,(0,0,1,0,-1,0,0,0),208798),
(3,1,3,(1,0,0,0,0,0,0,-1),137836),
(3,1,7,(0,0,0,1,0,-1,0,0),388755),
(1,2,0,(4,2,-2,-10,-1,5),579),
(3,1,1,(10,0,0,-8,5,0,0,0),743),
(3,1,3,(3,9,0,0,0,0,10,-8),654),
(3,1,7,(2,0,0,1,0,1,1,-5),20792),
(1,2,0,(7,-3,9,5,2,-10),867),
(2,1,1,(2,3,3,-5),7314),
(3,1,1,(10,9,9,-8,0,0,0,0),758),
(3,1,1,(9,0,0,10,-10,0,0,0),1412),
(3,1,1,(0,5,-5,0,0,3,-3,0),9068),
(3,1,3,(6,10,-1,0,-1,0,-2,-10),1090),
(3,1,7,(1,0,0,3,0,3,3,-10),14814),
]
PAIRS=list(combinations(range(5),2))
PERMS={k:list(permutations(range(5),k)) for k in (4,5)}

def check(mask):
    g=[[0]*5 for _ in range(5)]
    for i,(a,b) in enumerate(PAIRS):g[a][b]=g[b][a]=(mask>>i)&1
    e=Fraction(mask.bit_count(),10)
    deg=list(map(sum,g))
    s=Fraction(sum(d*(d-1) for d in deg),60)
    t=Fraction(sum(g[a][b]*g[a][c]*g[b][c] for a,b,c in combinations(range(5),3)),10)
    f=1-4*e+Fraction(64,9)*s-Fraction(128,27)*t
    for r,l,typ,v,weight in CERT:
        rp=list(combinations(range(r),2));num=0
        for p in PERMS[r+2*l]:
            rt=p[:r];u=p[r:r+l];w=p[r+l:r+2*l]
            bits=sum(g[rt[a]][rt[b]]<<i for i,(a,b) in enumerate(rp))
            if bits!=typ:continue
            def flag(ext):
                if l==1:return sum(g[x][ext[0]]<<i for i,x in enumerate(rt))
                assert r==1 and l==2
                return sum(g[rt[0]][x] for x in ext)+3*g[ext[0]][ext[1]]
            num+=v[flag(u)]*v[flag(w)]
        f-=Fraction(weight*num,SCALE*len(PERMS[r+2*l]))
    return f

if __name__=='__main__':
    hist=Counter(check(mask) for mask in range(1023))
    print('K5-free labelled graphs:',sum(hist.values()))
    print('distinct residuals:',len(hist))
    print('minimum residual:',min(hist),float(min(hist)))
    assert min(hist)>=Fraction(1,100)
    print('K5 residual:',check(1023),float(check(1023)))
    print('PASS: exact lower margin 1/100')
