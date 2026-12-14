#!/usr/bin/env python3
"""Independent Agent146 audit of the literal 5x5 positive-width box.

Uses explicit closed coefficient formulas rather than the author's expression
DSL. Quadratic witness checks use exact Q(sqrt(2)) pair arithmetic.
"""
from fractions import Fraction as Q
from dataclasses import dataclass
from itertools import combinations
from functools import reduce
import json


def iprod(xs):
    return reduce(imul,xs,(Q(1),Q(1)))


def imul(a,b):
    z=[x*y for x in a for y in b]
    return min(z),max(z)


def iadd(a,b):
    return a[0]+b[0],a[1]+b[1]


def isub(a,b):
    return a[0]-b[1],a[1]-b[0]


def isum(xs):
    return reduce(iadd,xs,(Q(0),Q(0)))


def scale(s,a):
    return imul((Q(s),Q(s)),a)


@dataclass(frozen=True)
class Quad:
    a:Q
    b:Q=Q(0)
    def __init__(self,a=0,b=0):
        object.__setattr__(self,'a',Q(a));object.__setattr__(self,'b',Q(b))
    def __add__(self,z):
        z=z if isinstance(z,Quad) else Quad(z)
        return Quad(self.a+z.a,self.b+z.b)
    __radd__=__add__
    def __neg__(self):return Quad(-self.a,-self.b)
    def __sub__(self,z):return self+(-z if isinstance(z,Quad) else Quad(-z))
    def __rsub__(self,z):return Quad(z)+-self
    def __mul__(self,z):
        z=z if isinstance(z,Quad) else Quad(z)
        return Quad(self.a*z.a+2*self.b*z.b,self.a*z.b+self.b*z.a)
    __rmul__=__mul__


def determinant(A):
    if not A:return Q(1)
    if len(A)==1:return A[0][0]
    return sum(((-1)**j)*A[0][j]*determinant([r[:j]+r[j+1:] for r in A[1:]]) for j in range(len(A)))


def minor(M,rows,cols):
    return determinant([[M[i][j] for j in cols] for i in rows])


def pmul(a,b):
    out=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return out


def pprod(xs):
    return reduce(pmul,xs,[Q(1)])


def padd(a,b):
    n=max(len(a),len(b))
    return [(a[i] if i<len(a) else Q(0))+(b[i] if i<len(b) else Q(0)) for i in range(n)]


