import itertools as it
from collections import defaultdict, Counter
from fractions import Fraction
from math import comb
import random,time

def precompute(n):
    N=(1<<n)-1
    chains=[(0,0)]
    def go(mask,last):
        for s in range(last+1,N+1):
            if last&s==last:
                c=mask|(1<<(s-1))
                chains.append((c,s.bit_count()))
                go(c,s)
    go(0,0)
    co=[defaultdict(int) for _ in range(1<<N)]
    for C,m in chains:
        rem=((1<<N)-1)^C
        J=rem
        while True:
            sign=(-1)**J.bit_count()
            for k in range(m+1):co[C|J][k]+=sign*(-1)**k*comb(m,k)
            if not J:break
            J=(J-1)&rem
    coeff=[(tuple(i+1 for i in range(N) if J>>i&1),[(k,c) for k,c in co[J].items() if c]) for J in range(1<<N) if any(co[J].values())]
    return coeff

def poly(n,mu,co):
    N=(1<<n)-1
    L=[0]+[sum(mu[j-1] for j in range(1,N+1) if j&s)-s.bit_count() for s in range(1,N+1)]
    P=defaultdict(int)
    for J,cs in co:
        e=sum(L[j] for j in J); b=len(J)
        for k,c in cs:P[e+k,b]+=c
    return {k:v for k,v in P.items() if v},L

def div_linear(P,a):
    Q=defaultdict(int); R=defaultdict(int,P)
    degree=max(j for i,j in P)
    for j in range(degree):
        for (i,k),v in list(R.items()):
            if k==j and v:
                Q[i,j]+=v;R[i,j]-=v;R[i+a,j+1]+=v
    if any(R.values()):return None
    return {k:v for k,v in Q.items() if v}

def leading(P):
    if len(P)==1:return None,()
    beta=max(Fraction(-i,j) for (i,j),v in P.items() if j)
    H=tuple(P.get((-int(beta*j),j),0) if (beta*j).denominator==1 else 0 for j in range(1+max(j for i,j in P if j and Fraction(-i,j)==beta)))
    return beta,H

# Strip all exact 1-x^a T factors at possible denominator slopes, and at current integer top slope.
def reduce(P,L):
    for a in set(L):
        while len(P)>1:
            Q=div_linear(P,a)
            if Q is None:break
            P=Q
    while len(P)>1:
        beta,H=leading(P)
        if beta.denominator!=1:break
        Q=div_linear(P,-int(beta))
        if Q is None:break
        P=Q
    return P

if __name__=='__main__':
 import sympy as sp
 z=sp.Symbol('z');cache={}
 def cyclo(H):
    if H in cache:return cache[H]
    p=sp.Poly(sum(c*z**i for i,c in enumerate(H)),z)
    # all irreducible factors cyclotomic
    v=all(q.is_cyclotomic for q,m in p.factor_list()[1]);cache[H]=v;return v
 n=3;co=precompute(n);print('nonzero coefficient sets',len(co))
 dist=Counter();examples={};weird=Counter();nall=0
 start=time.time()
 for mu in it.product(range(4),repeat=7):
    P,L=poly(n,mu,co); P=reduce(P,L);beta,H=leading(P);nall+=1
    if beta is None:dist['unitary_or_constant']+=1;continue
    if cyclo(H):
      key=(H,beta.denominator)
      dist[key]+=1;examples.setdefault(key,(mu,beta,P))
      gaps=sorted({i+beta*j for (i,j),v in P.items() if i+beta*j>0})
      if gaps and gaps[0]<1:weird[(H,beta.denominator,gaps[0])]+=1
    else:dist['noncyclotomic']+=1
 print('time',time.time()-start,'total',nall,'dist',dist)
 print('subunit gaps',weird)
 for key,(mu,beta,P) in examples.items():
    print('EX',key,mu,beta,'normalized', sorted((i+beta*j,j,v) for (i,j),v in P.items())[:10])
