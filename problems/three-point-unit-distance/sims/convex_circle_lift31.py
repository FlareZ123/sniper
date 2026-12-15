#!/usr/bin/env python3
"""Exact finite checks of signed-radius convex lifts (Agent 31).
No floating point is used, including the radical enclosures.
"""
from fractions import Fraction as F
from itertools import combinations
from math import isqrt
from random import Random
from halfspace_depth31 import add, sub, scale, dot, cross, norm2, circle_eval, pencil_circle

class IV:
    def __init__(self,a,b=None):
        self.a=F(a)
        self.b=F(a if b is None else b)
        assert self.a<=self.b
    @staticmethod
    def cast(x):
        return x if isinstance(x,IV) else IV(x)
    def __add__(self,y):
        y=IV.cast(y)
        return IV(self.a+y.a,self.b+y.b)
    __radd__=__add__
    def __neg__(self): return IV(-self.b,-self.a)
    def __sub__(self,y): return self+-IV.cast(y)
    def __rsub__(self,y): return IV.cast(y)+-self
    def __mul__(self,y):
        y=IV.cast(y)
        v=(self.a*y.a,self.a*y.b,self.b*y.a,self.b*y.b)
        return IV(min(v),max(v))
    __rmul__=__mul__
    def sq(self):
        a,b=self.a*self.a,self.b*self.b
        return IV(0 if self.a<=0<=self.b else min(a,b),max(a,b))
    def positive(self): return self.a>0
    def nonzero(self): return self.a>0 or self.b<0

