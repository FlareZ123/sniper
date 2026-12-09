"""Exact rank polynomial of feasible white sets of a tree (Python 3, networkx for tests)."""
from functools import lru_cache

def add(a,b):
    c=list(a)+[0]*max(0,len(b)-len(a))
    for i,x in enumerate(b): c[i]+=x
    return tuple(c)
def sub(a,b):
    c=list(a)+[0]*max(0,len(b)-len(a))
    for i,x in enumerate(b): c[i]-=x
    assert min(c,default=0)>=0
    while c and not c[-1]: c.pop()
    return tuple(c)
def mul(a,b):
    if not a or not b: return ()
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): c[i+j]+=x*y
    return tuple(c)
def shift(a): return (0,)+a if a else ()
@lru_cache(maxsize=500000)
def abc(t):
    P,Q,R,S=(1,),(1,),(),()
    for child in t:
        A,B,C=abc(child); F=add(A,B)
        P,Q,R,S=mul(P,F),mul(Q,B),add(mul(R,F),mul(P,C)),add(mul(S,B),mul(Q,C))
    return add(P,shift(sub(P,Q))),add(R,shift(sub(R,S))),shift(add(Q,S))
def poly(t): return add(*abc(t)[:2])
def rooted(g,v,p=-1): return tuple(sorted(rooted(g,w,v) for w in g[v] if w!=p))
def brute(g):
    n=len(g);adj=[sum(1<<j for j in g[i]) for i in range(n)];p=[0]*(n+1)
    for w in range(1<<n):
        u=w
        while u:
            old=u
            for i,a in enumerate(adj):
                if not u>>i&1:
                    x=a&u
                    if x and x&(x-1)==0:u^=x
            if old==u:break
        if not u:p[w.bit_count()]+=1
    while not p[-1]:p.pop()
    return tuple(p)
def ulc(p,n):
    return all(p[i]**2*i*(n-i)>=p[i-1]*p[i+1]*(i+1)*(n-i+1) for i in range(1,len(p)-1))
def run(nmax=18,brute_max=11):
    import networkx as nx
    import time
    for n in range(1,nmax+1):
        start=time.monotonic();count=0
        graphs=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        for g in graphs:
            p=poly(rooted(g,0))
            if n<=brute_max:assert p==brute(g),(g.edges,p,brute(g))
            assert ulc(p,n),(n,list(g.edges),p)
            count+=1
        print(n,count,round(time.monotonic()-start,3),flush=True)
if __name__=='__main__':
    import sys
    run(*map(int,sys.argv[1:]))
