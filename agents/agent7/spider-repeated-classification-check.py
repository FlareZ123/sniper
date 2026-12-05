#!/usr/bin/env python3
"""Exact diagnostics for eventual repeated-arm factor separation/classification."""
from itertools import combinations_with_replacement,product
from collections import Counter
import sympy as sp
z=sp.Symbol('z');x,y=sp.symbols('x y')

def cycdeg(arms):
    t=sum(arms);Q=sp.prod(sum(z**j for j in range(a+1)) for a in arms)
    D=sp.Poly(Q*Q-z**t,z,domain='ZZ')
    a=min(arms);ds=set(sp.divisors(a)+sp.divisors(a+2))-{1}
    predicted=1; total=0
    for d in sorted(ds):
        if any(l%d not in (0,(-2)%d) for l in arms): continue
        h=0 if d==2 else sum(l%d==d-2 for l in arms)
        neg=0 if d==2 else sum(l for l in arms if l%d==d-2)
        e=2 if d==2 or t-neg==neg+2*h else 1
        f=sp.Poly(sp.cyclotomic_poly(d,z),z,domain='ZZ')
        assert D.rem(f**e).is_zero and not D.rem(f**(e+1)).is_zero,(arms,d,e)
        predicted*=f**e;total+=e*f.degree()
    if not isinstance(predicted,sp.Poly):predicted=sp.Poly(predicted,z,domain='ZZ')
    rem=D.exquo(predicted)
    for d in range(2,8*t+1):
        if sp.totient(d)<=rem.degree():
            assert not rem.rem(sp.Poly(sp.cyclotomic_poly(d,z),z,domain='ZZ')).is_zero,(arms,d)
    assert rem.degree()>=t,(arms,total,rem.degree())
    return total,rem.degree()

def pref(w):
    a=0;b=0;out=Counter({(0,0):1})
    for c in w:
        a+=c==0;b+=c==1;out[a,b]+=1
    return out

def intervals(w):
    out=Counter()
    for i in range(len(w)):
        a=b=0
        for c in w[i:]:a+=c==0;b+=c==1;out[a,b]+=1
    return out

def mul(A,B):
    C=Counter()
    for (a,b),c in A.items():
        for (u,v),d in B.items():C[a+u,b+v]+=c*d
    return C

def inv(words):
    P=Counter({(0,0):1});E=Counter()
    for w in words:P=mul(P,pref(w));E.update(intervals(w))
    return tuple(sorted(P.items())),tuple(sorted(E.items()))

def interleave(s,u):
    return tuple(v for a in u for v in (*s,a))+tuple(s)

if __name__=='__main__':
    cases=[(1,1),(2,2),(3,3),(4,4),(5,5),(3,3,4),(4,4,6),(5,5,8),(2,2,8),(6,6,10),(4,6,10,16,16),(2,2,2,2)]
    for k in range(2,5):
        cases.extend(a for a in combinations_with_replacement(range(1,6),k) if len(set(a))<len(a))
    cases=sorted(set(cases));ext=[]
    for a in cases:
        c,n=cycdeg(a)
        if c==sum(a):ext.append(a)
    print('cyclotomic multiplicities / degree bound PASS',len(cases),'profiles; equality cases',len(ext))
    total=0
    for ell,k in [(1,3),(2,3),(3,3),(4,2),(6,2)]:
        ws=list(product((0,1),repeat=ell));seen={}
        for words in combinations_with_replacement(ws,k):
            key=inv(words);assert key not in seen or seen[key]==words,(ell,k,words,seen[key]);seen[key]=words;total+=1
    print('prime/4 repeated attachment P,E injectivity PASS',total,'binary multisets')
    for L in range(6,31):
        divisors=[d for d in range(3,L) if L%d==0]
        if not divisors:continue
        d=divisors[0];q=L//d;s=(0,)*(d-2)+(1,);sr=s[::-1];u=(0,)*(q-1);v=(1,)*(q-1)
        W=tuple(sorted((interleave(s,u),interleave(sr,v))));Z=tuple(sorted((interleave(sr,u),interleave(s,v))))
        assert W!=Z and inv(W)==inv(Z),(L,d)
    print('all composite augmented lengths 6..30 explicit repeated-arm collisions PASS')