def radical(d,bits=320):
    assert d>0
    t=isqrt((d.numerator << (2*bits))//d.denominator)
    a=F(t,1<<bits)
    return IV(a,a if a*a==d else F(t+1,1<<bits))

def dist2(P,Q):
    return sum((IV.cast(a)-IV.cast(b)).sq() for a,b in zip(P,Q))

def det2(a,b): return a[0]*b[1]-a[1]*b[0]
def collinear(a,b,c): return not det2(sub(b,a),sub(c,a))

def inv_data(P,C,o):
    Pn={p:norm2(sub(p,o)) for p in P}
    W={c:circle_eval(c,o) for c in C}
    if not all(Pn.values()) or not all(W.values()): return None
    X=[scale(sub(p,o),1/Pn[p]) for p in P]
    A=[]
    for c in C:
        a=scale(sub(c[:2],o),1/W[c])
        r=(norm2(c[:2])-c[2])/W[c]**2
        w=1/W[c]
        assert norm2(a)-w==r and r>0
        A.append(a+(w,))
    for i,p in enumerate(P):
        for j,c in enumerate(C):
            assert circle_eval(A[j],X[i])==circle_eval(c,p)/(Pn[p]*W[c])
    return X,A

def leading_data(X,C,R):
    B=1+R
    L=4*R*B
    V=[[circle_eval(c,x) for c in C] for x in X]
    mixed=[]
    within=[]
    for i,j in combinations(range(len(X)),2):
        d=norm2(sub(X[i],X[j]))
        K=4*R*R
        within.append(K*d)
        for k in range(len(C)):
            v,w=V[i][k],V[j][k]
            mixed.append(L*L*(v-w)**2+2*K*L*d*(v+w)+K*K*d*d)
    for i,j in combinations(range(len(C)),2):
        d=norm2(sub(C[i][:2],C[j][:2]))
        K=4*B*B
        within.append(K*d)
        for k in range(len(X)):
            v,w=V[k][i],V[k][j]
            mixed.append(L*L*(v-w)**2+2*K*L*d*(v+w)+K*K*d*d)
    powers=[v for row in V for v in row if v]
    if not all(mixed) or not all(within): return False
    if len(set(within))!=len(within) or len(set(powers))!=len(powers): return False
    # Finite family of nonzero linear combinations: disjoint pair sums.
    H=[scale(x,R) for x in X]+[scale(c[:2],B) for c in C]
    S=[add(H[i],H[j]) for i,j in combinations(range(len(H)),2)]
    return len(S)==len(set(S))

def generic_data(P,C,rng):
    for _ in range(500):
        o=(F(rng.randint(-61,61),7),F(rng.randint(-59,59),11))
        T=inv_data(P,C,o)
        if T is None: continue
        X,A=T
        if any(collinear(*tr) for tr in combinations(X,3)): continue
        if len(set(c[:2] for c in A))!=len(A): continue
        if any(collinear(*(c[:2] for c in tr)) and any(cross(sub(tr[1],tr[0]),sub(tr[2],tr[0])))
               for tr in combinations(A,3)): continue
        if not leading_data(X,A,F(-1,4)): continue
        return X,A
    raise AssertionError("finite generic candidate search exhausted")

def choose_R(X,C):
    for k in range(2,100):
        R=-F(1,2**k)
        if not all((-R)*abs((norm2(a[:2])-a[2])-(norm2(b[:2])-b[2]))<
                   norm2(sub(a[:2],b[:2]))/2 for a,b in combinations(C,2)): continue
        if leading_data(X,C,R): return R
    raise AssertionError("no R candidate")

def lift(X,C,R,s):
    P=[]
    for x in X:
        d=1+s*s*norm2(x)
        P.append(scale((2*s*x[0],2*s*x[1],d-2),R/d))
        assert norm2(P[-1])==R*R
    Q=[]
    Qraw=[]
    for c in C:
        a=c[:2]
        w=c[2]
        r=norm2(a)-w
        n=(-2*s*a[0],-2*s*a[1],1-s*s*w)
        d=1+s*s*w
        N=norm2(n)
        assert N==d*d+4*s*s*r
        D=N-4*R*R*s*s*r
        assert D>0
        ta,tb=-R*d/N,-1/N
        assert N*(ta*ta+tb*tb*D)+2*R*d*ta+R*R-1==0
        assert 2*N*ta*tb+2*R*d*tb==0
        T=ta+tb*radical(D)
        assert T.b<0
        Q.append(tuple(T*z for z in n))
        Qraw.append((n,D,ta,tb))
    for i,p in enumerate(P):
        for j,(n,D,ta,tb) in enumerate(Qraw):
            # Coefficients in Q[T]/(T^2-D); the identity is exact
            # even when D happens to be a rational square.
            constant=sum((u-ta*v)**2+tb*tb*v*v*D for u,v in zip(p,n))-1
            linear=sum(-2*(u-ta*v)*tb*v for u,v in zip(p,n))
            factor=-4*R*s*s*circle_eval(C[j],X[i])/(1+s*s*norm2(X[i]))
            assert (constant,linear)==(factor*ta,factor*tb)
            if factor==0: assert constant==linear==0
            else: assert constant or linear
    return P,Q

def certified(X,C,R,s):
    P,Q=lift(X,C,R,s)
    V=P+Q
    m=len(P)
    for i,p in enumerate(P):
        for j,q in enumerate(V):
            if i==j: continue
            if not IV.cast(dot(p,sub(p,q))).positive(): return None
    for i,c in enumerate(C):
        f=(-2*s*c[0],-2*s*c[1],F(1))
        for j,z in enumerate(V):
            if j==m+i: continue
            if not IV.cast(dot(f,sub(z,Q[i]))).positive(): return None
    D={}
    nonunit=[]
    incidences=0
    for i,j in combinations(range(len(V)),2):
        d=D[i,j]=dist2(V[i],V[j])
        if not d.positive(): return None
        unit=i<m<=j and circle_eval(C[j-m],X[i])==0
        if unit:
            assert d.a<=1<=d.b
            incidences+=1
        else:
            if not (d-1).nonzero(): return None
            if (i<m)==(j<m) and d.b>=1: return None
            nonunit.append(d)
    nonunit.sort(key=lambda d:d.a+d.b)
    if any(d.b>=e.a for d,e in zip(nonunit,nonunit[1:])): return None
    triples=0
    for i,j,k in combinations(range(len(V)),3):
        a,b,c=D[i,j],D[i,k],D[j,k]
        E=(a-b).sq()+c*(4*a*b-2*a-2*b+c)
        if not E.nonzero(): return None
        triples+=1
    # diameter <=1.01, and convex hull exposure verified above.
    if any(d.b>F(101,100)**2 for d in D.values()): return None
    # Distinct unordered pair sums, a sample finite relation family.
    sums=[add(V[i],V[j]) for i,j in combinations(range(len(V)),2)]
    for a,b in combinations(sums,2):
        if not any((IV.cast(x)-IV.cast(y)).nonzero() for x,y in zip(a,b)): return None
    return len(V),incidences,triples,len(D),s

def check(P,C,rng):
    P=sorted(set(P)); C=sorted(set(C))
    assert all(norm2(c[:2])-c[2]>0 for c in C)
    X,A=generic_data(P,C,rng)
    R=choose_R(X,A)
    assert -F(1,2)<R<0
    for j in range(4,45,2):
        s=F(1,2**j)
        result=certified(X,A,R,s)
        if result is not None:
            return result
    raise AssertionError("interval certification exhausted")

def main():
    rng=Random(311215)
    grid=[(F(x),F(y)) for x in range(-2,3) for y in range(-2,3)]
    p,q=(F(-1),F(0)),(F(1),F(0))
    fixtures=[
        ([p,q,(F(0),F(0)),(F(0),F(1)),(F(0),F(-1)),(F(2),F(0))],
         [pencil_circle(p,q,F(k,2)) for k in range(-2,3)] +
         [(F(0),F(0),F(-4)),(F(0),F(0),F(-1,4))]),
        ([(F(-1),F(-1)),(F(-1),F(1)),(F(1),F(-1)),(F(1),F(1)),(F(0),F(0))],
         [(F(0),F(0),F(-2)),(F(0),F(0),F(-1)),(F(1),F(0),F(0)),(F(-1),F(0),F(0))]),
    ]
    for _ in range(8):
        P=rng.sample(grid,6)
        C=[]
        for _ in range(7):
            p,q=rng.sample(P,2)
            C.append(pencil_circle(p,q,F(rng.randint(-3,3),2)))
        fixtures.append((P,C))
    totals=[0]*4
    for i,(P,C) in enumerate(fixtures):
        r=check(P,C,rng)
        print("convex lift",i,r,flush=True)
        for j in range(4): totals[j]+=r[j]
    print("PASS exact signed-radius convex lifts; total vertices, unit edges, triples, pairs:",totals)

if __name__=="__main__": main()
