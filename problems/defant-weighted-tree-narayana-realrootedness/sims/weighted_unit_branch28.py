#!/usr/bin/env python3
"""Exact regression checks for the recursive unit-branch lemma (Agent28).
No numerical roots or external dependencies. Finite checks are not the theorem.
"""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from math import comb, gcd, lcm
import random

def add(a,b):
    return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
                 for i in range(max(len(a),len(b))))

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return tuple(c)

def scale(a,c): return tuple(c*x for x in a)
def prod(ps):
    a=(F(1),)
    for b in ps: a=mul(a,b)
    return a

def rising(x,n):
    a=F(1)
    for i in range(n): a*=x+i
    return a

@lru_cache(None)
def moment(n,alpha):
    beta=F(3,2)
    return tuple(F(comb(n,k))*rising(alpha,k)*rising(beta,n-k)/rising(alpha+beta,n)
                 for k in range(n+1))

def L(n): return moment(n,F(3,2))
def B(n): return moment(n,F(1,2))

def expectation(factors,alpha):
    """E prod((1-U) A_i(z)+U C_i(z)), U~Beta(alpha,3/2)."""
    coeff=[(F(1),)]
    for a,c in factors:
        out=[(F(0),)]*(len(coeff)+1)
        for k,p in enumerate(coeff):
            out[k]=add(out[k],mul(p,a));out[k+1]=add(out[k+1],mul(p,c))
        coeff=out
    n=len(factors); beta=F(3,2); den=rising(alpha+beta,n)
    ans=(F(0),)
    for k,p in enumerate(coeff): ans=add(ans,scale(p,rising(alpha,k)*rising(beta,n-k)/den))
    return ans

def canon(p):
    a=list(p)
    while len(a)>1 and a[-1]==0:a.pop()
    return tuple(a)

def integer_primitive(p):
    den=lcm(*(x.denominator for x in p)); a=[int(den*x) for x in p]
    g=gcd(*a); assert g>0
    return [x//g for x in a]

def outside(p):
    """Strict reciprocal Schur test, exact integers; all roots |z|>1."""
    a=integer_primitive(canon(p))
    while len(a)>1:
        if abs(a[-1])>=abs(a[0]): return False
        a=[a[0]*x-a[-1]*y for x,y in zip(a,a[::-1])][:-1]
        while len(a)>1 and a[-1]==0:a.pop()
        g=gcd(*a); assert g>0; a=[x//g for x in a]
    return a[0]!=0

def literal(tree,root,ds,j=0,mode='L'):
    """Independent enumeration of every unit-edge allocation."""
    ans=(F(0),)
    for alloc in product((0,1),repeat=len(tree)):
        n=dict(ds); n[root]+=j
        for (u,v),i in zip(tree,alloc):n[u]+=i;n[v]+=1-i
        factors=[]
        for v,h in n.items():
            if v==root and mode=='omit':continue
            factors.append(B(h) if v==root and mode=='B' else L(h))
        ans=add(ans,prod(factors))
    return canon(ans)

def recursion(tree,root,ds):
    """Rooted message recursion; no division by the child messages."""
    adj={v:[] for v in ds}
    for u,v in tree:adj[u].append(v);adj[v].append(u)
    def go(u,parent):
        msgs=[go(v,u) for v in adj[u] if v!=parent]
        facts=[((F(1),),(F(0),F(1)))]*ds[u]
        den=(F(1),)
        for p0,p1,_,_ in msgs:
            c=add(p0,p1);num=add(p1,(F(0),)+p0)
            den=mul(den,c);facts.append((c,num))
        p0=canon(expectation(facts,F(3,2)))
        p1=canon(expectation(facts+[((F(1),),(F(0),F(1)))],F(3,2)))
        a=canon(expectation(facts,F(1,2)))
        assert p0==p0[::-1] and p1==p1[::-1]
        assert len(p1)==len(p0)+1
        assert outside(add(p0,p1))
        return p0,p1,a,den
    return go(root,None)

def heavy_literal(tree,e,ds):
    rest=[f for f in tree if f!=e];u,v=e; ans=(F(0),)
    for alloc in product((0,1),repeat=len(rest)):
        n=dict(ds)
        for (x,y),i in zip(rest,alloc):n[x]+=i;n[y]+=1-i
        ans=add(ans,mul(scale(add(B(n[u]),B(n[v])),F(1,2)),
                        prod(L(n[x]) for x in n if x not in e)))
    return canon(ans)

def component(tree,root):
    seen={root}
    while True:
        nxt=seen|{v for u,v in tree if u in seen}|{u for u,v in tree if v in seen}
        if nxt==seen:return seen
        seen=nxt

def main():
    rng=random.Random(281215)
    msg_cases=heavy_cases=0
    for n in range(1,7):
        for t in range(6):
            tree=[(rng.randrange(v),v) for v in range(1,n)]
            ds={v:rng.randrange(4) for v in range(n)}
            for root in range(n):
                p0,p1,a,c=recursion(tree,root,ds)
                assert p0==literal(tree,root,ds,0)
                assert p1==literal(tree,root,ds,1)
                assert a==literal(tree,root,ds,0,'B')
                assert c==literal(tree,root,ds,0,'omit')
                msg_cases+=1
            for e in tree:
                rest=[f for f in tree if f!=e];u,v=e
                U=component(rest,u);V=set(ds)-U
                _,_,a,c=recursion([f for f in rest if f[0] in U],u,{x:ds[x] for x in U})
                _,_,b,d=recursion([f for f in rest if f[0] in V],v,{x:ds[x] for x in V})
                symbol=canon(scale(add(mul(a,d),mul(c,b)),F(1,2)))
                assert symbol==heavy_literal(tree,e,ds)
                assert outside(symbol)
                heavy_cases+=1
    assert msg_cases==126 and heavy_cases==90
    print(f'PASS {msg_cases} rooted exact identities; {heavy_cases} heavy-edge symbol identities and strict reciprocal Schur checks')

if __name__=='__main__':main()
