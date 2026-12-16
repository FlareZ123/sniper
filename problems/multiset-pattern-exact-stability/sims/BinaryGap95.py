"""Literal leading-count diagnostic; no numerical premise in the theorem."""
from itertools import product,combinations
from collections import Counter
from math import factorial,comb
from fractions import Fraction

def words(cs):
    if not sum(cs):yield ();return
    for j,c in enumerate(cs):
        if c:
            ns=list(cs);ns[j]-=1
            for t in words(ns):yield (j,)+t

def delta(w,p):
    n=len(set(w))
    return sum(tuple(0 if x==a else 1 for x in w if x in (a,b))==p
               for a,b in combinations(range(n),2))

def run_gaps(p,x):
    q=p.count(x); other=1-x
    gaps=[0]*(q+1); j=0
    for x0 in p:
        if x0==other:j+=1
        else:gaps[j]+=1
    return gaps

def literal(p,n,l):
    q=len(p)//2;N=n*q;out=Counter()
    for v in words((q,)*n):
        choices=[]
        for r in range(n):
            pos=[0]+[j+1 for j,x in enumerate(v) if x==r]+[N+1]
            runs=run_gaps(p,1 if r<l else 0)
            choices.append([(frozenset(range(pos[j],pos[j+1])),d)
                            for j,d in enumerate(runs) if d])
        d0=delta(v,p)
        for sel in product(*choices):
            J=sorted(set().union(*(s for s,d in sel)))
            if len(J)!=n:continue
            for pop in product(range(q),repeat=n):
                g=dict(zip(J,pop))
                if all(sum(g[j] for j in s)<d for s,d in sel):out[d0]+=1
    return {i:Fraction(c,factorial(N-n)) for i,c in out.items()}

def gpoly(p,t,side):
    q=len(p)//2
    if t==0:return {0:Fraction(1)}
    a=1
    while a<len(p) and (p[a] if side=='P' else p[-a-1])==(p[0] if side=='P' else p[-1]):a+=1
    c=Counter()
    for pi in words((1,)*t):
        for w in words((q-1,)*t):
            c[delta(pi+w if side=='P' else w+pi,p)]+=1
    fac=Fraction(comb(a+t-1,t),factorial(t*(q-1)))
    return {i:v*fac for i,v in c.items()}

def add(out,a,coef=1):
    for i,c in a.items():out[i]+=coef*c

def mul(a,b):
    out=Counter()
    for i,c in a.items():
        for j,d in b.items():out[i+j]+=c*d
    return out

def formula(p,n,l):
    q=len(p)//2;unit=Fraction(1,factorial(q-1));u=n-l
    a=run_gaps(p,0)[0];b=run_gaps(p,0)[-1]
    if p[0]==p[-1]==0:
        if l not in (0,n): raise ValueError('same endpoints only extremes')
        if l==n:return {0:(q*unit)**n}
        out=Counter();c=(q-a-b)*unit
        for t in range(n+1):
            for s in range(n-t+1):
                coef=comb(n,t)*comb(n-t,s)*c**(n-t-s)
                add(out,mul(gpoly(p,t,'P'),gpoly(p,s,'S')),coef)
        return {i:x for i,x in out.items() if x}
    else:
        assert p[0]==0 and p[-1]==1
        a=run_gaps(p,0)[0];b=run_gaps(p,1)[-1]
        P=Counter();S=Counter()
        for t in range(u+1):add(P,gpoly(p,t,'P'),comb(u,t)*((q-a)*unit)**(u-t))
        for t in range(l+1):add(S,gpoly(p,t,'S'),comb(l,t)*((q-b)*unit)**(l-t))
        return {i:x for i,x in mul(P,S).items() if x}

if __name__=='__main__':
    cases=[(0,1,0,1),(0,1,0,0,1,1),(0,0,1,0,1,1),
           (0,1,1,0,1,0),(0,0,1,0,1,1,1,0),
           (0,0,1,1,0,0,1,1)]
    k=0
    for p in cases:
        assert p.count(0)==p.count(1)
        for n in (2,3):
            if len(p)==8 and n==3:continue
            for l in ((0,n) if p[0]==p[-1] else (0,1)):
                x=literal(p,n,l);y=formula(p,n,l)
                assert x==y,(p,n,l,x,y)
                print(p,n,l,x,flush=True);k+=1
    print('PASS',k)
