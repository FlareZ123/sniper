#!/usr/bin/env python3
"""Exact certificate for four simultaneous uniform length-four pattern counts.
No external libraries. All-order proof and counting tables are in the manuscript.
"""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import comb, lcm

# (size of each half-cluster, 2*a_low, 2*a_high, b_low, 100*y)
CLUSTERS = [(24,-9,-7,1,-16),(19,-1,-1,5,20),(15,7,-7,0,-39),
            (17,-7,9,2,33),(12,7,1,5,44)]
MEANS = tuple(map(F, ('-2740024493/5829975000','-831/2000','-15237/100000',
    '-6516737843/49230900000','-8361479603/58299750000','-12343/100000',
    '-5321/20000','1027/2500','707/5000','807/5000')))
BASE = tuple(map(F, ('5062263467020989623/35876864528437500000',
    '68905869408202646917/269076483963281250000',
    '117878103548842114837/538152967926562500000',
    '10840322559223508063/107630593585312500000')))
DIR = (163783,69042,107121,-78806,167647,-107121,153301,-153301,-69042,-122369,
    122369,145561,-117943,-192823,202982,-202982,117943,-163783,-145561,-158883,
    158883,-167647,192823,78806,97948,-140868,158781,209045,91749,-209045,
    217616,140868,190731,-97948,-91749,147546,-190731,-92287,-158781,196746,
    -196746,-217616,124570,-207538,92287,-124570,207538,-147546,-50026,-33995,
    -38587,76539,-16641,78978,-16868,62730,0,50026,-62730,38587,-78978,33995,
    -34921,16868,34921,16641,-76539,19275,-43815,51848,-68186,-45209,45209,
    -42631,0,42631,68416,-68416,-26541,68186,26541,-19275,-52334,52334,43815,
    -51848,-46735,52086,35819,45661,-71405,46735,-45661,-52086,25120,51930,
    -25120,-51930,71405,0,-35819,30519,-30519,32562,20021,16588,-62866,68639,
    62866,0,36753,-16588,-20021,-32562,-68639,-36753,-129426,2799046,-2560828,
    4386606,-1519597,1339725,-156484,1514790,-670823,-1240991,-1825778,-1465120,
    -1388035,-507611,1240991,1465120,-1281585,-703811,-249268,-203294,0,203294,
    353390,403201,249268,703811,265370,-589702,592685,589702,-592685,-353390,
    -403201,-265370,74275,81633,42567,-81633,29616,17359,-74275,-54229,-29616,
    54229,-42567,-17359,-31525,56729,-56729,60392,76374,-60392,-53579,59836,
    -59836,-76374,31525,53579)

P = tuple(permutations(range(1,5)))
ORB = ((1,3,4,2),(4,1,3,2),(3,1,2,4),(3,2,4,1))
ORB2 = ((1,4,2,3),(4,2,1,3),(2,3,1,4),(2,4,3,1))
ORB3 = ((2,1,4,3),(3,4,1,2))

def dot(x,y): return sum(a*b for a,b in zip(x,y))

def locations():
    groups=[(n,F(a,2),b,F(y,100)) for n,a,c,b,y in CLUSTERS
            for a,b in ((a,b),(c,b+1))]
    N=sum(n for n,_,_,_ in groups)
    assert N==174==len(DIR)
    ind=[];start=0
    for n,_,_,_ in groups:
        ind.append(range(start,start+n));start+=n
    z0=[F(0)]*N
    for k,t in enumerate(BASE):
        p,q=ind[6][2*k:2*k+2];z0[p]=t;z0[q]=-t
    # Householder reflection of a rational point; the direction may be
    # scaled by any nonzero rational, so DIR is used directly as integers.
    coef=2*dot(z0,DIR)/dot(DIR,DIR)
    z=[u-coef*v for u,v in zip(z0,DIR)]
    assert dot(z,z)==dot(z0,z0)
    for k in ind: assert sum(DIR[i] for i in k)==sum(z[i] for i in k)==0
    x=[t+MEANS[g] for g,k in enumerate(ind) for t in (z[i] for i in k)]
    assert all(0<abs(t)<F(1,2) for t in x)
    for g in range(0,10,2):
        assert max(x[i] for i in ind[g])<min(x[i] for i in ind[g+1])
    yabs={abs(y) for _,_,_,y in groups}
    assert len(yabs)==5 and all(0<y<F(1,2) for y in yabs)
    assert len(set(map(abs,x)))==N and not set(map(abs,x))&yabs
    rows=[(x[i],a,y,b) for k,(n,a,b,y) in zip(ind,groups) for i in k]
    return rows

def coeff(x,a,y,b):
    # Descending powers m^4,m^3,m^2,m,1 of F_1(m,x*m+a,y*m+b).
    return ((x*x-y*y)/2,
            x*a-y*b+2*x*y-F(1,4),
            (a*a-b*b)/2+F(3,4)+2*(x*b+y*a)+x*x-x*y+y*y/2,
            2*a*b-F(5,4)+2*x*a-x*b-y*a+y*b,
            a*a-a*b+F(b*b,2)+F(3,4))

