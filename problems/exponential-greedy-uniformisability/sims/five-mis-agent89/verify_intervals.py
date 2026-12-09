"""Exact outward rational interval certificates; standard-library only."""
from fractions import Fraction as Q
from itertools import combinations
from functools import lru_cache
from pathlib import Path
S=10**14

def ceildiv(a,b):
    assert b>0
    return -((-a)//b)
class I:
    def __init__(self,l,h=None):self.l=l;self.h=l if h is None else h;assert self.l<=self.h
    def __add__(a,b):return I(a.l+b.l,a.h+b.h)
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-b
    def __mul__(a,b):
        c=[x*y for x in (a.l,a.h) for y in (b.l,b.h)];return I(min(c)//S,ceildiv(max(c),S))
    def inv(a):
        assert a.l>0;return I(S*S//a.h,ceildiv(S*S,a.l))
    def __truediv__(a,b):return a*b.inv()
    def mag(a):return max(abs(a.l),abs(a.h))
    @staticmethod
    def q(q):q=Q(q)*S;return I(q.numerator//q.denominator,ceildiv(q.numerator,q.denominator))
Z,O=I(0),I(S)
class D:
    def __init__(self,v,g):self.v=v;self.g=tuple(g)
    def __add__(a,b):return D(a.v+b.v,(x+y for x,y in zip(a.g,b.g)))
    def __sub__(a,b):return D(a.v-b.v,(x-y for x,y in zip(a.g,b.g)))
    def __mul__(a,b):return D(a.v*b.v,(x*b.v+a.v*y for x,y in zip(a.g,b.g)))
    def __truediv__(a,b):
        t=a.v/b.v;return D(t,((x-t*y)/b.v for x,y in zip(a.g,b.g)))

def law(f,w,cols,rad):
    n=len(f);d=len(cols)
    W=[D(I.q(v) + (I(-rad,rad) if j in cols else Z),[O if j==k else Z for k in cols]) for j,v in enumerate(w)]
    zero=D(Z,[Z]*d);one=D(O,[Z]*d)
    N=[sum(1<<j for j,y in enumerate(f) if i==j or not x&y) for i,x in enumerate(f)]
    rows=[sum(1<<j for j,x in enumerate(f) if x>>i&1) for i in range(5)]
    @lru_cache(None)
    def den(m):return sumD((W[j] for j in range(n) if m>>j&1),zero)
    @lru_cache(None)
    def rec(m,t):
        if not m:return one
        return sumD((W[j]*rec(m&~N[j],t) for j in range(n) if (m&t)>>j&1),zero)/den(m)
    return [rec((1<<n)-1,t) for t in rows[:4]]

def sumD(xs,z):
    for x in xs:z=z+x
    return z

def inverse(a):
    n=len(a);a=[list(row)+[Q(i==j) for j in range(n)] for i,row in enumerate(a)];det=Q(1)
    for j in range(n):
        k=max(range(j,n),key=lambda i:abs(a[i][j]));p=a[k][j]
        if not p:return Q(0),None
        if k!=j:det=-det;a[j],a[k]=a[k],a[j]
        det*=p;a[j]=[x/p for x in a[j]]
        for k in range(n):
            if k!=j:
                p=a[k][j];a[k]=[x-p*y for x,y in zip(a[k],a[j])]
    return det,[row[n:] for row in a]

def check(f,w):
    n=len(f);rows=law(f,w,tuple(range(n)),0)
    J=[[Q(g.l+g.h,2*S) for g in row.g] for row in rows]
    best=Q(0);M=None;C=None
    for cols in combinations(range(n),4):
        det,m=inverse([[row[j] for j in cols] for row in J])
        if abs(det)>best:best=abs(det);M=m;C=cols
    assert M is not None
    MI=[[I.q(x) for x in row] for row in M]
    a=max(sumD((MI[i][j]*(rows[j].v-I.q(Q(1,5))) for j in range(4)),Z).mag() for i in range(4))
    for rad in (S//1000,S//10000,S//100000):
        vals=law(f,w,C,rad)
        b=max(sum(((O if i==j else Z)-sumD((MI[i][k]*vals[k].g[j] for k in range(4)),Z)).mag() for j in range(4)) for i in range(4))
        if b<S and a*S+b*rad<rad*S:
            print(f,'columns',C,'radius',Q(rad,S),'residual <=',float(Q(a,S)),'contraction <=',float(Q(b,S)));return
    raise AssertionError((f,a,b,rad))

if __name__=='__main__':
    for line in Path(__file__).with_name('centers.txt').read_text().splitlines():
        f,w=line.split(':');check(tuple(map(int,f.split(','))),[Q(int(x),10**6) for x in w.split(',')])
    # Separate exact rational checks for the two singular positive cores.
    for f,w in [((1,6,10,20,24),(1,1,1,1,1)),((1,6,10,20,25),(10,14,15,15,16))]:
        n=len(f);N=[sum(1<<j for j,y in enumerate(f) if i==j or not x&y) for i,x in enumerate(f)]
        rows=[sum(1<<j for j,x in enumerate(f) if x>>i&1) for i in range(5)]
        @lru_cache(None)
        def mass(m,t):
            if not m:return Q(1)
            den=sum(w[j] for j in range(n) if m>>j&1)
            return sum(Q(w[j],den)*mass(m&~N[j],t) for j in range(n) if (m&t)>>j&1)
        assert all(mass((1<<n)-1,t)==Q(1,5) for t in rows)
        print(f,'exact rational witness',w)
