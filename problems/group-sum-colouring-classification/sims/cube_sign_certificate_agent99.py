#!/usr/bin/env python3
"""Exact polynomial sign certificate for the cube-minus-edge conditional kernel.
Input tables come from cube_lattices.cpp, modes full and A.
All polynomial tests are coefficient comparisons after h=H0+x, x>=0.
"""
import collections, itertools, math, sys
from fractions import Fraction
from math import comb
H0=16

def add(*ps):
    n=max(map(len,ps),default=0)
    return tuple(sum(p[i] if i<len(p) else 0 for p in ps) for i in range(n))
def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):z[i+j]+=x*y
    return tuple(z)
def scale(p,c):return tuple(c*x for x in p)
def shift(p):return tuple(sum(p[i]*comb(i,j)*H0**(i-j) for i in range(j,len(p))) for j in range(len(p)))
def hp(k):return tuple(comb(k,j)*H0**(k-j) for j in range(k+1))
def ab(p):return tuple(abs(x) for x in p)
def nonpos(p):return all(x<=0 for x in p)
def pos(p):return p[0]>0 and all(x>=0 for x in p)
def neg(p):return pos(scale(p,-1))
def show(s,p):print(s,'degree',max((i for i,x in enumerate(p) if x),default=0),'constant',p[0], 'min coeff',min(p),'max coeff',max(p))

def load(path,width,nint):
    D=collections.defaultdict(lambda:[0]*(nint+1))
    for l in open(path):
        z=list(map(int,l.split()));r,div,k,co=z[:4]; assert len(z)==4+width*k
        rows=tuple(tuple(z[4+width*i:4+width*(i+1)]) for i in range(k))
        D[div,rows][nint-r]+=co
    return {k:shift(p) for k,p in D.items()}

# Number of solutions of a system in two H-variables is at most h^e.
# Smith factors are the gcd of entries and gcd of 2x2 minors / gcd entries.
def se(rows,k):
    R=[v[k:k+2] for v in rows]
    g=math.gcd(*(v for r in R for v in r))
    det=math.gcd(*(x[0]*y[1]-x[1]*y[0] for x,y in itertools.combinations(R,2)))
    if not g:return 2
    if not det:return 1+int(g!=1)
    assert det%g==0
    return int(g!=1)+int(det//g!=1)

def relevant(div,rows):
    return not ((1,0,0,0) in rows or (0,0,1,0) in rows or not(any(v[1] for v in rows) or div>=0 and div&2) or not(any(v[3] for v in rows) or div>=0 and div&8))

# Bound t2 times the kernel norm, where appropriate.  The 1/4 factor
# replaces sqrt(h) by h/4 for h>=16; all comparisons are exact.
def norm_bound(div,rows):
    eL,eR=se(rows,0),se(rows,2)
    if div>=0:
        if not rows:
            assert div&3 and div&12
            return hp(2)
        if eL==2 and not any(v[0] or v[1] for v in rows) and eR<=1 and div&3:
            return hp(2)
        if eR==2 and not any(v[2] or v[3] for v in rows) and eL<=1 and div&12:
            return hp(2)
    twice=eL+eR+2*int(div>=0)
    if twice%2:
        assert H0>=16
        return scale(hp((twice+1)//2),Fraction(1,4))
    return hp(twice//2)

I=((1,0,-1,0),(0,1,0,-1));B=((0,1,0,-1),);U=((1,1,-1,-1),);L=((2,1,-2,-1),)
BB=((0,1,0,0),(0,0,0,1));UU=((1,1,0,0),(0,0,1,1));BU1=((0,1,0,0),(0,0,1,1));BU2=((1,1,0,0),(0,0,0,1));BU3=((0,1,-1,-1),);BU4=((1,1,0,-1),)
M1=((1,0,-1,-1),(0,1,0,0));M2=((1,1,-1,0),(0,0,0,1));I0=((1,0,-1,0),(0,1,0,0),(0,0,0,1))
MAIN=[I,B,U,L,BB,UU,BU1,BU2,BU3,BU4,M1,M2,I0]

def negative(path):
    D=load(path,4,9)
    q=lambda rows:D[-1,rows]
    assert q(BU1)==q(BU2) and q(BU3)==q(BU4) and q(M1)==q(M2)
    assert nonpos(q(L)) and nonpos(q(I0)) and nonpos(D[10,()])
    b=add(q(B),ab(q(BB)),ab(q(BU1)),ab(q(BU3)))
    u=add(q(U),ab(q(UU)),ab(q(BU1)),ab(q(BU3)))
    assert neg(b) and neg(u)
    R=(0,); dropped=0; bounded=0
    for (div,rows),p in D.items():
        if not relevant(div,rows):continue
        if div==-1 and rows in MAIN:continue
        if div==10 and not rows:continue
        if div==-1 and len(rows)==1 and rows[0][:2]==tuple(-x for x in rows[0][2:]) and nonpos(p):
            dropped+=1;continue
        R=add(R,mul(ab(p),norm_bound(div,rows)));bounded+=1
    delta=add(q(I),R)
    margin=add(mul(scale(u,-1),scale(delta,-1)),scale(mul(q(M1),q(M1)),-1))
    show('B coefficient',b);show('U coefficient',u);show('negative diagonal plus error',delta);show('completion-of-square margin',margin)
    assert neg(delta) and pos(margin)
    print('negative certificate',len(D),'aggregated patterns;',dropped,'extra PSD kernels dropped;',bounded,'bounded kernels')

def positive(path):
    D=load(path,2,11)
    j=D[-1,()];i=D[-1,((1,-1),)]
    assert pos(j) and nonpos(scale(D[3,()],-1))
    # 52 anomalous systems have >=8 unit pivots; per entry at most h^3,
    # operator norm on h-1 exterior labels at most h^4.
    R=scale(hp(4),52);bounded=0
    for (div,rows),p in D.items():
        if (1,0) in rows or (0,1) in rows:continue
        if (div,rows) in ((-1,()),(-1,((1,-1),)),(3,())):continue
        R=add(R,mul(ab(p),hp(1+int(div>=0))));bounded+=1
    margin=add(i,scale(R,-1))
    show('constant kernel coefficient',j);show('positive diagonal minus error',margin)
    assert pos(margin)
    print('positive certificate',len(D),'aggregated patterns;',bounded,'bounded kernels')

if __name__=='__main__':
    if len(sys.argv)>3:H0=int(sys.argv[3])
    negative(sys.argv[1]);positive(sys.argv[2])
    print('PASS all h >=',H0)