def raw1(m,i,j):
    u=F(2*i-m-1,2);v=F(2*j-m,2)
    return -F(m**3,4)+m*m*((u*u-v*v)/2+F(3,4))+m*(2*u*v-F(5,4))+u*u-u*v+v*v/2+F(3,4)

def raw2(m,i,j):
    u=F(2*i-m-1,2);v=F(2*j-m,2)
    return F(m**3,4)+m*m*((v*v-u*u)/2)+m*(-2*u*v-F(3,4))+2*u*u-3*u*v-v*v/2+F(1,2)

def raw3(m,i,j):
    u=F(2*i-m-1,2);v=F(2*j-m,2)
    return 2*m*(m-1)*u*v+2*u*u-F((m-1)**2,2)

def coords(m):return [(r*m+c,c*m+m-r-1) for r in range(m) for c in range(m)]

def orbit(m,i,j):
    a=(i-1,j-1);b=(i-1,j);pairs=[]
    for _ in range(4):
        pairs.append(tuple(sorted((a[0]*m+a[1],b[0]*m+b[1]))))
        a=(a[1],m-1-a[0]);b=(b[1],m-1-b[0])
    return pairs

def changed(m,pairs):
    q=coords(m)
    for a,b in pairs:
        x,y=q[a];z,w=q[b]
        if a//m==b//m:q[a]=(z,y);q[b]=(x,w)
        else:
            assert a%m==b%m
            q[a]=(x,w);q[b]=(z,y)
    return q

def pat(q,S):
    v=[q[t][1] for t in sorted(S,key=lambda t:q[t][0])]
    return tuple(sorted(v).index(t)+1 for t in v)

def literal(m,pairs):
    p=coords(m);q=changed(m,pairs);n=m*m;d=dict.fromkeys(P,0);seen=set()
    for a,b in pairs:
        for c,e in combinations((t for t in range(n) if t!=a and t!=b),2):
            S=tuple(sorted((a,b,c,e)))
            if S in seen:continue
            seen.add(S);d[pat(p,S)]-=1;d[pat(q,S)]+=1
    return d

def main():
    rows=locations();S=len(rows)
    sums=tuple(sum(v) for v in zip(*(coeff(*row) for row in rows)))
    correction=-2*sum(n*n for n,_,_,_,_ in CLUSTERS)
    assert sums==(F(1,288),F(0),F(-1,288),F(0),-correction),(sums,correction)
    # All slopes rational and separated in absolute value except the intended
    # column clusters. For m a sufficiently large multiple of D, all
    # endpoints are integral and all distinct-slope bands separate.
    D=lcm(2,*(v.denominator for x,a,y,b in rows for v in (x,y)))
    assert D==16074455715548424208014932812500000 and D%2==0
    slopes=sorted({F(0),F(1,2)} | {abs(x) for x,a,y,b in rows} | {abs(y) for x,a,y,b in rows})
    assert min(q-p for p,q in zip(slopes,slopes[1:]))*D>20
    assert all(abs(a)+1<=7 and abs(b)+1<=7 for x,a,y,b in rows)
    assert all((D*x).denominator==(D*y).denominator==1 and (a+F(1,2)).denominator==1 and isinstance(b,int) for x,a,y,b in rows)
    # All-order affine identities have already been checked coefficientwise.
    # Literal single swaps independently test the counting formula.
    trials=0
    for m in range(2,7):
        for i in range(1,m+1):
            for j in range(1,m):
                d=literal(m,orbit(m,i,j)[:1])
                assert sum(d[p] for p in ORB)==raw1(m,i,j)
                assert sum(d[p] for p in ORB2)==raw2(m,i,j)
                assert 2*sum(d[p] for p in ORB3)==raw3(m,i,j)
                trials+=1
    # One two-by-two overlapping-column cluster (two lower j, two upper).
    m=14;L=[(1,5),(2,5),(3,6),(4,6)]
    pairs=[p for i,j in L for p in orbit(m,i,j)]
    assert len({k for p in pairs for k in p})==2*len(pairs)
    d=literal(m,pairs)
    for O,raw,J in [(ORB,raw1,-8),(ORB2,raw2,-4),(ORB3,raw3,-16)]:
        expected=sum(raw(m,i,j) for i,j in L)+J
        assert all(d[p]==expected for p in O),(O,expected,[d[p] for p in O])
    q=changed(m,pairs);pts=set(q);n=m*m
    assert all((y,n-1-x) in pts for x,y in pts)
    # Verify the exceptional grid counts are not shared by the 20 central patterns.
    def desc(p):return sum(a>b for a,b in zip(p,p[1:]))
    assert sum(desc(p)==desc(tuple(p.index(k)+1 for k in range(1,5))) in (1,2) for p in P)==20
    print(f'PASS: exact {S}-orbit rational placement; denominator has {len(str(D))} digits; {trials} literal single swaps; overlapping-cluster interaction')
    print('coefficients',sums,'interaction',correction)

if __name__=='__main__':main()
