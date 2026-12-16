#!/usr/bin/env python3
"""Exact certificate for the 4-by-5 transpose oscillation theorem.
Uses only stdlib and the shared rational analytic bounds in transpose49_agent9.py.
All reported entropy intervals use outward-rounded signed fixed point arithmetic.
"""
from fractions import Fraction as Q
from dataclasses import dataclass
from functools import lru_cache
from itertools import permutations
from collections import Counter
from math import comb, factorial
from transpose49_agent9 import logq as old_log, em as old_exp, L as old_L

S=10**30
G=10
K=5

def floor(x):return x.numerator//x.denominator
def ceil(x):return -floor(-x)
@dataclass(frozen=True)
class I:
    lo:int
    hi:int
    def __post_init__(self):assert self.lo<=self.hi
    def __add__(self,b):
        b=iv(b);return I(self.lo+b.lo,self.hi+b.hi)
    __radd__=__add__
    def __neg__(self):return I(-self.hi,-self.lo)
    def __sub__(self,b):return self+-iv(b)
    def __rsub__(self,b):return iv(b)+-self
    def __mul__(self,b):
        b=iv(b);p=[x*y for x in (self.lo,self.hi) for y in (b.lo,b.hi)]
        return I(min(p)//S,-((-max(p))//S))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=iv(b);assert b.lo>0
        ps=[Q(S*x,y) for x in (self.lo,self.hi) for y in (b.lo,b.hi)]
        return I(floor(min(ps)),ceil(max(ps)))
    def __rtruediv__(self,b):return iv(b)/self
    def __pow__(self,n):
        assert n>=0 and isinstance(n,int)
        z=iv(1);a=self
        while n:
            if n&1:z=z*a
            a=a*a;n//=2
        return z

def iv(x):return x if isinstance(x,I) else I(floor(Q(x)*S),ceil(Q(x)*S))
def quant(x):return I(floor(x.lo*S),ceil(x.hi*S))
@lru_cache(None)
def logq(x):return quant(old_log(Q(x)))
@lru_cache(None)
def em(t):return quant(old_exp(Q(t)))
@lru_cache(None)
def L(t):return quant(old_L(Q(t)))
def B(t):return t*(1-logq(t)+L(t))
def D(t,m,b):return L(t)-L(t/m)-L(t/b)+L(t/(m*b))

def pois(t,n):return em(t)*Q(t)**n/factorial(n)

@lru_cache(None)
def perms(n):return tuple(permutations(range(n)))
@lru_cache(None)
def comps(n):
    out=[]
    for mask in range(1<<(n-1)):
        v=[0]
        for i in range(n-1):v.append(v[-1]+((mask>>i)&1))
        out.append((v[-1]+1,tuple(v)))
    return out
@lru_cache(None)
def terms(p):
    n=len(p);inv=tuple(p.index(i) for i in range(n));out=[]
    for a,R in comps(n):
        for b,C in comps(n):
            if a==b==1:continue # single-cell recursion isolated below
            if any(R[i]==R[i+1] and C[p[i]]>C[p[i+1]] for i in range(n-1)):continue
            if any(C[i]==C[i+1] and R[inv[i]]>R[inv[i+1]] for i in range(n-1)):continue
            cells={}
            for i,j in enumerate(p):cells.setdefault((R[i],C[j]),[]).append(j)
            pp=[]
            for x in cells.values():
                if len(x)==1:continue
                rank={v:i for i,v in enumerate(sorted(x))}
                pp.append(tuple(rank[v] for v in x))
            out.append((a,b,tuple(pp)))
    return out
@lru_cache(None)
def law(m,b):
    d=m*b;pr={():Q(1),(0,):Q(1)}
    for n in range(2,K+1):
        for p in perms(n):
            z=Q(0)
            for a,c,pp in terms(p):
                w=Q(comb(m,a)*comb(b,c))
                for x in pp:w*=pr[x]/factorial(len(x))
                z+=w
            pr[p]=z*factorial(n)/(d**n-d)
        assert sum(pr[p] for p in perms(n))==1
        assert all(pr[p]==pr[tuple(n-1-v for v in p[::-1])] for p in perms(n))
    return pr

def upper(u,m,b):
    pr=law(m,b);d=m*b;q=Q((m-1)*(b-1),2*(d-1));M=iv(0)
    for n in range(2,K+1):
        deficit=sum((p*logq(p*factorial(n)) for x in perms(n) if (p:=pr[x])>0),iv(0))
        assert deficit.lo>=0;M+=pois(u,n)*deficit
    rs=[657,686,710,731,749,765,779,791,802,812]
    for n,r0 in enumerate(rs,6):
        r=Q(r0,1000)
        z=q*n*(n-1)/2*logq(r)-sum((logq(sum((r**k for k in range(j)),Q(0))/j) for j in range(1,n+1)),iv(0))
        assert z.lo>=0;M+=pois(u,n)*z
    return 2*L(u)+1-logq(u)-M/u

@lru_cache(None)
def pair_types(m,b):
    d=m*b;out=Counter();tr=[(i%b)*m+i//b for i in range(d)]
    for i in range(d):
        for j in range(i+1,d):
            X=set(range(i+1,j));Y={k for k in range(d) if min(tr[i],tr[j])<tr[k]<max(tr[i],tr[j])}
            out[int(i//b!=j//b),int(tr[i]>tr[j]),len(X),len(Y-X)]+=1
    assert sum(out.values())==d*(d-1)//2
    return tuple(out.items())

def code_cost(t,m,b,pred,asc_only):
    d=m*b;s=t/m;lam=t/d;a=em(lam);v=1-em(s)
    HB=m*B(s)-B(t)-sum((comb(m,k)*v**k*(1-v)**(m-k)*logq(Q(comb(m,k))) for k in range(m+1)),iv(0))
    pr=law(m,b);ps=[pois(lam,n) for n in range(K+1)]
    # sign 0 ascending, 1 descending. w counts y points between the
    # x-last point of a cell and its relevant y endpoint.
    w=[[iv(0) for _ in range(G)] for _ in range(2)]
    C=[[[iv(0) for _ in range(G+1)] for _ in range(2)] for _ in range(2)]
    for n in range(1,K+1):
        for p in perms(n):
            mass=ps[n]*pr[p]
            w[0][n-1-p[-1]]+=mass;w[1][p[-1]]+=mass
            for i,j in zip(p,p[1:]):C[0][int(i>j)][min(abs(i-j)-1,G)]+=d*mass
    unk=d*(lam-(1-a)-sum((ps[n]*(n-1) for n in range(1,K+1)),iv(0)))
    known=sum(ps[1:],iv(0));bad=(1-a)**2-known**2
    assert unk.lo>0 and bad.lo>0
    conv=[[sum((w[s][i]*w[s][k-i] for i in range(k+1)),iv(0)) for k in range(G)] for s in range(2)]
    for (boundary,sign,X,Y),mult in pair_types(m,b):
        fac=mult*em(lam*X);pp=[pois(lam*Y,k) for k in range(G)]
        small=[sum((conv[sign][i]*pp[k-i] for i in range(k+1)),iv(0)) for k in range(G)]
        for k in range(G):C[boundary][sign][k]+=fac*small[k]
        rem=known**2-sum(small,iv(0))
        # True remainder is nonnegative. Round intersect with [0,infinity).
        assert rem.hi>=0
        rem=I(max(0,rem.lo),rem.hi)
        C[boundary][sign][G]+=fac*rem
        unk+=fac*bad
    # Unknown endpoints or high cell occupancy: charge worst code length.
    CE=logq(Q(1000))*unk
    for s in range(1 if asc_only else 2):
        for k in range(G+1):
            p=Q(pred[s][k],1000);assert 0<p<1
            CE-=C[1][s][k]*logq(p)+C[0][s][k]*logq(1-p)
    return HB,CE,unk

def show(s,x):
    scale=10**9
    lo=x.lo*scale//S;hi=-((-x.hi*scale)//S)
    print(f'{s:24s} [{lo:13d}, {hi:13d}] / {scale}')

def main():
    m,b=4,5;d=m*b;u=Q(27,10);t=Q(68,5)
    P=[[76,61,33,23,18,15,12,10,8,6,3],[64,466,896,990,999,999,999,999,999,999,999]]
    Qp=[[155,146,78,55,45,39,35,30,26,22,15],[64,518,925,994,999,999,999,999,999,999,999]]
    # Encode ALL row cuts first. Then encode only ascending column cuts;
    # for an inverse descent, column cut = OR of row cuts across its x interval.
    H1,CE1,e1=code_cost(t,m,b,P,False)
    H2,CE2,e2=code_cost(t,b,m,Qp,True)
    base=B(t)/t+sum((D(t/d**j,m,b) for j in range(3)),iv(0))
    tail=6*(d+1)*em(t);lower=base+(H1+H2-CE1-CE2)/t-tail
    up=upper(u,m,b)
    for name,x in [('H(row boundaries|N)',H1),('H(col boundaries|N)',H2),('row full CE',CE1),('column ascent CE',CE2),('row unknown',e1),('column unknown',e2),('base',base),('tail',tail),('upper',up),('lower',lower)]:show(name,x)
    assert up.hi*1000 < 1313*S
    assert lower.lo*1000 > 1328*S
    print('PASS: A(27/10) < 1.313 < 1.328 < A(68/5).')
if __name__=='__main__':main()
