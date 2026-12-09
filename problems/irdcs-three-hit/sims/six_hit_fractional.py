#!/usr/bin/env python3
"""Exact rational certificate: full continuous point degree, modulus load < .99.
Standard-library only; no optimizer or external data needed.
Coordinates (t,u) are normalized modulus and first representative.
"""
from fractions import Fraction as F
from bisect import bisect_left, bisect_right

M = 84
SUPPORT = [0,1,2,3,4,5,13,16,17,18,19,25,36,37,38,39,53,54,56,57,58,71,72,76,77,78,87,88,91,93,109,110,115,117,118,119,120,121,126,127,128,139,140,142,148,149,162,165,170,171,173,181,182,191,192,193,197,199,201,202,209,210,211,213,234,235,236,245,246,248,252,253,254,260,266,268,270,275,278,279,283,291,293,295,299,301,303,304,305,306,307,312,329,330,332,333,334,335,347,348,349,355,356,364,369,376,395,396,397,398,403,405,421,422,423,424,425,428,429,430,431,447,448,452,454,470,471,475,477,491,492,493,494,495,507,509,513,523,524,525,570,571]
# Nonpivot coefficients specified as exact integers / 10^6.
FREE = {423:17575162,424:18457670,425:1074769,429:17531186,430:9971982,431:4772844,447:29613615,448:9246494,452:61836422,454:10124664,470:4027145,471:6751396,475:14558552,477:8131064,491:34582721,493:12733645,494:10560071,495:29897554,507:6649485,509:35632517,513:21693228,523:4895421,524:367190,525:24909843,571:1508385}

def clip(P,A,B,C):
    """Intersect convex polygon with A*t+B*u<=C, keeping cyclic order."""
    Q=[]
    for p,q in zip(P,P[1:]+P[:1]):
        x=A*p[0]+B*p[1]-C; y=A*q[0]+B*q[1]-C
        if x<=0: Q.append(p)
        if x*y<0:
            w=x/(x-y)
            Q.append(tuple(s+w*(v-s) for s,v in zip(p,q)))
    return list(dict.fromkeys(Q))

def area(P):
    return abs(sum(p[0]*q[1]-p[1]*q[0] for p,q in zip(P,P[1:]+P[:1])))/2

def polygons():
    out=[]
    for m in range(12,43):
        for a in range(m+1):
            rec=[(F(m,M),F(a,M)),(F(m+1,M),F(a,M)),(F(m+1,M),F(a+1,M)),(F(m,M),F(a+1,M))]
            for k in range(3,7):
                p=rec
                for A,B,C in [(-1,1,0),(k-1,1,1),(-k,-1,-1)]:
                    p=clip(p,A,B,C)
                    if not p: break
                if len(p)>=3 and area(p)>0:
                    assert all(F(1,7)<=t<=F(1,2) and 0<=u<=t and u+(k-1)*t<=1<=u+k*t for t,u in p)
                    out.append((k,p))
    return out

def section(p,x):
    """Slice length at x away from vertex abscissae, in (x,y) coordinates."""
    yy=[]
    for (u,s),(v,t) in zip(p,p[1:]+p[:1]):
        if min(u,v)<x<max(u,v): yy.append(s+(t-s)*(x-u)/(v-u))
    return max(yy)-min(yy) if yy else F(0)

def grid(knots):
    return [u+(v-u)*f for u,v in zip(knots,knots[1:]) for f in (F(1,3),F(2,3))]

def equations(P):
    # All section functions are affine between successive projected vertices.
    xk=sorted({F(0),F(1)}|{u+j*t for k,p in P for t,u in p for j in range(k)})
    xs=grid(xk); A=[{} for _ in xs]
    for i in SUPPORT:
        k,p=P[i]
        for j in range(k):
            q=[(u+j*t,t) for t,u in p]; lo=min(x for x,y in q); hi=max(x for x,y in q)
            for r in range(bisect_right(xs,lo),bisect_left(xs,hi)):
                c=section(q,xs[r])
                if c: A[r][i]=A[r].get(i,F(0))+c
    return xk,A

def solve(A):
    piv={}
    for eq in A:
        row=eq.copy(); rhs=F(1)
        while row:
            i=min(row); x=row[i]
            if i not in piv:
                piv[i]=({j:v/x for j,v in row.items()},rhs/x)
                break
            base,b=piv[i]; rhs-=x*b
            for j,v in base.items():
                w=row.get(j,F(0))-x*v
                if w:row[j]=w
                else:row.pop(j,None)
        else: assert rhs==0
    assert set(SUPPORT)-set(piv)==set(FREE)
    w={i:F(v,10**6) for i,v in FREE.items()}
    for i,(r,b) in sorted(piv.items(),reverse=True):
        w[i]=b-sum(v*w[j] for j,v in r.items() if j!=i)
    assert len(piv)==117 and len(w)==142
    assert all(v>0 for v in w.values())
    assert all(sum(c*w[i] for i,c in r.items())==1 for r in A)
    return w

def verify():
    P=polygons(); assert len(P)==584
    xk,A=equations(P); assert len(xk)==219
    w=solve(A)
    # Independent resource-capacity evaluation on both one-sided ends of
    # each interval. At a knot itself open interiors cannot increase load.
    tk=sorted({t for k,p in P for t,u in p}); assert len(tk)==93
    maximum=F(0)
    for u,v in zip(tk,tk[1:]):
        a=(2*u+v)/3; b=(u+2*v)/3
        f=sum(w[i]*section(P[i][1],a) for i in SUPPORT)
        g=sum(w[i]*section(P[i][1],b) for i in SUPPORT)
        maximum=max(maximum,2*f-g,2*g-f)
    assert maximum<F(99,100)
    assert sum(w[i]*P[i][0]*area(P[i][1]) for i in SUPPORT)==1
    print(f'PASS: {len(P)} polygons, {len(w)} positive, {len(A)} point equations, {2*(len(tk)-1)} modulus limits')
    print('positive density >=',float(min(w.values())), 'max modulus load =',float(maximum),'(strictly < 99/100, exact)')
    return P,w

if __name__=='__main__': verify()
