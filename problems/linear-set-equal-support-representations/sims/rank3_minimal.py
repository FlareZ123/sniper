#!/usr/bin/env python3
from itertools import product,combinations_with_replacement
from collections import Counter,defaultdict
from math import gcd
import sys

def prime_factors(n):
    p=2; a=[]
    while p*p<=n:
        if n%p==0:
            a.append(p)
            while n%p==0:n//=p
        p+=1
    if n>1:a.append(n)
    return a

class Field:
    def __init__(self,q,n):
        self.q=q; self.n=n; self.N=q**n; self.order=self.N-1
        self.pows=[q**i for i in range(n)]
        self.fac=prime_factors(self.order)
        # Enumerating orbit of X tests primitive irreducible monic polynomial directly.
        for c in range(1,self.N):
            if c%q==0:continue
            self.coeff=[-(c//q**i%q)%q for i in range(n)]
            x=1; log={}; exp=[]
            while x not in log:
                log[x]=len(exp);exp.append(x);x=self.mul_x(x)
            if len(exp)==self.order and x==1:
                self.log=log;self.exp=exp;print('field',q,n,'modcoeff',c,flush=True);break
        else:raise ValueError('no primitive')
    def mul_x(self,x):
        q=self.q;n=self.n;d=x//self.pows[-1];x=(x%self.pows[-1])*q
        if d==0:return x
        if q==2:return x^sum(a*b for a,b in zip(self.coeff,self.pows))
        return sum(((x//b%q+d*a)%q)*b for a,b in zip(self.coeff,self.pows))
    def add(self,x,y):
        if self.q==2:return x^y
        q=self.q
        return sum(((x//b+y//b)%q)*b for b in self.pows)
    def mul(self,x,y):return self.exp[(self.log[x]+self.log[y])%self.order] if x and y else 0
    def pow(self,x,e):return self.exp[self.log[x]*e%self.order] if x else int(e==0)


def canon(S,N):
    S=sorted(S);k=len(S)
    # all translations, lexicographically minimal sorted exponents
    # implement minimal rotation of cyclic gaps (only small S here).
    diffs=[(S[(i+1)%k]-S[i])%N for i in range(k)]
    i=min(range(k),key=lambda j:tuple(diffs[j:]+diffs[:j]))
    return tuple(diffs[i:]+diffs[:i])


def run(q,full=True):
    p,m=(2,2) if q==4 else (q,1);F=Field(p,6*m);N=F.order//(q-1);h=q*q+q+1;E=F.exp[::q**3+1];H=F.exp[::(q**3+1)*(q-1)]
    # t normalized modulo H; coset representatives in exponent group, exclude E.
    D=(q**3+1)*(q-1)
    S=[];Ts=[];masks=[];norms=[]
    for i in range(D):
        if i%(q**3+1)==0:continue
        t=F.exp[i]
        v=[F.add(1,F.mul(t,u)) for u in H]
        # Y_t=x(1+t*x^(q-1)). Exponents mod F*.
        A=tuple(sorted((F.log[va]+j*(q**3+1))%N for j,va in enumerate(v)))
        assert len(set(A))==h
        diffs={(a-b)%N for a in A for b in A if a!=b};m=sum(1<<d for d in diffs)
        S.append(A);Ts.append(i);masks.append(m)
        norms.append(F.pow(t,q**3+1))
    S.append(tuple(range(0,N,q**3+1)));Ts.append(-1);masks.append(sum(1<<j for j in range(q**3+1,N,q**3+1)))
    assert len(S[-1])==h
    assert len({canon(a,N) for a in S})==len(S)
    print('spaces',len(S),'ratio size counts',Counter(m.bit_count() for m in masks),flush=True)
    count=0;products=defaultdict(list);pair_types=Counter();partner=Counter();norm_type=Counter()
    for i,j in combinations_with_replacement(range(len(S)),2):
        actual=not bool(masks[i]&masks[j]);s,t=Ts[i],Ts[j]
        if t<0:
            predicted=s>=0
        elif (s-t)%(q**3+1):
            predicted=False
        else:
            S0,T0=F.exp[s],F.exp[t]
            normlam=F.pow(F.exp[(t-s)%F.order],h)
            normpair=F.pow(F.mul(F.pow(S0,q**3),T0),h)
            predicted=normlam!=1 and normpair!=1
        assert actual==predicted,(q,s,t,actual,predicted)
        if not actual:continue
        count+=1;partner[i]+=1;partner[j]+=1
        s,t=Ts[i],Ts[j]
        ty='E' if t<0 else 'parallel' if (s-t)%(q**3+1)==0 else 'nonparallel'
        pair_types[ty]+=1
        if t>=0:
            ns,nt=norms[i],norms[j]
            # relative norm s (to E), then to F.
            ns0=F.pow(ns,h);nt0=F.pow(nt,h)
            norm_type[(ty,ns0,nt0)]+=1
        if full:
            P={(a+b)%N for a in S[i] for b in S[j]};assert len(P)==h*h
            products[canon(P,N)].append((i,j,ty))
    assert count==q**3*(q-1)+q**3*(q-1)*(q-2)//2-(q**3*(q-2)+(q%2))//2
    print('compatible pairs',count,'types',pair_types,'degree distribution',Counter(partner.get(i,0) for i in range(len(S))),flush=True)
    print('norm types',norm_type,flush=True)
    if full:
        print('support classes',len(products),'fibre counts',Counter(len(v) for v in products.values()),flush=True)
        assert all(len(v)==(2 if v[0][2]=='E' else 1) and len({t for _,_,t in v})==1 for v in products.values())
        assert all(sum(1 for i in range(len(P)) if P==P[i:]+P[:i])==(h if v[0][2]=='E' else 1) for P,v in products.items())
        print('fibre types',Counter(tuple(sorted(Counter(t for _,_,t in v).items())) for v in products.values()),flush=True)
        for v in products.values():
            if len(v)>1 and not all(t=='E' for _,_,t in v):
                print('non-E fibre example',[(Ts[i],Ts[j],t) for i,j,t in v],flush=True);break
    return F,S,Ts,masks
if __name__=='__main__':
    for q in map(int,sys.argv[1:] or [2,3,4,5,7]):run(q,full=q<=3)
    print('PASS')
