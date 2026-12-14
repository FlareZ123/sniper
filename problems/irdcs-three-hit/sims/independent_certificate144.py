#!/usr/bin/env python3
"""Independent exact reconstruction of A37/A40's polygon certificate.
No clipping or original verifier imports. Vertices by pairwise boundary intersection;
section lengths directly from the halfplane inequalities; dense exact elimination.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import lcm

SUPPORT = [0,1,2,3,4,5,13,16,17,18,19,25,36,37,38,39,53,54,56,57,58,71,72,76,77,78,87,88,91,93,109,110,115,117,118,119,120,121,126,127,128,139,140,142,148,149,162,165,170,171,173,181,182,191,192,193,197,199,201,202,209,210,211,213,234,235,236,245,246,248,252,253,254,260,266,268,270,275,278,279,283,291,293,295,299,301,303,304,305,306,307,312,329,330,332,333,334,335,347,348,349,355,356,364,369,376,395,396,397,398,403,405,421,422,423,424,425,428,429,430,431,447,448,452,454,470,471,475,477,491,492,493,494,495,507,509,513,523,524,525,570,571]
FREE = {423:17575162,424:18457670,425:1074769,429:17531186,430:9971982,431:4772844,447:29613615,448:9246494,452:61836422,454:10124664,470:4027145,471:6751396,475:14558552,477:8131064,491:34582721,493:12733645,494:10560071,495:29897554,507:6649485,509:35632517,513:21693228,523:4895421,524:367190,525:24909843,571:1508385}
WITNESSES=(452,429,430,431,260,234,570,571,295,355,356,523,524,507,330,509,332,491,423)

def constraints(m,a,k):
    return ((-1,0,-Q(m,84)),(1,0,Q(m+1,84)),(0,-1,-Q(a,84)),(0,1,Q(a+1,84)),(-1,1,Q(0)),(k-1,1,Q(1)),(-k,-1,-Q(1)))

def vertices(C):
    out=set()
    for (a,b,c),(d,e,f) in combinations(C,2):
        det=a*e-b*d
        if det:
            t=(c*e-b*f)/det;u=(a*f-c*d)/det
            if all(A*t+B*u<=H for A,B,H in C):out.add((t,u))
    return sorted(out)

def cross(p,q,r):
    return (q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0])

def polygons():
    out=[]
    for m in range(12,43):
        for a in range(m+1):
            for k in range(3,7):
                C=constraints(m,a,k); V=vertices(C)
                if any(cross(*vs) for vs in combinations(V,3)):
                    assert all(Q(1,7)<=t<=Q(1,2) and 0<=u<=t and u+(k-1)*t<=1<=u+k*t for t,u in V)
                    out.append((m,a,k,C,V))
    return out

def length(C, x, j=None):
    # Open polygons: solve inequalities in free coordinate t for u=x-j*t,
    # or u for fixed t=x. Strict constant-zero constraints exclude the line.
    low=[];high=[]
    for A,B,H in C:
        if j is not None: coef=A-B*j; bound=H-B*x
        else: coef=B;bound=H-A*x
        if not coef:
            if bound<=0: return Q(0)
        elif coef>0:high.append(bound/coef)
        else:low.append(bound/coef)
    assert low and high
    return max(Q(0),min(high)-max(low))

def two_points(K):
    return [l+(r-l)*Q(j,3) for l,r in zip(K,K[1:]) for j in (1,2)]

def build():
    P=polygons(); assert len(P)==584
    assert len(SUPPORT)==len(set(SUPPORT))==142
    X=sorted({Q(0),Q(1)}|{u+j*t for m,a,k,C,V in P for t,u in V for j in range(k)})
    T=sorted({t for m,a,k,C,V in P for t,u in V})
    assert len(X)==219 and len(T)==93
    xp=two_points(X)
    # Build by independent inequalities, not boundary-edge interpolation.
    def contribution(i,x):
        k,C=P[i][2:4]
        return sum(length(C,x,j) for j in range(k))
    A=[[contribution(i,x) for i in SUPPORT] for x in xp]
    cols=[i for i in SUPPORT if i not in FREE]; assert len(cols)==117
    pos={i:j for j,i in enumerate(SUPPORT)}
    R=[[row[pos[i]] for i in cols]+[1-sum(row[pos[i]]*Q(v,10**6) for i,v in FREE.items())] for row in A]
    # Solve all independent unknowns by conventional dense row echelon elimination.
    for j in range(len(cols)):
        k=next(k for k in range(j,len(R)) if R[k][j])
        R[j],R[k]=R[k],R[j]
        lead=R[j][j]; R[j]=[v/lead for v in R[j]]
        for k in range(j+1,len(R)):
            lead=R[k][j]
            if lead: R[k]=[x-lead*y for x,y in zip(R[k],R[j])]
    assert all(not any(row) for row in R[len(cols):])
    sol=[]
    for j in reversed(range(len(cols))):
        sol.append(R[j][-1]-sum(R[j][i]*sol[len(cols)-1-i] for i in range(j+1,len(cols))))
    w={**{i:Q(v,10**6) for i,v in FREE.items()},**dict(zip(cols,reversed(sol)))}
    assert all(v>0 for v in w.values())
    assert all(sum(a*w[i] for i,a in zip(SUPPORT,row))==1 for row in A)
    assert all(sum(contribution(i,x)*w[i] for i in SUPPORT)<=1 for x in X)
    load=lambda t:sum(w[i]*length(P[i][3],t) for i in SUPPORT)
    mx=max(max(2*load((2*l+r)/3)-load((l+2*r)/3),2*load((l+2*r)/3)-load((2*l+r)/3)) for l,r in zip(T,T[1:]))
    assert mx<Q(99,100) and all(load(t)<Q(99,100) for t in T)
    intervals=[]
    for i in SUPPORT:
        k,V=P[i][2],P[i][4]
        for j in range(k):
            vals=[u+j*t for t,u in V];intervals.append((min(vals),max(vals),i,j))
    I=[]
    for l,r,i,j in sorted(intervals):
        assert l<r
        if I and I[-1][1]>l:I[-1]=(I[-1][0],max(I[-1][1],r))
        else:I.append((l,r))
    assert I==[(Q(j,84),Q(j+1,84)) for j in range(18)]+[(Q(18,84),Q(1))]
    tags={(i,j):next(h for h,(a,b) in enumerate(I) if a<=l<r<=b) for l,r,i,j in intervals}
    for h,i in enumerate(WITNESSES):assert [tags[i,j] for j in range(P[i][2])]==[h]+[18]*(P[i][2]-1)
    assert len(intervals)==553 and lcm(*(x.denominator for x in X))==5040
    print('independent exact halfplane check:',len(P),'polygons,',len(w),'positive cells,',len(A),'point equations,',2*(len(T)-1),'resource limits,',len(intervals),'projections,',len(I),'components')
    print('checked exceptional knot point degrees and modulus loads directly; minimum density',min(w.values()),'maximum one-sided resource load',mx)
    return P,w,X,T,I

if __name__=='__main__':build()
