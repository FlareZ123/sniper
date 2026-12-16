#!/usr/bin/env python3
"""Exact rational checks for the A64 circuit and tetrahedral-block witnesses.
The companion proof, not sampling, supplies global nonnegativity.
"""
from fractions import Fraction as Q
from itertools import combinations, product, combinations_with_replacement
from math import comb

class Poly(dict):
    def __init__(self,n,terms=None):
        self.n=n
        if terms is None: terms={}
        if not isinstance(terms,dict): terms={(0,)*n:terms}
        super().__init__((k,Q(v)) for k,v in terms.items() if v)
    def __add__(a,b):
        if not isinstance(b,Poly):b=Poly(a.n,b)
        r=dict(a)
        for k,v in b.items():r[k]=r.get(k,0)+v
        return Poly(a.n,r)
    __radd__=__add__
    def __neg__(a):return Poly(a.n,{k:-v for k,v in a.items()})
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if not isinstance(b,Poly):return Poly(a.n,{k:v*b for k,v in a.items()})
        r={}
        for k,v in a.items():
            for l,w in b.items():
                j=tuple(x+y for x,y in zip(k,l));r[j]=r.get(j,0)+v*w
        return Poly(a.n,r)
    __rmul__=__mul__
    def __truediv__(a,b):return a*Q(1,b)
    def __pow__(a,k):
        p=Poly(a.n,1)
        for _ in range(k):p=p*a
        return p
    def diff(a,i):
        r={}
        for k,v in a.items():
            if k[i]:r[k[:i]+(k[i]-1,)+k[i+1:]]=v*k[i]
        return Poly(a.n,r)
    def directional(a,v):return sum(a.diff(i)*c for i,c in enumerate(v) if c)
    def eval(a,x):
        out=Q(0)
        for k,v in a.items():
            for u,e in zip(x,k):
                if e:v*=u**e
                if not v:break
            out+=v
        return out
    def restrict(a,i,j):
        return Poly(2,{(k[i],k[j]):v for k,v in a.items() if sum(k)==k[i]+k[j]})
    def norm(a):return sum(abs(v) for v in a.values())

def vars(n):return [Poly(n,{tuple(int(i==j) for j in range(n)):1}) for i in range(n)]
def unit(n,i):return [int(i==j) for j in range(n)]
def matchings(I):
    if not I:
        yield [];return
    a,*rest=I
    for b in rest:
        for M in matchings([j for j in rest if j!=b]):yield [(a,b)]+M

def rank(A):
    A=[list(map(Q,row)) for row in A];n=len(A[0]);i=0
    for k in range(n):
        j=next((j for j in range(i,len(A)) if A[j][k]),None)
        if j is None:continue
        A[i],A[j]=A[j],A[i];v=A[i][k];A[i]=[x/v for x in A[i]]
        for j in range(i+1,len(A)):
            if A[j][k]:
                v=A[j][k];A[j]=[x-v*y for x,y in zip(A[j],A[i])]
        i+=1
        if i==len(A):break
    return i

def cubic_interpolation_checks():
    for m in (6,7,8):
        c=[Q(1)]*(m-1)+[Q(3,2)];roots=[]
        for i,j in combinations(range(m),2):
            for sign in (-1,1):
                r=[Q(0)]*m;r[i]=1/c[i];r[j]=sign/c[j];roots.append(r)
        triples=list(combinations_with_replacement(range(m-1),3))
        A=[]
        for r in roots:
            z=[r[i]-r[-1] for i in range(m-1)]
            A.append([z[i]*z[j]*z[k] for i,j,k in triples])
        assert rank(A)==m*(m-1)
        pairs=list(combinations(range(m),2));trips=list(combinations(range(m),3))
        assert rank([[int(set(p)<=set(t)) for t in trips] for p in pairs])==comb(m,2)
        print('m',m,'unequal-weight cubic evaluation rank',m*(m-1),'pair incidence rank',comb(m,2))

