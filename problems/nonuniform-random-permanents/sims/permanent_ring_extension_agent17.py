#!/usr/bin/env python3
"""Exact diagnostics for changing product spans and the binomial boundary."""
from fractions import Fraction as F
from itertools import product, combinations, permutations
from functools import lru_cache
from math import comb

class Ring:
    def __init__(self,m,dim,kind):
        self.m=m;self.dim=dim;self.q=m**dim;self.kind=kind
        self.digits=[tuple((v//m**i)%m for i in range(dim)) for v in range(self.q)]
        self.add=[[sum(((a+b)%m)*m**i for i,(a,b) in enumerate(zip(x,y))) for y in self.digits] for x in self.digits]
        self.mul=[]
        self.one=1 if kind=='dual' else sum(m**i for i in range(dim))
        for x in self.digits:
            row=[]
            for y in self.digits:
                if kind=='dual': z=(x[0]*y[0],x[0]*y[1]+x[1]*y[0])
                else:z=tuple(a*b for a,b in zip(x,y))
                row.append(sum((a%m)*m**i for i,a in enumerate(z)))
            self.mul.append(row)
    def span(self,S):
        T={0}
        for x in S:
            C=[0]
            for _ in range(self.m-1):C.append(self.add[C[-1]][x])
            T={self.add[a][b] for a in T for b in C}
            if len(T)==self.q:break
        return T
    def linear(self,psi,x):return sum(a*b for a,b in zip(self.digits[psi],self.digits[x]))%self.m
    def char_mul(self,psi,w):
        return sum(self.linear(psi,self.mul[w][self.m**i])*self.m**i for i in range(self.dim))

def run(R,W,rho,psis):
    p=next(x for x in range(2,R.m+1) if R.m%x==0)
    kappa=rho+(1-rho)/p;den=2*len(W) if rho==F(1,2) else len(W)
    weights={x:int(den*((rho if x==0 else 0)+(1-rho)/len(W))) for x in W}
    assert sum(weights.values())==den
    P=[R.span([R.one])]
    for _ in range(6):P.append(R.span({R.mul[x][y] for x in P[-1] for y in W}))
    surviving=0
    for N in range(1,len(P)):
        for psi in range(1,R.q):
            if all(R.linear(psi,x)==0 for x in P[N]):continue
            w=next(w for w in W if any(R.linear(psi,R.mul[w][x])!=0 for x in P[N-1]))
            phi=R.char_mul(psi,w)
            assert any(R.linear(phi,x)!=0 for x in P[N-1])
            for j in range(1,N+1):
                for v in range(R.q):
                    if all(R.linear(psi,R.mul[a][v])==0 for a in P[j]):
                        assert all(R.linear(phi,R.mul[a][v])==0 for a in P[j-1]);surviving+=1
    allowed={(j,psi):{v for v in range(R.q) if all(R.linear(psi,R.mul[a][v])==0 for a in P[j])} for j in range(5) for psi in psis}
    @lru_cache(None)
    def census(r,s):
        counts={(d,j,psi):0 for d in range(min(r,s)+1) for j in range(5) for psi in psis}
        terms={d:[[tuple(i*s+j for i,j in zip(I,J)) for J in permutations(J0)] for I in combinations(range(r),d) for J0 in combinations(range(s),d)] for d in range(1,min(r,s)+1)}
        for A in product(W,repeat=r*s):
            wt=1
            for a in A:wt*=weights[a]
            for d in range(min(r,s)+1):
                values={R.one} if d==0 else set()
                for poly in terms.get(d,[]):
                    v=0
                    for term in poly:
                        z=R.one
                        for i in term:z=R.mul[z][A[i]]
                        v=R.add[v][z]
                    values.add(v)
                for j in range(5):
                    for psi in psis:
                        if values<=allowed[j,psi]:counts[d,j,psi]+=wt
        return {key:F(value,den**(r*s)) for key,value in counts.items()}
    def prob(r,s,d,j,psi):return census(r,s)[d,j,psi]
    count=0
    for r,s in [(1,2),(2,1),(1,3),(3,1),(2,2),(2,3),(3,2)]:
        if len(W)**(r*s)>200000:continue
        for d in range(1,min(r,s)+1):
            for j in range(4):
                for psi in psis:
                    a=prob(r,s,d,j,psi)
                    for rr,ss,h in [(r,s-1,r-d+1),(r-1,s,s-d+1)]:
                        if min(rr,ss)<d:continue
                        x=prob(rr,ss,d,j,psi);y=prob(rr,ss,d-1,j+1,psi);z=kappa**h
                        assert y<=x and a<=z*x+(1-z)*y;count+=1
    print('ring',R.m,R.dim,R.kind,'W',len(W),'P_sizes',list(map(len,P)),'extensions',count,'transport',surviving,flush=True)
    return count,surviving

def binomial_checks():
    n=0
    for M in (3,5,9,27):
        for rho in (F(0),F(1,4),F(1,2)):
            alpha=rho+(1-rho)/M;beta=1-alpha
            for d in range(1,10):
                for k in range(d+1):
                    a=sum((alpha**(d-t)*beta**t*sum(((-F(1,M-1))**j*comb(d-k,j)*comb(k,t-j) for j in range(max(0,t-k),min(t,d-k)+1)),F(0)) for t in range(d+1)),F(0))
                    assert a==rho**(d-k);n+=1
    assert F(81,25)>F(16,5)
    print('binomial expansions',n,'exact delta positivity PASS')
    return n

def main():
    a,b=run(Ring(3,2,'dual'),[0,4,8],F(1,2),list(range(1,9)))
    c,d=run(Ring(9,1,'product'),[0,3,6],F(1,2),[1,2,3,4,6,8])
    e,f=run(Ring(3,4,'product'),[a+3*b+9*((a+b)%3)+27*((a-b)%3) for a,b in product(range(3),repeat=2)],F(0),[1,3,9,27,40,80])
    g,h=run(Ring(15,1,'product'),[0,3,6,9,12],F(0),[1,3,5,7,10])
    print('TOTAL',a+c+e+g,'extension checks',b+d+f+h,'surviving-character transport checks',binomial_checks(),'binomial identities PASS')
if __name__=='__main__':main()
