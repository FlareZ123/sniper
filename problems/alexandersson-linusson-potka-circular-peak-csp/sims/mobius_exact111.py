"""Independent exact enumeration/trace checks, Python 3 + SymPy.
No numerical roots of unity or floating point."""
from collections import Counter, defaultdict
from itertools import product
from math import comb
from functools import lru_cache
from sympy import Poly, cyclotomic_poly, symbols
Z=symbols('z')

@lru_cache(None)
def objects(n,w,center):
    out=[]
    for prefix in product((0,1), repeat=n-1):
        c=prefix+(0,)
        b=c+tuple(1-v for v in c)
        s=[0]
        for v in b: s.append(s[-1]+1-2*v)
        for h in range(-min(s),w-max(s)+1):
            if center and 2*h+s[n]!=w: continue
            out.append((h,b))
    return out

def stats(b):
    n=len(b)
    return (sum(i for i in range(1,n) if b[i-1]>b[i]),
            sum(b[i-1]>b[i] for i in range(n)))

@lru_cache(None)
def poly(n,w,center):
    return Counter(stats(b) for h,b in objects(n,w,center))

def rotate(obj,k):
    h,b=obj;n=len(b)//2
    k%=2*n
    hh=h+sum(1-2*x for x in b[:k]);bb=b[k:]+b[:k]
    if bb[-1]==0:
        hh+=sum(1-2*x for x in bb[:n]);bb=bb[n:]+bb[:n]
    assert bb[-1]==1
    return hh,bb

def binomial_count(n,w):
    if (n-w)%2: return 0
    L=w+2;mid=(n+L)//2
    s=sum(comb(n,k) for k in range(mid%L,n+1,L))
    return (2**n-L*s)//2

@lru_cache(None)
def center_dp(n,w):
    out=Counter()
    for h in range(w):
        v={(h,1,0,0):1}
        for j in range(n):
            nxt=defaultdict(int)
            for (p,b,e,k),mult in v.items():
                for c in (0,1):
                    y=p+1-2*c
                    if not 0<=y<=w: continue
                    turn=(c!=b)
                    exp=j+(n if b==0 else 0) if turn else 0
                    nxt[y,c,e+exp,k+turn]+=mult
            v=nxt
        for (p,b,e,k),mult in v.items():
            if p==w-h and b==0: out[e,k]+=mult
    return out

def modcyclo_zero(coeff,d):
    return Poly(sum(a*Z**i for i,a in enumerate(coeff)),Z).rem(Poly(cyclotomic_poly(d,Z),Z)).is_zero

checks=0
for n in range(1,11):
    for w in range(0,min(7,n+2)+1):
        B=poly(n,w,True);A=poly(n,w,False)
        assert B==center_dp(n,w),(n,w,'center DP')
        C=B.copy()
        for s in range(w): C.update({a:2*v for a,v in center_dp(n,s).items()})
        assert A==C,(n,w,'literal DP')
        assert sum(B.values())==binomial_count(n,w)
        assert sum(A.values())==binomial_count(n,w)+2*sum(binomial_count(n,s) for s in range(w))
        for center in (True,False):
            P=poly(n,w,center)
            for d in range(1,n+1):
                if n%d:continue
                objs=objects(n,w,center);O=set(objs)
                assert all(rotate(x,1) in O and rotate(x,n)==x for x in objs)
                F=Counter(stats(b)[1] for h,b in objs if rotate((h,b),n//d)==(h,b))
                expected=Counter()
                if d%2:
                    for (_,k),a in poly(n//d,w,center).items(): expected[d*k]+=a
                assert F==expected,(n,w,center,d,'fixed',F,expected)
                for k in range(n+1):
                    co=[0]*d
                    for (e,j),a in P.items():
                        if j==k:co[e%d]+=a
                    co[0]-=expected[k]
                    assert modcyclo_zero(co,d),(n,w,center,d,k)
                    checks+=1
print('exact enumeration, quotient action, all peak coefficients:',checks,'cyclotomic checks passed')

# Group-ring matrices Q[z]/(z^d-1), then reduce Phi_d; integer coefficients.
def zero(d): return [0]*d

def const(v,d): return [v]+[0]*(d-1)

def mul(a,b):
    d=len(a);c=[0]*d
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:c[(i+j)%d]+=x*y
    return c

def mm(A,B):
    w=len(A);d=len(A[0][0]);C=[[zero(d) for j in range(w)] for i in range(w)]
    for i in range(w):
        for k in range(w):
            if not any(A[i][k]):continue
            for j in range(w):
                c=mul(A[i][k],B[k][j])
                C[i][j]=[x+y for x,y in zip(C[i][j],c)]
    return C

def eye(w,d): return [[const(int(i==j),d) for j in range(w)] for i in range(w)]

def sector(w,d,t,j,sigma):
    A=[[zero(d) for _ in range(w)] for _ in range(w)]
    for i in range(w):
        if i+1<w:A[i][i+1][0]+=1
        A[i][w-1-i][j%d]+=sigma*t
    return A

def trace(A):return [sum(A[i][i][j] for i in range(len(A))) for j in range(len(A[0][0]))]

def K(w,t,d):
    # arrival at h by up (0) or down (1)
    states=[(h,0) for h in range(1,w+1)]+[(h,1) for h in range(w)]
    A=[[zero(d) for _ in states] for _ in states]
    for i,(h,b) in enumerate(states):
        for j,(k,c) in enumerate(states):
            if k==h+1-2*c: A[i][j][0]=t if b==1 and c==0 else 1
    return A

traces=0
for w in range(1,6):
    for d in range(1,9):
        for t in (0,1,2,-1):
            for sigma in (1,-1):
                M=eye(w,d)
                for j in range(d):M=mm(M,sector(w,d,t,j,sigma))
                P=eye(w,d)
                if d%2:
                    H=sector(w,d,t**d,0,sigma);Q=eye(w,d)
                else:
                    H=K(w,t**d,d);H=mm(H,H);Q=eye(2*w,d)
                for r in range(1,w+1):
                    P=mm(P,M);Q=mm(Q,H)
                    a,b=trace(P),trace(Q)
                    c=[x-y for x,y in zip(a,b)] if d%2 else [2*x-(-1)**r*y for x,y in zip(a,b)]
                    assert modcyclo_zero(c,d),(w,d,t,sigma,r,c)
                    traces+=1
print('exact reflection-sector monodromy trace tests:',traces,'passed')
# Source eta need not preserve width, as shown by 0100 -> 1101 in OBW(4).
