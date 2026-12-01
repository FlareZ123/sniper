from itertools import combinations
from math import gcd
from functools import reduce
from fractions import Fraction
import sympy as sp

x=sp.Symbol('x')
def mul(A,B):
    C=[0]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B):C[i+j]+=a*b
    return tuple(C)
def ind_profiles(n,E):
    P={}
    for S in range(1<<n):
        a=[0]*(S.bit_count()+1)
        T=S
        while True:
            if all(not ((T>>i&1) and (T>>j&1)) for i,j in E):a[T.bit_count()]+=1
            if not T:break
            T=(T-1)&S
        while len(a)>1 and a[-1]==0:a.pop()
        P[S]=tuple(a)
    return P
def connected(n,E):
    S={0}
    while True:
        T=S|{v for u,v in E if u in S}|{u for u,v in E if v in S}
        if S==T:return len(S)==n
        S=T
def poly(a):return sp.Poly.from_list(list(reversed(a)),x,domain=sp.QQ)
def rat(q):return Fraction(int(q.p),int(q.q))
def root_data(a):
    candidates=[]
    for f,m in sp.factor_list(poly(a))[1]:
        for (lo,hi),mult in f.intervals(eps=sp.Rational(1,10**24)):
            if hi<0:candidates.append((lo,hi,f))
    lo,hi,f=max(candidates,key=lambda v:v[1])
    return rat(lo),rat(hi),f

def sign_at(P,lo,hi,f):
    q=P.rem(f)
    if q.is_zero:return 0
    low=high=Fraction(0)
    for c in q.all_coeffs():
        vs=[low*lo,low*hi,high*lo,high*hi]
        low,high=min(vs)+rat(c),max(vs)+rat(c)
    assert low>0 or high<0,(q,lo,hi,low,high)
    return 1 if low>0 else -1

def test(C, extras):
    full=C[max(C)]
    lo,hi,f=root_data(full)
    for S,p in C.items():
        assert sign_at(poly(p),lo,hi,f)==(0 if S==max(C) else 1)
    base={(p,int(S==max(C))) for S,p in C.items()}
    dp={((1,),0)}
    count=0
    for r in range(1,5):
        dp={(mul(p,q),a+b) for p,a in dp for q,b in base}
        if r==1:continue
        for extra in extras:
            profiles={(mul(p,q),c) for p,c in dp for q in extra}
            for p,c in profiles:
                P=poly(p);D=P
                for k in range(1,r):
                    D=D.diff()
                    assert sign_at(D,lo,hi,f)==int(len(p)-1>=k and c<=k),(p,c,k)
                    count+=1
            for k0 in (1,2):
                if k0>=r:continue
                face={(p,c) for p,c in profiles if all(sign_at(poly(p).diff((x,k)),lo,hi,f)==0 for k in range(k0,r))}
                predicted={(p,c) for p,c in profiles if len(p)-1<k0 or c==r}
                assert face==predicted
    return count

checks=graphs=0
for n in range(1,5):
    es=list(combinations(range(n),2))
    for mask in range(1<<len(es)):
        E=[e for j,e in enumerate(es) if mask>>j&1]
        if not connected(n,E):continue
        C=ind_profiles(n,E)
        extras=[{(1,)}]
        if n>1:extras.append({(1,),(1,1)})
        if n>2:extras.append({(1,),(1,1),(1,2)})
        checks+=test(C,extras);graphs+=1
print('connected bases:',graphs,'exact derivative-sign checks:',checks)

import random
rng=random.Random(48673)
count=0
for _ in range(2000):
    dC=rng.randrange(1,12);dD=rng.randrange(0,12)
    I=[1]+[rng.randrange(0,80) for _ in range(dC-1)]+[rng.randrange(1,80)]
    a=I.copy()+[0]*dD;a[0]=0
    A=[]
    for k in range(1,dD+1):
        c=a[k];A.append(c)
        for j,ij in enumerate(I):a[k+j]-=c*ij
    B=a[dD+1:]
    g=reduce(gcd,I[1:],0);d=reduce(gcd,B,0)
    assert d>0
    ps=set(sp.factorint(g))
    assert all(d%p==0 and all(c%p==0 for c in A) for p in ps)
    rest=d
    for p in ps:
        while rest%p==0:rest//=p
    assert rest==1,(I,dD,d,g)
    count+=1
print('exact integer lattice checks:',count)