def six_circuit():
    n=6;t=vars(n);mean=sum(t)/n;x=[z-mean for z in t];p=lambda k:sum(z**k for z in x)
    F=(-12*p(2)**3+24*p(2)*p(4)+72*p(3)**2)/25
    K=Poly(n)
    for M in matchings(list(range(n))):
        J=Poly(n,1)
        for a,b in M:J=J*(t[a]-t[b])
        K=K+J**2
    s,u=vars(2);target=(s**2-u**2)**2*(s**2-Q(6,5)*s*u+u**2)
    for i,j in combinations(range(n),2):
        assert F.restrict(i,j)==target and not K.restrict(i,j)
        for sg in (-1,1):
            r=unit(n,i);r[j]=sg
            assert F.eval(r)==K.eval(r)==0
            assert all(F.diff(k).eval(r)==K.diff(k).eval(r)==0 for k in range(n))
    assert all(F.eval(unit(n,i))==1 for i in range(n))
    assert F.norm()<=16000 and K.norm()<=960 and (F+K).norm()<20000
    examples=[([1,1,0,0,0,0],[1,3,4,5]),([1,0,Q(1,2),Q(1,2),Q(1,2),Q(1,2)],[2,3,4,5])]
    for k,(r,free) in enumerate(examples):
        H=[[(F+K).diff(i).diff(j).eval(r) for j in free] for i in free]
        if k==0:
            expected=[[Q(32,5),0,0,0]]+[[0]+[Q(156,25) if i==j else Q(-52,25) for j in range(3)] for i in range(3)]
            assert min(Q(32,5),Q(156-2*52,25),Q(156+52,25))>=Q(1,2)
        else:
            expected=[[Q(79,100) if i==j else Q(27,100) for j in range(4)] for i in range(4)]
            assert min(Q(79-27,100),Q(79+3*27,100))>=Q(1,2)
        assert H==expected
    r=Q(1,10**9);eps=Q(1,10**28);M=10**173
    assert 20*20000*6**3*r<Q(1,8)
    assert 2*eps<r/2 and 12*6*16000*eps<r*r/1280
    assert M*eps**6>16000
    print('six-circuit exact pair restrictions, first jets, root Hessians and global bounds PASS; coefficient norms',F.norm(),K.norm())

def tetra_blocks():
    n=4;d=3*n;x=vars(d);r=[];h=[];k=[]
    for i in range(n):
        a,b,c=[x[3*i+j]**2 for j in range(3)]
        r.append((a+b+c)/3);h.append(a*b*c);k.append((a-b)**2+(a-c)**2+(b-c)**2)
    P=sum(h)-sum(r[i]**2*r[j] for i in range(n) for j in range(n) if i!=j)+sum(k[i]*r[j] for i in range(n) for j in range(n) if i!=j)+4*sum(r[i]*r[j]*r[l] for i,j,l in combinations(range(n),3))
    V=[]
    for i in range(n):
        for a,b in product((-1,1),repeat=2):
            v=[0]*d;v[3*i:3*i+3]=[a,b,a*b];V.append(v)
    assert rank(V)==12
    assert rank([[v[i]*v[j] for i in range(d) for j in range(i,d)] for v in V])==16
    assert all(P.eval(v)==1 for v in V)
    for u,v in combinations(V,2):
        for sg in (-1,1):
            assert P.eval([a+sg*b for a,b in zip(u,v)])==0
    annihilation=Poly(d)
    for v in V:
        Qv=P
        for _ in range(4):Qv=Qv.directional(v)
        annihilation=annihilation+Qv
    assert not annihilation
    print('tetra blocks: 16 positive values, 240 pair roots, span rank 12, quadratic rank 16, exact q(D)P=0 PASS; monomials',len(P))

if __name__=='__main__':
    cubic_interpolation_checks();six_circuit();tetra_blocks();print('PASS: all exact arithmetic checks.')
