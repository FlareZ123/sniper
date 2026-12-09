#!/usr/bin/env python3
"""Exact replay of balanced-sign two-class lifts, Agent 97.
Requires Python 3 and SymPy. No optimization, randomness or floating arithmetic.
Usage: python verify_pair_class97.py [--dump]
"""
import base64, itertools as it, json, math, sys, zlib
from pathlib import Path
from fractions import Fraction as Q
import sympy as sp

D=(1,2,2,4,5,6)
E=[e for e in it.product(*(range(6//d+1) for d in D)) if sum(a*b for a,b in zip(e,D))==6]
assert len(E)==15
V=[tuple(1 if i in T or i==7 else -1 for i in range(8)) for T in it.combinations(range(7),3)]
S=[v for v in V if v[0]==v[7]]
W=[v for v in V if v[0]!=v[7]]
assert (len(S),len(W))==(15,20)

def mul(a,b):
    c=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def power(a,k):
    b=[Q(1)]
    for _ in range(k): b=mul(b,a)
    return b

def raw(z):
    z=[list(map(Q,a)) for a in z]
    s=[z[0][i]+z[-1][i] for i in range(2)]
    d=[z[0][i]-z[-1][i] for i in range(2)]
    b=[s,mul(d,d)]
    for k in (2,4,5,6): b.append([sum(a) for a in zip(*(power(t,k) for t in z[1:7]))])
    out=[]
    for e in E:
        p=[Q(1)]
        for a,k in zip(b,e): p=mul(p,power(a,k))
        assert len(p)==7
        out.append(p)
    return out

def target(X,Y):
    c=[Q(0)]*15
    for v in X:
        for u in Y:
            # coefficient of t^2, divided by binomial(6,2)=15
            for i,p in enumerate(raw(zip(v,u))): c[i]+=p[2]
    return [a/(15*len(X)*len(Y)) for a in c]

def ev(z):
    s=z[0]+z[-1];d=z[0]-z[-1];y=z[1:7]
    b=(s,d*d)+tuple(sum(t**k for t in y) for k in (2,4,5,6))
    return [math.prod(a**k for a,k in zip(b,e)) for e in E]

def row(terms):
    a=[Q(0)]*15
    for k,e in terms:a[E.index(e)]=Q(k)
    return a

def basis(side):
    if side=='S':
        L=[row([(1,e)]) for e in E if e[1]==0]
        O=[0]*8+[2,4,4,4,4,6,6]
        L+=list(map(row,[
            [(1,(4,1,0,0,0,0))],
            [(1,(2,1,1,0,0,0)),(-Q(3,2),(4,1,0,0,0,0))],
            [(1,(0,1,2,0,0,0)),(-3,(2,1,1,0,0,0)),(Q(9,4),(4,1,0,0,0,0))],
            [(1,(0,1,0,1,0,0)),(-Q(1,2),(2,1,1,0,0,0)),(Q(3,8),(4,1,0,0,0,0))],
            [(1,(2,2,0,0,0,0))],
            [(1,(0,2,1,0,0,0)),(-Q(3,2),(2,2,0,0,0,0))],
            [(1,(0,3,0,0,0,0))]]))
    else:
        L=[row([(1,e)]) for e in E if e[0]==0]
        O=[0]*7+[2,4,4,4,4,6,6,6]
        L+=list(map(row,[
            [(1,(2,2,0,0,0,0))],
            [(1,(2,1,1,0,0,0)),(-Q(3,2),(2,2,0,0,0,0))],
            [(1,(2,0,2,0,0,0)),(-3,(2,1,1,0,0,0)),(Q(9,4),(2,2,0,0,0,0))],
            [(1,(2,0,0,1,0,0)),(-Q(1,2),(2,1,1,0,0,0)),(Q(3,8),(2,2,0,0,0,0))],
            [(1,(1,0,0,0,1,0)),(Q(5,16),(2,2,0,0,0,0))],
            [(1,(4,1,0,0,0,0))],
            [(1,(4,0,1,0,0,0)),(-Q(3,2),(4,1,0,0,0,0))],
            [(1,(6,0,0,0,0,0))]]))
        L[12]=[Q(8,5)*a+b for a,b in zip(L[11],L[12])]
    assert sp.Matrix(L).det()!=0
    return L,O

def dot(a,b):return sum(x*y for x,y in zip(a,b))
def cubic(z):return sum(a**3 for a in z)
X=sp.symbols('x')
def poly(a):return sum(sp.Rational(t)*X**i for i,t in enumerate(a))
def positive(p,B):
    p=sp.Poly(p,X)
    assert p.nth(0)!=0
    a=[p.nth(i)*B**i/p.nth(0) for i in range(p.degree()+1)]
    n=len(a)-1
    assert all(sum(a[i]*sp.binomial(k,i)/sp.binomial(n,i) for i in range(k+1))>0 for k in range(n+1))

def endpoint(d,side,T,L,O):
    c,B=Q(d['c']),Q(d['B'])
    assert c>0 and B>0
    cols=[]
    for path in d['paths']:
        z=[tuple(map(Q,a)) for a in path]
        assert len(z)==8
        v,u=zip(*z)
        assert sum(v)==sum(u)==cubic(v)==cubic(u)==0
        assert sum(a*a*b for a,b in z)==sum(a*b*b for a,b in z)==0
        a=raw(z);col=[]
        for l,o in zip(L,O):
            p=[dot(l,[r[k] for r in a]) for k in range(0,7,2)]
            assert all(t==0 for t in p[:o//2]);col.append(poly(p[o//2:]))
        cols.append(col)
    assert len(cols)==15
    b=[]
    for l,o in zip(L,O):
        p=[dot(l,T[k])*(c if k%2 else 1) for k in range(4)]
        assert all(t==0 for t in p[:o//2]);b.append(poly(p[o//2:]))
    M=sp.Matrix(cols).T;b=sp.Matrix(b)
    den=M.det(method='domain-ge');positive(den,B)
    for i in range(15):
        A=M.copy();A[:,i]=b
        num=A.det(method='domain-ge')
        assert num.subs(X,0)/den.subs(X,0)>0
        positive(num,B)
    print(side,'moving-ray endpoint',B,'16 strict Bernstein sign certificates')
    return B

def intervals(d,side,T,L,B):
    for a,b,u,sets in d['intervals']:
        a,b,u=map(Q,(a,b,u))
        assert a==B and a<b and u>0 and len(sets)==2
        for x,Z in zip((a,b),sets):
            assert len(Z)==15 and all(len(z)==8 and any(z) and sum(z)==cubic(z)==0 for z in Z)
            cols=[ev(z) for z in Z]
            M=sp.Matrix([[dot(l,z) for z in cols] for l in L])
            target=[T[0][i]+u*T[1][i]+x*x*T[2][i]+x*x*u*T[3][i] for i in range(15)]
            v=sp.Matrix([dot(l,target) for l in L])
            weights=M.inv()*v
            assert all(w>=0 for w in weights) and M*weights==v
        B=b
    assert B==1
    print(side,len(d['intervals']),'dyadic intervals; 30 exact moment equalities per interval')

def main():
    p=Path(__file__).with_name('pair_class97.b64')
    data=json.loads(zlib.decompress(base64.b64decode(p.read_text())))
    if '--dump' in sys.argv:
        print(json.dumps(data,indent=2));return
    T=[target(A,B) for A,B in ((S,S),(S,W),(W,S),(W,W))]
    for side in ('S','W'):
        L,O=basis(side);U=T if side=='S' else T[::-1]
        B=endpoint(data[side],side,U,L,O)
        intervals(data[side],side,U,L,B)
    print('PASS: both endpoints, all 20 intervals, all finite identities and positivity exact')
if __name__=='__main__':main()
