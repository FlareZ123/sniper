#!/usr/bin/env python3
"""Exact checks: two-terminal path counts and explicit i/B10 witnesses."""
from itertools import combinations
import sympy as sp

q=sp.Symbol('q')

def path_ab(x,l):
    a=((x-1)**l+(x-1)*(-1)**l)//x
    b=((x-1)**l-(-1)**l)//x
    return a,b

def path_dp(x,l):
    dp=[1]+[0]*(x-1)
    for _ in range(l):
        total=sum(dp)
        dp=[total-v for v in dp]
    return dp[0],dp[1]

def series(a,b,x):
    return a[0]*b[0]+(x-1)*a[1]*b[1],a[0]*b[1]+a[1]*b[0]+(x-2)*a[1]*b[1]

def fixed_clique_count(n,edges,x):
    adj=[[] for _ in range(n)]
    for u,v in edges:
        adj[u].append(v);adj[v].append(u)
    colors=list(range(5))+[-1]*(n-5)
    def rec():
        un=[v for v in range(5,n) if colors[v]<0]
        if not un:return 1
        v=max(un,key=lambda v:sum(colors[u]>=0 for u in adj[v]))
        banned={colors[u] for u in adj[v] if colors[u]>=0}
        ans=0
        for c in range(x):
            if c in banned:continue
            colors[v]=c;ans+=rec()
        colors[v]=-1
        return ans
    return rec()

def main():
    checks=0
    for x in range(2,31):
        for l in range(1,21):
            assert path_ab(x,l)==path_dp(x,l)
            if l>=2:
                assert path_ab(x,l)==series(path_ab(x,l-1),(0,1),x)
            checks+=1
    a=q**3-4*q*q+6*q-3
    b=q**3-4*q*q+6*q-4
    assert sp.expand((q-5)*b**5+5*a*b**4-b**4*((q-1)**4+4))==0
    assert sp.rem((q-1)**4+4,q*q+1,q)==0
    assert sp.factor((q-1)**4+4)==(q*q+1)*(q*q-4*q+5)
    for x in range(6,31):
        A,B=path_dp(x,4)
        assert A==a.subs(q,x) and B==b.subs(q,x)
    edges=list(combinations(range(5),2))
    edges += [(5,i) for i in range(1,5)]
    edges += [(5,i) for i in (7,8)]+[(6,i) for i in (7,8)]
    edges += [(6,i) for i in (9,10)]+[(0,i) for i in (9,10)]
    A=(q-1)**4+(q-1)*(q-2)**4
    B=2*(q-1)**2*(q-2)**2+(q-2)**5
    expr=(q-5)*B+A
    assert sp.expand(expr-(q-3)*(q*q-5*q+5)*(q**3-4*q*q+8*q-7))==0
    for x in range(5,9):
        assert fixed_clique_count(11,edges,x)==expr.subs(q,x)
    t,a0=sp.symbols('t a')
    assert sp.expand(t**4+a0-t*(1-a0-2*t*t)-(1+t)*(a0-t+t*t+t**3))==0
    assert (t-t*t-t**3).subs(t,sp.Rational(1,3))==sp.Rational(5,27)
    print(f'{checks} exact path counts; 25 i path counts and exact factorization; 4 direct B10 fixed-clique counts and exact factorization; diamond identity PASS')

if __name__=='__main__':main()
