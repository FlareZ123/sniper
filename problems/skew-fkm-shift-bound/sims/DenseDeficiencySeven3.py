#!/usr/bin/env python3
"""Exact finite d=7 equal-four-row cap classification.
Only integer/Fraction arithmetic is used for certificate predicates.
Dependencies: NearRectangle126.py and FiniteNearRectangle126.py.
"""
from fractions import Fraction
from functools import lru_cache
from math import comb, factorial
from NearRectangle126 import symbolic
from FiniteNearRectangle126 import exact_case, reserve_all

BITS=1024
S=1<<BITS
B=1024
EM=80
H,D=symbolic(7)
E=D-1
K0=max(i-j for i,j in H)
POLYS=[{K0+j-i:v for (i,k),v in H.items() if k==j} for j in range(E+1)]
assert K0==31 and E==26 and all(min(p)>=0 for p in POLYS)

def cd(a,b): return -((-a)//b)
def rat(a,b):
    n=a*S
    return n//b,cd(n,b)
def add(a,b): return a[0]+b[0],a[1]+b[1]
def sub(a,b): return a[0]-b[1],a[1]-b[0]
def scale(a,n): return (a[0]*n,a[1]*n) if n>=0 else (a[1]*n,a[0]*n)

def bernoulli(n):
    bs=[Fraction(1)]
    for i in range(1,n+1):
        bs.append(-sum(comb(i+1,j)*bs[j] for j in range(i))/(i+1))
    return bs
BS=bernoulli(2*EM)
BC=[BS[2*k]/factorial(2*k) for k in range(1,EM+1)]
DC=[BS[2*k]/(2*k) for k in range(1,EM+1)]

# log((1+z)/(1-z)), z in [0,1/3]. Directed geometric remainder.
def atanh_log(n,d):
    assert 0<=3*n<=d
    zl,zh=rat(n,d); yl=zl*zl//S;yh=cd(zh*zh,S)
    pl,ph=zl,zh;lo=hi=0;j=1
    while True:
        lo+=2*pl//j;hi+=cd(2*ph,j)
        pl=pl*yl//S;ph=cd(ph*yh,S);j+=2
        if ph<=2:
            # remaining series <= 2*z^j/(1-z^2) <= 3*z^j
            return lo,hi+3*ph
LG2=atanh_log(1,3)
@lru_cache(maxsize=2048)
def logint(n):
    e=n.bit_length()-1;t=1<<e
    return add(scale(LG2,e),atanh_log(n-t,n+t))

# Sum_{j=m}^infinity j^-r, r>=2. Euler-Maclaurin remainder
# bounded by absolute value of the last Bernoulli term.
@lru_cache(maxsize=30000)
def tail(m,r):
    assert r>=2
    crude=add(rat(1,(r-1)*m**(r-1)),rat(1,m**r))
    if crude[1]<=2:return 0,crude[1]
    lo,hi=add(rat(1,(r-1)*m**(r-1)),rat(1,2*m**r))
    rising=r;power=m**(r+1);m2=m*m
    for k,c in enumerate(BC,1):
        a,b=rat(c.numerator*rising,c.denominator*power)
        lo+=a;hi+=b;err=max(abs(a),abs(b))
        if err<=1 or k==EM:return lo-err,hi+err
        rising*=(r+2*k-1)*(r+2*k);power*=m2
    raise AssertionError

@lru_cache(maxsize=2048)
def digcorr(m):
    lo,hi=rat(1,2*m);power=m*m;m2=power
    for k,c in enumerate(DC,1):
        a,b=rat(c.numerator,c.denominator*power)
        lo+=a;hi+=b;err=max(abs(a),abs(b))
        if err<=1 or k==EM:return lo-err,hi+err
        power*=m2
    raise AssertionError

# Anchor sums at B; for large r stop once each remaining summand is < 1 unit.
@lru_cache(None)
def anchor(r):
    lo=hi=0
    for j in range(1,B):
        a,b=rat(1,j**r);lo+=a;hi+=b
        if a==0:
            hi+=B-1-j;break
    return lo,hi
@lru_cache(None)
def zeta(r):return add(anchor(r),tail(B,r))
GAMMA=add(sub(anchor(1),logint(B)),digcorr(B))

@lru_cache(maxsize=30000)
def harm(m,r):
    # sum_{j=1}^{m-1} j^-r
    if r==0:return (m-1)*S,(m-1)*S
    if m<B:
        lo=hi=0
        for j in range(1,m):
            a,b=rat(1,j**r);lo+=a;hi+=b
            if a==0:hi+=m-1-j;break
        return lo,hi
    if r==1:return sub(add(logint(m),GAMMA),digcorr(m))
    return sub(zeta(r),tail(m,r))

@lru_cache(None)
def deficit(r):
    lo=hi=0
    for j in range(1,15):
        a,b=rat(2 if j<=7 else 1,j**r);lo+=a;hi+=b
    return lo,hi

def mus(j,m=None):return 2 if j<=7 else 3 if j<=14 else 4 if m is None or j<=m-3 else 3 if j==m-2 else 2

@lru_cache(maxsize=512)
def moments(m,kmax,J=None):
    # Full multiset if J=None, else fixed prefix with J<=m-3.
    full=J is None
    if full:J=m-1
    assert J>=14 and (m is None or (J==m-1 if full else J<=m-3))
    if J<B:
        lo=[0]*(kmax+1);hi=lo[:]
        for j in range(1,J+1):
            a,b=(1,j) if m is None else (m-j,m*j)
            n=d=1;mult=mus(j,m if full else None)
            for k in range(1,kmax+1):
                n*=a;d*=b;u,v=rat(mult*n,d);lo[k]+=u;hi[k]+=v
                if u==0:
                    for l in range(k+1,kmax+1):hi[l]+=1
                    break
        return tuple(lo),tuple(hi)
    hh=[]
    for r in range(kmax+1):
        a=sub(scale(harm(J+1,r),4),deficit(r))
        if full:a=sub(sub(a,rat(1,(m-2)**r)),rat(2,(m-1)**r))
        hh.append(a)
    if m is None:return tuple(a[0] for a in hh),tuple(a[1] for a in hh)
    # Expansion of (1/j-1/m)^l. Stop once ALL remaining terms
    # are bounded by a geometric tail < one scale unit.
    assert m>kmax
    lo=[0];hi=[0]
    for l in range(1,kmax+1):
        a=b=0;den=1;binom=1
        for s in range(l+1):
            if s and hh[0][1]*binom*m<=den*(m-l):
                a-=1;b+=1;break
            u,v=hh[l-s]
            if s&1:a-=cd(v*binom,den);b-=u*binom//den
            else:a+=u*binom//den;b+=cd(v*binom,den)
            den*=m
            if s<l:binom=binom*(l-s)//(s+1)
        lo.append(max(0,a));hi.append(b)
    return tuple(lo),tuple(hi)

def g_bounds(M,U):
    a=[];b=[]
    for p in POLYS:
        l=h=0
        for r,v in p.items():
            atM=rat(v,M**r);atU=rat(v,U**r) if U is not None else (0,0) if r else atM
            l+=min(atM[0],atU[0]);h+=max(atM[1],atU[1])
        a.append(l);b.append(h)
    return a,b

# Exact enclosure at rational reference moments P_l/S (not assumed to
# arise from a positive multiset, hence NO truncation of negative e's).
def es(P):
    lo=[S];hi=[S]
    for k in range(1,len(P)):
        a=b=0
        for l in range(1,k+1):
            if l&1:a+=P[l]*lo[k-l];b+=P[l]*hi[k-l]
            else:a-=P[l]*hi[k-l];b-=P[l]*lo[k-l]
        lo.append(a//(k*S));hi.append(cd(b,k*S))
    return lo,hi

def conv(G,el,eh):
    lo=[];hi=[]
    for k in range(len(el)):
        a=b=0
        for i,v in enumerate(G[:k+1]):
            if v>=0:a+=v*el[k-i];b+=v*eh[k-i]
            else:a+=v*eh[k-i];b+=v*el[k-i]
        lo.append(a//S);hi.append(cd(b,S))
    return lo,hi

def coeff_bounds(M,U,kmax,J=None,positive=False):
    # All p_l increase with m, including adding full-product weights.
    ml,mh=moments(M,kmax,J);ul,uh=moments(U,kmax,J)
    P=[(a+b)//2 for a,b in zip(ml,uh)]
    dp=[max(p-a,b-p) for p,a,b in zip(P,ml,uh)]
    if positive:
        # Remove the positive exp((p_1-P_1)*x) multiplier before bounding.
        P[1]=ml[1];dp[1]=0
    gl,gh=g_bounds(M,U);G=[(a+b)//2 for a,b in zip(gl,gh)]
    dg=[max(p-a,b-p) for p,a,b in zip(G,gl,gh)]
    el,eh=es(P);fl,fh=conv(G,el,eh)
    ae=[max(abs(a),abs(b)) for a,b in zip(el,eh)]
    af=[max(abs(a),abs(b)) for a,b in zip(fl,fh)]
    V=[S]
    for k in range(1,kmax+1):V.append(cd(sum(dp[l]*V[k-l] for l in range(1,k+1)),k*S))
    # |E^0 exp(Delta)| and |F^0 (exp(Delta)-1)|, coefficientwise.
    ev=[cd(sum(ae[k-l]*V[l] for l in range(k+1)),S) for k in range(kmax+1)]
    for k in range(kmax+1):
        err=cd(sum(af[k-l]*V[l] for l in range(1,k+1)),S)+cd(sum(v*ev[k-i] for i,v in enumerate(dg[:k+1])),S)
        fl[k]-=err;fh[k]+=err
    return fl,fh,uh[1]

# All coefficients i>=7 are positive for every m>=17, checked by exact
# translated polynomial coefficients in m. This allows a high-index bound.
def high_signs():
    for j in range(7,E+1):
        p={K0+j-r:v for r,v in POLYS[j].items()}
        a=[sum(v*comb(i,k)*17**(i-k) for i,v in p.items() if i>=k) for k in range(max(p)+1)]
        assert min(a)>=0 and a[0]>0,(j,a)

def tailcut(M,U,Hhi):
    g,_=g_bounds(M,U);h=16;p=7
    assert g[p]>0 and min(g[p:h+1])>=0
    for r in range(4,81):
        z=sum(v*r**i*4**(h-i) for i,v in enumerate(g[:h+1]) if i>=p or v<0)
        if z>=S*r**p*4**(h-p):return max(h,cd(r*Hhi,4*S)+h-2)
    raise AssertionError("high-index bound failed")

def es_point(m,k,J=None):
    pl,ph=moments(m,k,J);lo=[S];hi=[S]
    for i in range(1,k+1):
        a=b=0
        for l in range(1,i+1):
            if l&1:a+=pl[l]*lo[i-l];b+=ph[l]*hi[i-l]
            else:a-=ph[l]*hi[i-l];b-=pl[l]*lo[i-l]
        lo.append(max(0,a//(i*S)));hi.append(max(0,cd(b,i*S)))
        assert lo[-1]<=hi[-1]
    return lo,hi

def highratio(M,U,k0,k1,J=None):
    gl,_=g_bounds(M,U);ml,mh=es_point(M,k1,J);ul,uh=es_point(U,k1,J)
    for k in range(k0,k1+1):
        assert ml[k]>0 and uh[k]>0,(M,U,k)
        a=sum(v*ul[k-i] for i,v in enumerate(gl[:min(k,16)+1]) if v>=0)
        b=sum(v*mh[k-i] for i,v in enumerate(gl[:min(k,16)+1]) if v<0)
        assert a*ml[k]+b*uh[k]>=S*ml[k]*uh[k],(M,U,k)

def hybridpos(M,U,J=None):
    _,ph=moments(U,1,J);k=tailcut(M,U,ph[1]);ml,_=moments(M,1,J)
    N=4*M-28 if J is None else 4*J-21
    assert k<=700 and k<N
    t=min(k,cd(3*ml[1],2*S)+10)
    lo,_,_=coeff_bounds(M,U,t,J,True)
    assert all(v>0 and v*M**(K0+i)>=S for i,v in enumerate(lo)),(M,U,J)
    if t<k:highratio(M,U,t+1,k,J)

# Right endpoints and one negative coefficient index. Each interval starts
# one after the preceding right endpoint. No interpolation or scan gaps.
NEGATIVE = [(54,6),(55,6),(56,6),(57,6),(58,6),(59,6),(60,6),(61,6),
(62,6),(63,6),(64,6),(65,6),(66,6),(67,6),(69,7),(71,7),(73,7),(75,7),
(77,7),(79,7),(81,7),(83,7),(86,8),(88,7),(91,8),(95,8),(98,8),(102,8),
(105,8),(109,8),(114,9),(120,9),(127,9),(131,9),(136,9),(142,9),(149,10),
(157,10),(166,10),(176,10),(187,11),(199,11),(212,11),(226,11),(241,11),
(257,12),(274,12),(292,12),(311,12),(331,13),(352,13),(395,14),(439,14),
(484,14),(530,14),(577,15),(625,15),(722,16),(820,16),(919,17),(1019,17),
(1220,18),(1422,18),(1625,19),(2032,20),(2440,21),(2849,21),(3668,22),
(4488,23),(6129,25),(7771,25),(11056,27),(14342,28),(20915,30),(27489,31),
(40638,32),(53788,33),(80089,35),(106391,36),(158996,38),(211602,39),
(316815,41),(527242,44),(737670,45),(1158527,47),(1579385,48),(2421102,50),
(4104537,53),(5787973,54),(9154846,56),(12521720,58),(19255469,59),
(25989219,61),(39456720,63),(52924222,64),(79859227,66),(106794233,67),
(160664246,69),(268404273,72),(376144301,73),(591624358,75),(807104416,77),
(1238064533,79),(1669024651,80),(2530944888,82),(3392865126,84),
(5116705603,86),(6840546081,87),(10288227038,89),(13735907996,90),
(20631269913,92),(27526631831,94),(41317355668,96),(55108079506,97),
(82689527183,99),(110270974861,101),(165433870218,103),(220596765576,104),
(330922556293,107),(441248347011,108),(551574137730,110),(661899928450,111),
(717062823811,111),(772225719173,112),(799807166855,112),(800669087096,112),
(801100047217,112),(801315527278,112),(801423267309,112),(801450202317,112),
(801453569194,112),(801454410914,112),(801454964052,112)]
POSITIVE=[801455064053,801455464058,801457064079,801463464164,801489064505,
801591465870,802001071331,803639493176,810193180557,836407930082,
888837429133,977721172047,1075493289252,1183042618178,1301346879996,
1431481567996,1574629724796,1732092697276,1905301967004,2095832163705,
2305415380076,2535956918084,2789552609893,3068507870883,3375358657972,
3712894523770,4084183976148,4492602373763,4941862611140,5436048872255,
5979653759481,6577619135430,7235381048974,7958919153872,8754811069260,
9630292176187,9999999999999]

def main():
    high_signs()
    reserve_all(7,0,250)
    for m in range(11,54):assert exact_case(7,0,m) is not None,m
    print("PASS 43 small positive integer conductors",flush=True)
    M=54
    for U,k in NEGATIVE:
        assert M<=U
        _,hi,_=coeff_bounds(M,U,k)
        assert hi[k]<0,(M,U,k)
        M=U+1
    assert len(NEGATIVE)==133 and M==801454964053
    print("PASS 133 contiguous negative intervals 54..801454964052",flush=True)
    for U in POSITIVE:
        assert M<=U
        hybridpos(M,U)
        M=U+1
    assert len(POSITIVE)==37 and M==10**13
    print("PASS 37 contiguous positive intervals 801454964053..9999999999999",flush=True)
    hybridpos(M,None,10**12)
    print("PASS infinite tail with fixed prefix J=10^12",flush=True)
    print("EXACT cap m+1 iff 54 <= m <= 801454964052; m otherwise (m>=11).",flush=True)

if __name__=="__main__":main()
