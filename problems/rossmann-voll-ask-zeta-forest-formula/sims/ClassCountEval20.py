#!/usr/bin/env python3
"""Finite diagnostics for the algebraic-evaluation theorem (not its proof).
Python 3 standard library only. Exact rational and Gaussian-integer arithmetic.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter


def graphs(n):
    edges = list(combinations(range(n), 2))
    for mask in range(1 << len(edges)):
        yield n, tuple(e for j, e in enumerate(edges) if mask >> j & 1)


def component_data(n, E):
    adj = [0] * n
    for u, v in E:
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    for U in range(1 << n):
        unseen, hood, c = U, U, 0
        while unseen:
            frontier = unseen & -unseen
            unseen ^= frontier
            c += 1
            while frontier:
                v = frontier & -frontier
                frontier ^= v
                nbr = adj[v.bit_length()-1]
                hood |= nbr
                new = nbr & unseen
                unseen ^= new
                frontier |= new
        yield U, c, hood.bit_count()


def class_eval(G, x):
    n, E = G
    return sum((x-1)**U.bit_count() * x**(len(E)+c-N)
               for U, c, N in component_data(n, E))


def component_eval(G, x):
    n, E = G
    return sum((x-1)**U.bit_count() * (x+1)**c
               for U, c, _ in component_data(n, E))


def profile(G):
    n, E = G
    return Counter((U.bit_count(), sum(not (U >> u & 1 or U >> v & 1)
                                       for u,v in E))
                   for U in range(1 << n))


def eval_profile(C, w, y):
    return sum(a*w**i*y**j for (i,j),a in C.items())


def split_lift(G, s, t):
    n, E = G
    edges = list(combinations(range(n*s), 2))
    for j,(u,v) in enumerate(E):
        for k in range(t):
            a = n*s+j*t+k
            edges += [(b, a) for z in (u,v) for b in range(z*s,(z+1)*s)]
    return n*s+t*len(E), tuple(edges)


def decode_rational(G, x):
    """Use explicit profile to SIMULATE the one oracle value, then decode."""
    n,E=G; m=len(E); a,b=x.numerator,x.denominator
    s=2*(n+1); U=a**s-b**s; B=b**s
    H=2**n*max(abs(U),B)**n
    t=2
    while max(abs(a),b)**t <= 2*H+1:
        t+=2
    C,D=a**t,b**t
    while abs(a)>=2 and C<=2*H:
        t+=2; C,D=a**t,b**t
    p=profile(G)
    val=eval_profile(p,F(U,B),F(C,D))
    T=val*B**n
    K=[]
    if C>1:
        T*=D**m
        assert T.denominator==1
        T=int(T)
        for j in range(m+1):
            z=(T*pow(D,-(m-j),C))%C
            if 2*z>C: z-=C
            K.append(z); T=(T-z*D**(m-j))//C
    else:
        for j in range(m+1):
            z=(2*T.numerator+T.denominator)//(2*T.denominator)
            K.append(z); T=D*(T-z)
    assert T==0
    out={}
    for j,z in enumerate(K):
        for i in range(n+1):
            d=(z*pow(B,-(n-i),abs(U)))%abs(U)
            assert 0<=d<=2**n
            if d: out[i,j]=d
            assert (z-d*B**(n-i))%U==0
            z=(z-d*B**(n-i))//U
        assert z==0
    assert out==dict(p)


def path_leaf_lift(G,t,s):
    n,E=G; deg=[0]*n
    for u,v in E: deg[u]+=1; deg[v]+=1
    delta=max(deg,default=0); es=[]; k=n
    for u,v in E:
        for _ in range(t):
            es.extend([(u,k),(v,k)]); k+=1
    ell=0
    for v in range(n):
        for _ in range(t*(delta-deg[v])+s):
            es.append((v,k)); k+=1; ell+=1
    return (k,tuple(es)),delta,ell


class QI:
    def __init__(self,a=0,b=0): self.a,self.b=F(a),F(b)
    @staticmethod
    def wrap(z): return z if isinstance(z,QI) else QI(z)
    def __add__(self,z):
        z=self.wrap(z); return QI(self.a+z.a,self.b+z.b)
    __radd__=__add__
    def __neg__(self): return QI(-self.a,-self.b)
    def __sub__(self,z): return self+-self.wrap(z)
    def __rsub__(self,z): return self.wrap(z)+-self
    def __mul__(self,z):
        z=self.wrap(z); return QI(self.a*z.a-self.b*z.b,self.a*z.b+self.b*z.a)
    __rmul__=__mul__
    def __truediv__(self,z):
        z=self.wrap(z); d=z.a*z.a+z.b*z.b
        return self*QI(z.a/d,-z.b/d)
    def __pow__(self,k):
        if k<0: return (QI(1)/self)**(-k)
        ans=QI(1); x=self
        while k:
            if k&1: ans*=x
            x*=x; k//=2
        return ans
    def __eq__(self,z):
        z=self.wrap(z); return (self.a,self.b)==(z.a,z.b)


def main():
    counts=Counter()
    xs=[F(0),F(1),F(-1),F(2),F(3),F(-2),F(1,2),QI(0,1)]
    for n in range(6):
        for G in graphs(n):
            E=G[1]; m=len(E)
            deg=Counter(v for e in E for v in e)
            expected=(-1)**m if all(deg[v]==1 for v in range(n)) else 0
            assert class_eval(G,F(0))==expected
            assert class_eval(G,F(1))==1
            assert class_eval(G,F(-1))==(-F(1))**(m-n)
            counts['exceptional']+=3
            if n<=4:
                for x in xs[1:]:
                    assert class_eval(G,x)==x**(m-n)*component_eval(G,x)
                    counts['component']+=1
                for x in (F(2),F(-2),F(2,3),F(-1,2),F(1,3)):
                    decode_rational(G,x); counts['one_query_decode']+=1
            if n<=3:
                for s in (1,2):
                    for t in (1,2):
                        H=split_lift(G,s,t)
                        for x in xs[1:]:
                            rhs=x**(len(H[1])-n*s)*((x+1)*eval_profile(profile(G),x**s-1,x**t)-x**(t*m+1))
                            assert class_eval(H,x)==rhs
                            counts['split']+=1
                for h in (1,2):
                    H=(n+h,tuple(E)+tuple(combinations(range(n,n+h),2))+tuple((u,v) for u in range(n) for v in range(n,n+h)))
                    for x in xs[1:]:
                        assert class_eval(H,x)*x**(-len(H[1]))==x**(-h-m)*class_eval(G,x)+(x+1)*(1-x**(-h))
                        counts['join']+=1
                x=QI(0,1); W=x-1; C=x; L=(2*x-1)/x; R=(x*x+x-1)*x/((2*x-1)**2)
                for t in (1,2):
                    for s in (0,1):
                        H,d,ell=path_leaf_lift(G,t,s)
                        rhs=C**(t*m+ell)*sum(k*W**i*L**((t*d+s)*(n-i))*R**(t*j) for (i,j),k in profile(G).items())
                        assert eval_profile(profile(H),W,x)==rhs
                        counts['root_of_unity_gadget']+=1
    print(dict(counts))
    print('PASS: all exact finite checks')


if __name__=='__main__': main()
