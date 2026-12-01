#!/usr/bin/env python3
"""Exact regression for the unique-critical-component derivative-face theorem.
Requires Python 3, networkx and sympy. No floating point decisions.
All graph atlas graphs through order 6 are considered as noncritical D;
all connected C of orders 2..5, plus explicit near-clique families.
"""
from functools import lru_cache
from fractions import Fraction
import networkx as nx
import sympy as sp

x = sp.Symbol('x')

def trim(p):
    p = tuple(p)
    while len(p) > 1 and p[-1] == 0:
        p = p[:-1]
    return p

def add(a,b):
    return trim((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))

def scale(a,s):
    return trim(v*s for v in a)

def mul(a,b):
    p=[0]*(len(a)+len(b)-1)
    for i,ai in enumerate(a):
        for j,bj in enumerate(b): p[i+j]+=ai*bj
    return trim(p)

def deriv(p):
    return trim(-i*v for i,v in enumerate(p)) # -t d/dt

def poly(p): return sp.Poly.from_list(list(reversed(p)),x,domain=sp.QQ)

class CriticalRoot:
    def __init__(self,p):
        pp=poly(p)
        candidates=[]
        for f,_ in sp.factor_list(pp)[1]:
            for (a,b),m in f.intervals(eps=sp.Rational(1,2**70)):
                if b>0:
                    assert a>0
                    candidates.append((a,b,f))
        candidates.sort(key=lambda row:row[0])
        a,b,self.f=candidates[0]
        assert all(b<other[0] for other in candidates[1:])
        self.lo=Fraction(a); self.hi=Fraction(b)
        self.D=1<<65
        self._refresh()
        self.rational=(a==b)

    def _refresh(self):
        self.l=(self.lo.numerator*self.D)//self.lo.denominator
        self.h=-((-self.hi.numerator*self.D)//self.hi.denominator)
        self.lowp=[self.D**(32-i)*self.l**i for i in range(33)]
        self.highp=[self.D**(32-i)*self.h**i for i in range(33)]

    @lru_cache(maxsize=200000)
    def sign(self,p):
        assert len(p)<=33
        low=sum(v*(self.lowp[i] if v>=0 else self.highp[i]) for i,v in enumerate(p))
        high=sum(v*(self.highp[i] if v>=0 else self.lowp[i]) for i,v in enumerate(p))
        if low>0:return 1
        if high<0:return -1
        r=poly(p).rem(self.f)
        if r.is_zero:return 0
        # An irreducible polynomial and a nonzero remainder have no common root.
        # Refine the exact isolating interval, never classify by an approximation.
        if self.rational:
            y=r.eval(sp.Rational(self.lo.numerator,self.lo.denominator))
            return int(y>0)-int(y<0)
        while True:
            self.D*=2
            m=(self.lo+self.hi)/2
            def evalat(f,t): return f.eval(sp.Rational(t.numerator,t.denominator))
            if evalat(self.f,self.lo)*evalat(self.f,m)<0:self.hi=m
            else:self.lo=m
            self._refresh()
            low=sum(v*(self.lowp[i] if v>=0 else self.highp[i]) for i,v in enumerate(p))
            high=sum(v*(self.highp[i] if v>=0 else self.lowp[i]) for i,v in enumerate(p))
            if low>0:return 1
            if high<0:return -1

def profiles(G):
    G=nx.convert_node_labels_to_integers(G); n=len(G)
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    @lru_cache(None)
    def F(s):
        if not s:return (1,)
        bit=s&-s;v=bit.bit_length()-1
        return add(F(s^bit),(0,)+scale(F((s^bit)&~adj[v]),-1))
    full=F((1<<n)-1)
    return n,full,sorted({F(s) for s in range(1<<n)})

def check_pair(C,D,root):
    nc,fc,pc=C; N,fd,pd=D
    if not all(root.sign(p)>0 for p in pd): return None
    # b <= (N/(N+1))**N, compared using an exact algebraic sign.
    if root.sign(add(scale(fd,(N+1)**N),(-N**N,)))>0:return None
    c=deriv(fc); cb=mul(c,fd)
    tested=0
    for a in pc:
        for b in pd:
            f=mul(a,b)
            ell=add(deriv(f),mul(cb,add(f,(-1,))))
            expected=0 if ((a==(1,) and b==(1,)) or (a==fc and b==fd)) else 1
            assert root.sign(ell)==expected,(C,D,a,b,ell,expected)
            tested+=1
    return tested

def explicit_family(m):
    # C = K_(2m) minus one edge; D = K_(m,m).
    C=nx.complete_graph(2*m);C.remove_edge(0,1)
    D=nx.complete_bipartite_graph(m,m)
    return profiles(C),profiles(D)

def main():
    atlas=[g for g in nx.graph_atlas_g() if 1<=len(g)<=6]
    cs=[profiles(g) for g in atlas if 2<=len(g)<=5 and nx.is_connected(g)]
    ds=[profiles(g) for g in atlas]
    total=checks=short=smallb=0
    for C in cs:
        root=CriticalRoot(C[1]); assert root.sign(C[1])==0
        assert all(root.sign(p)>0 for p in C[2] if p!=C[1])
        for D in ds:
            z=check_pair(C,D,root)
            if z is None:continue
            total+=1;checks+=z
            if D[0]<C[0]-1:short+=1
            if root.sign(add(scale(D[1],3),(-1,)))>0:smallb+=1
    print(f'atlas: {total} pairs; {checks} exact profile weights; {short} D below size bound; {smallb} b>1/3')
    family=0
    for m in range(2,8):
        C,D=explicit_family(m);z=check_pair(C,D,CriticalRoot(C[1]));assert z is not None
        family+=z
    print(f'near-clique/bipartite: 6 pairs; {family} exact profile weights')
    # The first-derivative threshold is asymptotically sharp for stars plus isolates.
    # For exact finite examples, pick a star and D of k isolates with b>1/2.
    # Use binomial formulas rather than enumerate exponentially many subsets.
    for r,k in [(100,10),(200,20),(400,30)]:
        # Root sign evaluator above is bounded to degree 32; for large stars use
        # exact rational interval arithmetic directly in the closed form.
        lo,hi=Fraction(0),Fraction(1)
        for _ in range(100):
            t=(lo+hi)/2
            if (1-t)**r>t:lo=t
            else:hi=t
        # At tau, A=tau and c=tau*(1+r*tau/(1-tau)).
        # The normalized derivative weight is -1+k*tau/(1-tau)+c*(1-tau)^k.
        b_lo=(1-hi)**k
        upper=-1+k*hi/(1-hi)+hi*(1+r*hi/(1-hi))*(1-lo)**k
        assert b_lo>Fraction(1,2) and upper<0,(r,k,b_lo,upper)
    print('3 exact finite sharpness illustrations')

if __name__=='__main__':main()
