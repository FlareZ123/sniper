#!/usr/bin/env python3
"""Cap-one support-connected 1221: exact additive transfer and BVP checker.
Standard library only. Run --pmax 12 --check 6 --symbolic.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
import argparse

SHAPES=[((0,'O'),(1,'R'),(0,'C'))]
for j in range(4):
    a=[(0,'O'),(1,'M'),(0,'C')]; a.insert(j,(2,'R'))
    SHAPES.append(tuple([(1,'O')]+a+[(1,'C')]))

def orders(i,j):
    a=1+(i>0); b=1+(j>0)
    for p in combinations(range(a+b),a):
        yield tuple(int(k not in p) for k in range(a+b))

@lru_cache(None)
def literal(i,j,order):
    """Literal shuffle of the entire merged seam token word."""
    A,B=SHAPES[i],SHAPES[j]
    xs=[k for k,x in enumerate(order) if x==0];ys=[k for k,x in enumerate(order) if x==1]
    def minact(w,pos,r):
        active=set()
        for a,k in w[:pos]:
            if k=='O':active.add(r[a])
            if k=='C':active.remove(r[a])
        return min(active,default=99)
    aR=next(k for k,x in enumerate(A) if x[1]=='R'); bR=next(k for k,x in enumerate(B) if x[1]=='R')
    P=Counter()
    for s in range(aR+1,len(A)):
        for r in range(1,bR+1):
            L=len(A)-s
            if L==r==1:continue
            for I in combinations(range(L+r-2),L-1):
                I=set(I); seq=[1]+[0 if k in I else 1 for k in range(L+r-2)]+[0]
                a,b,e,ok=s,0,0,True
                for side in seq:
                    if side==0:
                        x,k=A[a];foreign=minact(B,b,ys);rank=xs[x];a+=1
                    else:
                        x,k=B[b];foreign=minact(A,a,xs);rank=ys[x];b+=1
                    if k=='M':
                        if not rank<foreign:ok=False;break
                    else:e+=int(foreign<rank)
                if ok:P[e]+=1
    return P

# Scalar polynomials in t stored as tuples (coefficients of t,t^2,t^3).
ZERO=(0,0,0)
def bare_right(i):
    r=4-i
    return ((r,0,0),(0,1,0)) if r else (ZERO,ZERO)
def bare_left(j):
    l=j-1
    return ((0,1,0),(l,0,0)) if l else (ZERO,ZERO)
def blocks(i,j):
    """L,P,Q,R: left separated, left max smaller overlap,
    right max smaller overlap, right separated."""
    r,l=4-i,j-1
    if r and l:
        return ((r,(r+1)*(r+2)//2,0),(r,r+1,r),
                (l,l+1,l),(l,(l+1)*(l+2)//2,0))
    if r:
        a,b=bare_right(i);return a,a,b,b
    if l:
        a,b=bare_left(j);return a,a,b,b
    return (ZERO,)*4
def expected(i,j,o):
    if i==j==0:return ZERO
    if i==0:return bare_left(j)[int(o[-1]==0)]
    if j==0:return bare_right(i)[int(o[-1]==0)]
    return blocks(i,j)[{'0011':0,'0101':1,'1001':1,'0110':2,'1010':2,'1100':3}[''.join(map(str,o))]]
def check_cells():
    n=0
    for i in range(5):
        for j in range(5):
            for o in orders(i,j):
                P=literal(i,j,o);e=expected(i,j,o)
                assert not (set(P)-{1,2,3}) and tuple(P[k] for k in (1,2,3))==e,(i,j,o,P,e)
                n+=1
    return n

# Sparse (degree in x, q exponent, E exponent) -> Fraction.
class Algebra:
    def __init__(self,u,t,symbolic=False):self.u,self.t,self.symbolic=F(u),F(t),symbolic
    def add(self,*args):
        out=defaultdict(F)
        for P in args:
            for k,v in P.items():out[k]+=v
        return {k:v for k,v in out.items() if v}
    def sc(self,P,c):return {k:c*v for k,v in P.items() if c*v}
    def neg(self,P):return self.sc(P,-1)
    def sub(self,P,Q):return self.add(P,self.neg(Q))
    def x(self,P):return {(a+1,b,c):v for (a,b,c),v in P.items()}
    def integ(self,P):return {(a+1,b,c):v/(a+1) for (a,b,c),v in P.items()}
    def at1(self,P):
        out=defaultdict(F)
        for (_,b,c),v in P.items():out[0,b,c]+=v
        return {k:v for k,v in out.items() if v}
    def tail(self,P):return self.sub(self.at1(self.integ(P)),self.integ(P))
    def wt(self,P,w,q=0):
        if not self.symbolic:return self.sc(P,self.u**q*sum(F(v)*self.t**(k+1) for k,v in enumerate(w)))
        return self.add(*[{(a,b+q,c+k+1):v*h for (a,b,c),v in P.items()} for k,h in enumerate(w) if h])
    def extra(self,P):
        if not self.symbolic:return self.sc(P,self.u)
        return {(a,b+1,c):v for (a,b,c),v in P.items()}

def step(f0,A,B,alg):
    ad,sub=alg.add,alg.sub
    U0=alg.integ(f0);H0=alg.at1(U0)
    U=[None];V=[None];H=[None]
    for i in range(1,5):
        Ui=alg.integ(ad(alg.integ(A[i]),alg.x(B[i])))
        integrand=ad(sub(A[i],alg.x(A[i])),alg.tail(B[i]))
        Vi=alg.tail(integrand)
        assert alg.at1(Ui)==alg.at1(alg.integ(integrand))
        U.append(Ui);V.append(Vi);H.append(alg.at1(Ui))
    new0={};newA=[None];newB=[None]
    for j in range(1,5):
        a,b=bare_left(j)
        new0=ad(new0,alg.wt(sub(H[j],U[j]),a,1),alg.wt(U[j],b,1))
    for i in range(1,5):
        a,b=bare_right(i)
        Ai={};Bi=ad(alg.wt(sub(H0,U0),a),alg.wt(U0,b))
        for j in range(1,5):
            L,P,Q,R=blocks(i,j)
            Ai=ad(Ai,alg.wt(U[j],R,1),alg.neg(alg.wt(U[j],Q,1)))
            Bi=ad(Bi,alg.wt(sub(sub(H[j],U[j]),V[j]),P,1),alg.wt(V[j],L,1),alg.wt(U[j],Q,1))
        newA.append(Ai);newB.append(Bi)
    ans=ad(H0,*[alg.extra(h) for h in H[1:]])
    return (new0,newA,newB),ans

@lru_cache(None)
def gap_outputs(g,order):
    """Literal old-label injections; not polynomial integration."""
    d=len(g)-1;e=len(order)-d;n=sum(g)+d
    terminal=[];k=g[0]
    for x in range(d):
        terminal.append(k);k+=1+g[x+1]
    out=Counter()
    for new in combinations(range(n+e),e):
        old=[x for x in range(n+e) if x not in new];t=[old[x] for x in terminal]
        if tuple(int(x in new) for x in sorted(t+list(new)))!=order:continue
        h=(new[0],)+tuple(new[i+1]-new[i]-1 for i in range(e-1))+(n+e-1-new[-1],)
        out[h]+=1
    return out

def direct(pmax):
    from math import factorial
    cur={(i,(0,)*(2+(i>0))):Counter({0:1}) for i in range(5)}
    for p in range(1,pmax+1):
        Z=defaultdict(F)
        for (i,g),P in cur.items():
            n=sum(g)+len(g)-1
            for E,c in P.items():Z[0,n-p,E]+=F(c,factorial(n))
        yield dict(Z)
        if p==pmax:break
        dst=defaultdict(Counter)
        for (i,g),P in cur.items():
            for j in range(5):
                for o in orders(i,j):
                    K=literal(i,j,o)
                    if not K:continue
                    for h,m in gap_outputs(g,o).items():
                        for a,c in P.items():
                            for b,k in K.items():dst[j,h][a+b]+=c*k*m
        cur=dst

def coefficients(pmax,u=1,t=1,symbolic=False):
    alg=Algebra(u,t,symbolic);one={(0,0,0):F(1)}
    state=(one,[None]+[{} for _ in range(4)],[None]+[one for _ in range(4)])
    for p in range(1,pmax+1):
        state,Z=step(*state,alg);yield Z

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--pmax',type=int,default=12);ap.add_argument('--check',type=int,default=5);ap.add_argument('--symbolic',action='store_true');ap.add_argument('--u',default='1');ap.add_argument('--t',default='1');a=ap.parse_args()
    print('literal rank cells',check_cells())
    d=list(direct(a.check));s=list(coefficients(a.check,symbolic=True));assert d==s
    print('full bivariate labelled checks',a.check,'base lengths,',sum(map(len,d)),'coefficients')
    for u,t in [(F(2),F(3)),(F(1,2),F(2,3)),(F(0),F(1))]:
        for x,y in zip(s,coefficients(a.check,u,t)):
            assert sum(v*u**b*t**c for (_,b,c),v in x.items())==y.get((0,0,0),0)
    print('numeric specializations PASS')
    for p,Z in enumerate(coefficients(a.pmax,a.u,a.t,a.symbolic),1):
        if a.symbolic:print(p,'terms',len(Z),'sum',sum(Z.values()))
        else:print(p,Z.get((0,0,0),0))
if __name__=='__main__':main()
