"""Exact rational certificate: for K5-free A,
1 - 21/5 e(A) + 196/25 S(A) - 686/125 T(A) >= 1/500.
No external libraries. Root type bits in lexicographic root-pair order.
Each term (r,l,type,v,weight) is the square of a rooted flag combination.
The weight is an integer divided by SCALE.
"""
from itertools import combinations, permutations
from fractions import Fraction
from collections import Counter

SCALE=1000000
CERT=[
(2, 1, 1, (0, 1, -1, 0), 418299),
(3, 1, 1, (0, 1, -1, 0, 0, 0, 0, 0), 300520),
(3, 1, 3, (0, 0, 1, 0, -1, 0, 0, 0), 5670035),
(3, 1, 3, (0, 0, 0, 1, 0, -1, 0, 0), 219549),
(3, 1, 7, (0, 1, -1, 0, 0, 0, 0, 0), 2544745),
(3, 1, 1, (16, 12, 12, -30, 14, -17, -17, 0), 583),
(1, 2, 0, (30, -14, 9, 5, 7, -23), 946),
(3, 1, 1, (30, 19, 19, -23, -4, -1, -1, 0), 2593),
(3, 1, 7, (1, 0, 0, 1, 0, 1, 1, -6), 680585),
(2, 1, 1, (8, 23, 23, -30), 1242),
(3, 1, 1, (9, -16, -16, 30, -16, -7, -7, -4), 4639),
(3, 1, 1, (30, 14, 14, -10, -7, -28, -28, 8), 320),
(3, 1, 7, (5, 5, 5, 7, 5, 7, 7, -30), 10209),
(3, 1, 7, (0, 0, -30, -30, 29, 30, 0, 0), 324),
(1, 2, 0, (10, -12, 11, 19, 21, -30), 1464),
(3, 1, 1, (7, 9, 9, -30, 14, 0, 0, 0), 257),
(3, 1, 7, (4, 0, 0, 7, 0, 7, 7, -30), 10054),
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
    f=1-Fraction(21,5)*e+Fraction(196,25)*s-Fraction(686,125)*t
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
    assert min(hist)>=Fraction(1,500)
    print('K5 residual:',check(1023),float(check(1023)))
    print('PASS: exact lower margin 1/500')
