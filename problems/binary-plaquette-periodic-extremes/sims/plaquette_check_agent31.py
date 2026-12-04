"""Exact rational diagnostic for the periodic rectangle-coding decomposition.
The analytic proof, not sampling, establishes all real parameters.
Bit order: top-left, top-right, bottom-left, bottom-right.
"""
from fractions import Fraction as F
from itertools import product


def p2(t):
    return max(F(0), t) ** 2


def geometric(a, b):
    a, b = F(a), F(b)
    p = [F(0)] * 16
    for i, j in product(range(2), repeat=2):
        x0, x1 = (F(0), 1-a) if not i else (1-a, F(1))
        y0, y1 = (F(0), 1-b) if not j else (1-b, F(1))
        levels = [F(1), 1-a+i, 1-b+j, 1-a-b+i+j]
        def area(t):
            return (p2(t-x0-y0)-p2(t-x1-y0)-p2(t-x0-y1)+p2(t-x1-y1))/2
        ts = sorted(set([x0+y0, x1+y1] + [t for t in levels if x0+y0 < t < x1+y1]))
        for lo, hi in zip(ts, ts[1:]):
            z = (lo+hi)/2
            k = sum((z < t) << h for h, t in enumerate(levels))
            p[k] += area(hi)-area(lo)
    assert sum(p) == 1 and min(p) >= 0
    return tuple(p)


def torus(rows):
    m, n = len(rows), len(rows[0])
    c = [0]*16
    for i, j in product(range(m), range(n)):
        k = sum(int(rows[(i+di)%m][(j+dj)%n]) << h
                for h, (di,dj) in enumerate(((0,0),(0,1),(1,0),(1,1))))
        c[k] += 1
    return tuple(F(x,m*n) for x in c)


def linear(*terms):
    return tuple(sum(w*p[k] for w,p in terms) for k in range(16))


def transpose(k):
    return (k&9) | ((k&2)<<1) | ((k&4)>>1)


def revcomp(k):
    return 15 ^ sum(((k>>h)&1)<<(3-h) for h in range(4))


def sym(p):
    return tuple((p[k]+p[transpose(k)]+p[revcomp(k)]+p[transpose(revcomp(k))])/4
                 for k in range(16))


V0 = linear((F(1,2),torus(['0'])),(F(1,2),torus(['1'])))
V1 = linear((F(1,2),V0),(F(1,2),torus(['01'])))
Q = torus(['11','10','10','00'])
G = torus(['1001','0011','0110','1100'])
H = torus(['0110','0011','1001','1100'])


def staircase(m):
    return sym(torus(['1'*(m-r)+'0'*(r+1) for r in range(m)]))


def diagonal(t):
    if t == 0:
        return V0
    m = 1//t  # floor(1/t), >=2
    e = t*(1-2*t)
    w = e*m*(m+1)/(m-1)
    g = 2*t*t
    h = 2*t*t-2*e/(m-1)
    c = 1-w-g-h
    assert min(w,g,h,c) >= 0
    return linear((w,staircase(m)),(g,G),(h,H),(c,V0))


def decomposition(a,b):
    x,y,z = 1-2*a,2*(a-b),2*b
    assert min(x,y,z) >= 0 and x+y+z == 1
    s = x+z
    return linear((s*s,diagonal(z/(2*s)) if s else V0),
                  (y*y+2*x*y,V1),(2*y*z,Q))


def closed_formula(a,b):
    p = [F(0)]*16
    p[0]=p[15]=((1-a-b)**2+(a-b)**2)/2
    p[1]=p[7]=b*(1-a)-b*b/2
    p[2]=p[11]=a*b-b*b/2
    p[4]=p[8]=p[13]=p[14]=b*b/2
    p[5]=(a-b)*(1-a)
    p[10]=a*(1-a-b)
    p[12]=b*(1-2*b)
    return tuple(p)


def main():
    for m in range(2,101):
        p=staircase(m)
        N=m*(m+1)
        assert p[2]==p[4]==p[11]==p[13]==F(1,2*N)
        assert p[8]==p[14]==0 and p[10]==p[12]==F(m-1,N)
        assert p[1]==p[7]==F(m-1,N)
        assert p[0]==p[15]==F((m-1)*(m-2),2*N)
    assert Q == tuple(F(v,8) for v in (0,1,1,0,0,1,0,1,0,0,1,1,2,0,0,0))
    for p,supp in [(G,{1,7,8,14}),(H,{2,4,11,13})]:
        assert p==tuple(F(int(k in supp),4) for k in range(16))
    cases=0
    for d in range(1,26):
        for i in range(d+1):
            for j in range(i+1):
                a,b=F(i,2*d),F(j,2*d)
                assert geometric(a,b)==closed_formula(a,b)==decomposition(a,b),(a,b)
                cases+=1
    print(f'PASS: {cases} exact rational parameter pairs; 99 staircase sizes; three fixed torus certificates')


if __name__ == '__main__':
    main()
