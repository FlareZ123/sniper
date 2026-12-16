#!/usr/bin/env python3
"""Diagnostics for the binary abelian-source switch and unit-lift theorem.
Counts active maps; multiply by independent central torsion sizes for Hom.
"""
from itertools import product, combinations
from math import gcd, lcm, prod
from random import Random
from collections import Counter


def rank2(rows):
    s={0}
    for r in rows:
        v=sum((x&1)<<i for i,x in enumerate(r))
        s |= {x^v for x in s}
    return len(s).bit_length()-1


def compatible(a,b,m):
    return all((a[i]*b[j]-a[j]*b[i])%m==0 for i,j in combinations(range(len(a)),2))


def clique_coefficients(D, ok):
    # Partition by exact support, then inclusion-exclusion. Only small alphabets.
    n=len(D); c=[0]*(n+1)
    for mask in range(1,1<<n):
        S=[i for i in range(n) if mask>>i&1]
        if all(ok(D[i],D[j]) for i,j in combinations(S,2)):
            from math import comb
            for k in range(len(S)+1):c[k]+=(-1)**(len(S)-k)*comb(len(S),k)
    return c


def alphabet_tests():
    rng=Random(4040); checks=0
    for n in range(1,10):
        for trial in range(10):
            good={(i,j) for i in range(n) for j in range(i,n) if i==j or rng.randrange(2)}
            ok=lambda a,b: (min(a,b),max(a,b)) in good
            c=clique_coefficients(list(range(n)),ok)
            for k in range(1,5):
                brute=sum(all(ok(a,b) for a,b in combinations(w,2)) for w in product(range(n),repeat=k))
                assert brute==sum(v*j**k for j,v in enumerate(c));checks+=1
            for q in (3,5,7,11,13):
                d=1+q*(q-1)
                assert sum(v*pow(j,d,q) for j,v in enumerate(c))%q==n%q;checks+=1
    # Genuine even-active alphabets, with nontrivial high commutator restrictions.
    D=list(product((0,2,4,6),repeat=2)); ok=lambda a,b:compatible(a,b,8)
    c=clique_coefficients(D,ok)
    assert sum(v*j**2 for j,v in enumerate(c))<len(D)**2
    for q in (3,5,7,11,13,17):
        assert sum(v*pow(j,1+3*(q-1),q) for j,v in enumerate(c))%q==len(D)%q;checks+=1
    return checks


class Model:
    def __init__(self,e,main,gadget=None):
        self.e=e; self.h=[];self.block=[];self.eff=[];self.rows=[];self.q=[]
        # rows: modulus, optional (pair), optional (power twist generator,value), switch index
        for k,Q in enumerate(main):
            ix=[]
            for a in Q:
                i=len(self.h);ix.append(i);self.h.append(min(a,e-1));self.eff.append(a);self.block.append(k)
                if a==e:self.rows.append((2,None,(i,1),None))
            self.q.append(ix)
            for i,j in combinations(ix,2):self.rows.append((2,(i,j),None,k))
        self.tog=len(main);i=len(self.h);self.h.append(1);self.eff.append(1);self.block.append(self.tog);self.rows.append((2,None,(i,1),self.tog))
        self.gix=[]
        if gadget:
            b,n,k=gadget
            for z in range(n):
                i=len(self.h);self.gix.append(i);self.h.append(b);self.eff.append(b);self.block.append(self.tog+1)
                self.rows.append((2**b,None,(i,0 if z<k else 2**(b-1)),None))
            for i,j in combinations(self.gix,2):self.rows.append((2**b,(i,j),None,None))
        for i,j in combinations(range(len(self.h)),2):
            if self.block[i]!=self.block[j]:self.rows.append((2,(i,j),None,None))
        self.U=list(product(*(range(2**h) for h in self.h)))
        self.rows=tuple(self.rows)

    def allowed(self,a,sw):
        n=2**a;out=[]
        for u in self.U:
            if any(n*x%(2**h) for x,h in zip(u,self.h)):continue
            for m,pair,tw,s in self.rows:
                if s in sw:continue
                if pair:
                    i,j=pair;v=(n*(n-1)//2)*u[i]*u[j]
                else:
                    i,t=tw;v=n*u[i]//(2**self.h[i])*t
                if v%gcd(n,m):break
            else:out.append(u)
        return out

    def count(self,P,sw):
        sets=[self.allowed(a,sw) for a in P]
        br=[(m,i,j) for m,pair,tw,s in self.rows if pair and s not in sw for i,j in [pair]]
        return sum(all((u[i]*v[j]-u[j]*v[i])%m==0 for u,v in combinations(f,2) for m,i,j in br) for f in product(*sets))

    def lift(self,P):
        # fixed zero field parity, all switchable restrictions vacuous.
        opts=[[u for u in self.allowed(a,set()) if not any(x%2 for x in u)] for a in P]
        br=[(m,i,j) for m,pair,tw,s in self.rows if pair for i,j in [pair]]
        return sum(all((u[i]*v[j]-u[j]*v[i])%m==0 for u,v in combinations(f,2) for m,i,j in br) for f in product(*opts))


def D(P,Q):
    return sum(rank2(f)>=2 for f in product(*(list(product(*(range(2) if h<=a else range(1) for h in Q))) for a in P)))


def switch_tests():
    cases=[(2,[(1,1),(1,2)],None),(3,[(1,3)],(2,2,1)),(4,[(1,1)],(3,2,1))]
    checks=0
    for e,main,g in cases:
        H=Model(e,main,g)
        sources=[(1,),(2,),(e,),(1,1),(1,e),(e,e)]
        if e==2:sources.append((1,1,2))
        for P in sources:
            base=H.count(P,set());F=H.lift(P);m1=P.count(1);d0=2**len(P)-2**(len(P)-m1)
            diffs=[F*(D(P,Q)+(2**Q.count(1)-1-Q.count(1))*d0) for Q in main]+[F*d0]
            for mask in range(1,1<<(len(main)+1)):
                sw={i for i in range(len(main)+1) if mask>>i&1}
                actual=H.count(P,sw)
                assert actual-base==sum(diffs[i] for i in sw),(e,P,sw,base,actual,diffs)
                checks+=1
    return checks


if __name__=='__main__':
    print('finite-alphabet checks:',alphabet_tests(),flush=True)
    print('direct active switch comparisons:',switch_tests(),flush=True)