def main():
    E=Q(1,1000);T=(Q(141,100),Q(71,50));K=(Q(-10),Q(10))
    def plus(a):a=Q(a);return a,a+E
    def minus(a):a=Q(a);return a-E,a
    box=[
      [T,minus(1),plus(1),minus(1),plus(1)],
      [plus(1),K,minus(1),plus(2),minus(3)],
      [plus(1),plus(-1),minus(0),K,K],
      [plus(1),minus(Q(-1,2)),K,plus(Q(-3,2)),K],
      [minus(1),plus(Q(-1,3)),K,K,minus(Q(-8,3))]]
    assert all(lo<hi for row in box for lo,hi in row)
    a=[box[1][j+2] for j in range(3)]
    b=[box[j+2][1] for j in range(3)]
    c=[box[j+2][j+2] for j in range(3)]
    v=[box[j+1][0] for j in range(4)]
    u=[box[0][j+1] for j in range(4)]
    A=[Q(1),Q(2),Q(3)];B=[Q(-1),Q(-1,2),Q(-1,3)];C=[Q(0),Q(-3,2),Q(-8,3)]
    lam=[Q(7,6),Q(-8,3),Q(3,2)]
    P=[isub(imul(T,a[j]),imul(v[0],u[j+1])) for j in range(3)]
    QQ=[isub(imul(T,b[j]),imul(v[j+1],u[0])) for j in range(3)]
    D=[isub(imul(T,c[j]),imul(v[j+1],u[j+1])) for j in range(3)]
    W=[scale(lam[j],isub(scale(C[j],T),(Q(1),Q(1)))) for j in range(3)]
    def allDexcept(*omit):return iprod([D[k] for k in range(3) if k not in omit])
    da=[scale(-1,iprod([W[j],T,QQ[j],allDexcept(j)])) for j in range(3)]
    db=[scale(-1,iprod([W[j],T,P[j],allDexcept(j)])) for j in range(3)]
    dc=[scale(-1,imul(T,isum([iprod([W[h],P[h],QQ[h],allDexcept(j,h)]) for h in range(3) if h!=j]))) for j in range(3)]
    dv=[isum([iprod([W[j],u[j+1],QQ[j],allDexcept(j)]) for j in range(3)])]
    du=[isum([iprod([W[j],v[j+1],P[j],allDexcept(j)]) for j in range(3)])]
    for j in range(3):
        dv.append(iadd(iprod([W[j],u[0],P[j],allDexcept(j)]),
                        isum([iprod([W[h],P[h],QQ[h],u[j+1],allDexcept(j,h)]) for h in range(3) if h!=j])))
        du.append(iadd(iprod([W[j],v[0],QQ[j],allDexcept(j)]),
                        isum([iprod([W[h],P[h],QQ[h],v[j+1],allDexcept(j,h)]) for h in range(3) if h!=j])))
    names=['a1','a2','a3','b1','b2','b3','c1','c2','c3','v1','v2','v3','v4','u1','u2','u3','u4']
    signs=[-1,1,-1,1,-1,1,-1,1,-1,1,1,1,-1,-1,1,-1,1]
    bounds=[scale(s,z) for s,z in zip(signs,da+db+dc+dv+du)]
    assert all(lo>4 for lo,hi in bounds)
    H0=[Q(0)]
    for j in range(3):
        factors=[[Q(-1),A[j]],[Q(-1),B[j]],[Q(-1),C[j]]]
        factors += [[Q(-1),C[k]] for k in range(3) if k!=j]
        term=[-lam[j]*x for x in pprod(factors)]
        H0=padd(H0,term)
    assert H0==[Q(0)]*6
    cycle=padd(pprod([[-1,A[0]],[-1,B[0]],[-1,C[1]]]),
               [-x for x in pprod([[-1,A[1]],[-1,B[1]],[-1,C[0]]])])
    assert cycle==[Q(0),Q(-3),Q(0),Q(3,2)]

    S=Quad(0,1);z=Quad
    M=[[S,z(1),z(1),z(1),z(1)],
       [z(1),S,z(1),z(2),z(3)],
       [z(1),z(-1),z(0),z(-1,-1),z(-2,-2)],
       [z(1),z(Q(-1,2)),z(Q(-1,2),Q(1,2)),z(Q(-3,2)),z(Q(-5,2),Q(-1,2))],
       [z(1),z(Q(-1,3)),z(Q(-2,3),Q(2,3)),z(Q(-5,3),Q(1,3)),z(Q(-8,3))]]
    triples=list(combinations(range(5),3))
    assert all(minor(M,rr,cc)==z(0) for rr in triples for cc in triples)
    assert minor(M,(0,1),(0,1))==z(1)
    for i in range(5):
        for j in range(5):
            enclosure=iadd((M[i][j].a,M[i][j].a),scale(M[i][j].b,T))
            assert box[i][j][0]<=enclosure[0]<=enclosure[1]<=box[i][j][1]
    q=Q(141,100)
    N=[[q,1,1,1,1],[1,2/q,1,2,3],
       [1,-1,0,-q-1,-2*q-2],
       [1,Q(-1,2),(q-1)/2,Q(-3,2),-(q+5)/2],
       [1,Q(-1,3),(2*q-2)/3,(q-5)/3,Q(-8,3)]]
    N=[[Q(x) for x in row] for row in N]
    assert all(lo<=N[i][j]<=hi for i,row in enumerate(box) for j,(lo,hi) in enumerate(row))
    fours=list(combinations(range(5),4))
    assert all(minor(N,rr,cc)==0 for rr in fours for cc in fours)
    leading3=minor(N,(0,1,2),(0,1,2))
    assert leading3==Q(-119,14100)
    print(json.dumps({'literal_box':[[[str(lo),str(hi)] for lo,hi in row] for row in box],
                      'independent_derivative_intervals':{n:[str(lo),str(hi)] for n,(lo,hi) in zip(names,bounds)},
                      'minimum_independent_lower_bound':str(min(lo for lo,hi in bounds)),
                      'H_base_coefficients':[str(x) for x in H0],
                      'cycle_coefficients':[str(x) for x in cycle],
                      'rational_leading_three_minor':str(leading3),
                      'checks':{'all25positivewidth':True,'all17derivatives_above4':True,
                                'all25realwitnessentrybounds':True,'real100threeminorszero':True,
                                'realleadingtwominorone':True,'all25rationalwitnessentrybounds':True,
                                'rational25fourminorszero':True,'rationalleadingthreeminornonzero':True}},indent=2))


if __name__=='__main__':main()
