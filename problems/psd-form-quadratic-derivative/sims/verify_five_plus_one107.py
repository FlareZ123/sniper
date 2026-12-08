#!/usr/bin/env python3
"""Exact certificate: five independent binary ratios >= 103/200, sixth arbitrary.
Only standard-library Fraction arithmetic; no optimizer or sampling.
"""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement
from math import comb

BASE = Q(103,200)
SPLIT = Q(13,100)
SMALL = (Q('0.5839'), Q('0.2742'), tuple(map(Q,['0.88613','0.95359','1.00418','1.04904','1.08323'])))
MOD = (Q('0.58225'), Q('0.2008'), tuple(map(Q,['0.88892','0.95475','1.00446','1.04720','1.08148'])), tuple(map(Q,['0.66976','0.90547','1.01153','1.08595','1.14505'])))
TMAX=Q(19,100)

def prod(xs):
    p=Q(1)
    for x in xs:p*=x
    return p

def avg_e(v):
    return [sum((prod(c) for c in combinations(v,j)),Q(0))/comb(5,j) for j in range(6)]

def xverts(s,H):
    return [(1-s)*Q(j,len(H)-1) for j in range(len(H))]

def ratio0(s,H):
    return s*(H[0]+s)/(H[-1]+s)

def bern2(f,T):
    a,b,c=f(Q(0)),f(T/2),f(T)
    return [a,2*b-(a+c)/2,c]

def caps(s,H):
    X=xverts(s,H); out=[]
    for j in range((len(H)-1)//2):
        def f(t):
            x=(1-t)*X[j]+t*X[j+1]
            A=(1-t)*H[j]+t*H[j+1]+s
            B=(1-t)*H[-1-j]+t*H[-2-j]+s
            return A*B-(x+s)*B-(1-x)*A
        out.extend(bern2(f,Q(1)))
    return out

def masses(s,t):
    p=s/(1+s);q=Q(t)/(1+Q(t))
    C=(10*p*p-5*p+1-(5*p+1)*q)/6
    B=(5*p-1)*(1-q)-4*C
    A=1-q-B-C
    m0=[0,A,B,0,0,C];m1=[(1-p)*q,0,0,0,0,p*q]
    assert sum(m0+m1)==1
    assert sum(j*(m0[j]+m1[j]) for j in range(6))==5*p
    assert sum(j*(j-1)*(m0[j]+m1[j]) for j in range(6))==20*p*p
    assert sum(m1)==q
    assert sum(j*m1[j] for j in range(6))==5*p*q
    return m0,m1

def scaled(m,e):return sum(m[j]*e[5-j] for j in range(6))

def vertices(s,H):
    X=xverts(s,H)
    for I in combinations_with_replacement(range(len(H)),5):
        yield avg_e([X[i] for i in I]),avg_e([H[i] for i in I])

def small():
    s,k,H=SMALL;p=s/(1+s)
    assert 0<ratio0(s,H)<=BASE and TMAX*TMAX/k>=SPLIT
    c=caps(s,H); assert min(c)>0
    m0,m1=masses(s,0);n0,n1=masses(s,TMAX)
    assert min(m0+m1+n0+n1)>=0
    rare=[];dom=[]
    for ef,eh in vertices(s,H):
        V=15*p+(1-p)*(16*ef[5]-eh[5])
        def PQ(t):
            m,_=masses(s,t)
            return 16*(1+t)*scaled(m,ef),(1+t)*scaled(m,eh)
        def R(t):
            P,Q0=PQ(t);return V-Q0/k
        def D(t):
            P,Q0=PQ(t);return (1-t)*P-(1-t+k)*Q0+t*V
        rare.extend([R(Q(0)),R(TMAX)])
        dom.extend(bern2(D,TMAX))
    assert len(rare)==252 and len(dom)==378
    assert min(c)>Q(429,100000) and min(rare)>Q(360,100000) and min(dom)>Q(394,100000)
    print('SMALL cap, rare, dominant lower margins:',*[float(min(v)) for v in [c,rare,dom]])
    print('SMALL base endpoint',float(ratio0(s,H)),'maximum special ratio',float(TMAX*TMAX/k))

def moderate():
    s,t,H,J=MOD
    assert 0<ratio0(s,H)<=BASE and 0<ratio0(t,J)<=SPLIT
    c=caps(s,H)+caps(t,J);assert min(c)>0
    m0,m1=masses(s,t);assert min(m0+m1)>=0
    res=[]
    for ef,eh in vertices(s,H):
        P0=16*scaled(m0,ef);Q0=scaled(m0,eh)
        P1=16*scaled(m1,ef);Q1=scaled(m1,eh)
        for X,Y in zip(xverts(t,J),J):
            res.append(P0*X-Q0*Y+P1-Q1)
    assert len(res)==630 and min(res)>Q(384,100000)
    assert min(c)>Q(429,100000)
    print('MOD cap, reserve lower margins:',float(min(c)),float(min(res)))
    print('MOD base endpoint',float(ratio0(s,H)),'special endpoint',float(ratio0(t,J)))

if __name__=='__main__':
    small();moderate();print('PASS: 18 capacity controls, 252 rare + 378 dominant + 630 moderate reserve controls; exact arithmetic.')
