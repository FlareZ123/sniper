#!/usr/bin/env python3
"""Equal-maximum-part two-prime inverse certificate."""
from itertools import combinations
from collections import deque
from functools import lru_cache
from exact_ratio_inverse_agent12 import inverse
from math import gcd
import sympy as s
from sys import argv
x=s.symbols('p')

def parts(n,m=None):
    if n==0:yield ();return
    for a in range(min(n,n if m is None else m),0,-1):
        for b in parts(n-a,a):yield (a,)+b

def poly(lam):
    e=sum(lam)
    return s.Poly(x**(2*e)-(x-1)*sum(x**(sum(min(j,a) for a in lam)+j) for j in range(e)),x)

def positive(f,at):
    cs=s.Poly(f,x).shift(at).all_coeffs()
    return cs[-1]>0 and min(cs)>=0

def rootfloor(a,b,k):
    lo,hi=0,1
    while b*hi**k<=a:hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if b*m**k<=a:lo=m
        else:hi=m
    return lo

@lru_cache(None)
def prime(n):
    assert 0<=n<2**64, n
    return s.isprime(n) # deterministic for inputs below 2**64

@lru_cache(None)
def prime_factors(n):
    n=abs(int(n));fs=s.factorint(n)
    assert s.prod(t**e for t,e in fs.items())==n
    assert all(prime(int(t)) for t in fs)
    return {int(t) for t in fs}

def relaxed_inverse(a,b,q):
    # a/b normalized ratio. Exact equality needs a M_B-b M_A=C.
    if (a-b)*q%(q-1):return False,0
    start=((a-b)*q//(q-1),0,0)
    low=-(b//(q-1));high=a//(q-1)
    if not low<=start[0]<=high:return False,0
    if start[0]==0:return True,1
    seen={start};todo=deque([start])
    while todo:
        r,u,v=todo.popleft()
        for A in range(2-u):
            for B in range(2-v):
                t=q*r-a*B+b*A
                if not low<=t<=high:continue
                if t==0:return True,len(seen)
                state=(t,A,B)
                if state not in seen:seen.add(state);todo.append(state)
    return False,len(seen)

def label(l):return ''.join(map(str,l))

def run(e):
    ls=list(parts(e));ps=[poly(l) for l in ls]
    total=degree_excl=ratio_excl=small=large=zero_ct=0
    survivors=[]; unresolved=[];rows=[]; automata=[]
    def test(A,B,p,q,tag):
        aa,bb=int(A.eval(p)),int(B.eval(p));g=gcd(aa,bb);aa//=g;bb//=g
        if (aa-bb)%(q**3*(q-1)**2)==0 and q*(aa-bb)<bb and gcd(aa*bb,q*(q-1))==1:
            ok,n=relaxed_inverse(aa,bb,q)
            if ok: ok=inverse(q,aa,bb) is not None
            automata.append((p,q,aa,bb,ok,n))
            if ok:survivors.append((p,q,aa,bb,tag))
    for i,j in combinations(range(len(ls)),2):
        if ls[i][0]!=ls[j][0]:continue
        total+=1
        A,B=ps[i],ps[j]
        if (A-B).LC()<0:A,B=B,A
        a,b=A.as_expr(),B.as_expr();D=A-B
        assert positive(D.as_expr(),2),(ls[i],ls[j])
        F=s.div(D,s.Poly((x-1)**2,x));assert F[1].is_zero
        F=F[0].as_expr();fs=s.factor_list(F)[1]
        assert s.factor_list(F)[0]==1
        assert s.expand(s.prod(t**m for t,m in fs)-F)==0
        # p=2 can have q=p+1; handle its complete difference first.
        for q in prime_factors(int(F.subs(x,2))):
            if q>2:
                small+=1;test(A,B,2,q,'p=2')
        f=s.prod(t**m for t,m in fs if t not in [x,x-1,x+1]);f=s.expand(f)
        if positive((x+1)**3-f,2) and positive(f,2):
            degree_excl+=1;continue
        if positive((x+2)*D.as_expr()-b,3):
            ratio_excl+=1;cut=3
        else:
            h=B.degree()-D.degree();assert h>=1
            cut=max(7,2**(h+1)+3)
        # q^3 divides F(p); factor exactly for the finite small-p range.
        for p in range(3,cut):
            if not prime(p):continue
            ff=abs(int(f.subs(x,p)))
            for q in prime_factors(ff):
                if q<=p:continue
                small+=1
                test(A,B,p,q,"small")
        if cut==3:continue
        if h==1:continue # strict mark-index result excludes every p>=cut>=7
        Q,R=s.div(B,D);T=Q.as_expr()-(1 if R.LC()<0 else 0)
        assert not R.is_zero
        assert positive(b-T*D.as_expr(),cut) and positive((T+1)*D.as_expr()-b,cut),(ls[i],ls[j],cut,T)
        fs=s.factor_list(f)[1];qs=set();zero=[]
        for (u,m),(v,n) in combinations(fs,2):
            res=int(s.resultant(u,v,x));assert res
            qs.update(prime_factors(res))
        for u,m in fs:
            power=(3+m-1)//m
            if positive(u,cut) and positive((x+2)**power-u,cut):continue
            M=2**(h-1)+1
            for c in range(-M,M):
                res=int(s.resultant(u,T-c,x))
                if res:qs.update(prime_factors(res))
                else:zero.append((str(u),m,h-1,c))
        if zero:
            zero_ct+=len(zero);unresolved.append((label(ls[i]),label(ls[j]),T,zero))
        qs={q for q in qs if q>cut}
        local=0
        for q in qs:
            for k in range(1,h):
                m=rootfloor(q**k,1,h)
                for p in range(max(cut,m-6),min(q,m+7)):
                    if not prime(p):continue
                    large+=1;local+=1
                    test(A,B,p,q,"large")
        rows.append((label(ls[i]),label(ls[j]),h,cut,len(qs),len(zero),local,max(qs,default=0)))
    print('e',e,'pairs',total,'degree excluded',degree_excl,'ratio excluded',ratio_excl,'small candidates',small,'large checks',large,'zero resultants',zero_ct,'survivors',len(survivors))
    for r in rows:print(*r)
    for r in automata:print("AUTOMATON",r)
    for r in survivors:print('SURVIVOR',r)
    for r in unresolved:print('UNRESOLVED',r)
    return survivors,unresolved
if __name__=='__main__':
    for e in map(int,argv[1:] or ["8","9","10"]):
        failures=run(e)
        if e in (8,9,10,11,12):assert not any(failures)
