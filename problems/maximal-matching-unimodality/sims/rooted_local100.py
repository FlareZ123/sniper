"""Exact local pure-state classifier and witnesses, Agent 100."""
from collections import Counter
from itertools import combinations
from fractions import Fraction
from math import factorial

def classify(n,edges):
    adj=[0]*n
    for u,v in edges: adj[u]|=1<<v;adj[v]|=1<<u
    seen=1
    while True:
        more=seen
        for i in range(n):
            if seen>>i&1: more|=adj[i]
        if more==seen: break
        seen=more
    if seen!=(1<<n)-1: return None
    M,U,Q=Counter(),Counter(),Counter()
    def f(avail,unmatched,k,out):
        if not avail:
            if any(unmatched>>i&1 and adj[i]&unmatched for i in range(n)): return
            (Q if out else U if unmatched&1 else M)[k]+=1
            return
        p=avail&-avail;u=p.bit_length()-1;avail^=p
        f(avail,unmatched|p,k,out)
        nbr=adj[u]&avail
        while nbr:
            q=nbr&-nbr;nbr^=q
            f(avail^q,unmatched,k+1,out)
    f((1<<n)-1,0,0,False);f((1<<n)-2,0,0,True)
    t=n//2
    if set(M)!={t} or set(U)-{t-1} or set(Q)!={t-1}:return None
    assert Q[t-1]==M[t]+U[t-1]
    color=[-1]*n;color[0]=0
    for _ in range(n):
        for u,v in edges:
            if color[u]!=-1 and color[v]==-1:color[v]=1-color[u]
            if color[v]!=-1 and color[u]==-1:color[u]=1-color[v]
    return Fraction(U[t-1],M[t]),all(color[u]!=color[v] for u,v in edges)

expected=[({0},{0}),({0,Fraction(1,2),1,2},{0,1}),({0,Fraction(1,4),Fraction(1,2),Fraction(2,3),1,Fraction(3,2),2,3,4},{0,Fraction(1,2),1,2})]
for n,ex in zip((2,4,6),expected):
    es=list(combinations(range(n),2));rat=set();bip=set()
    for mask in range(1<<len(es)):
        e=[x for i,x in enumerate(es) if mask>>i&1]
        r=classify(n,e)
        if r:
            rat.add(r[0])
            if r[1]:bip.add(r[0])
    assert (rat,bip)==ex
    print(n,sorted(rat),sorted(bip))

def witness(ts,a):
    p={(0,0):1}
    for m,u,q in ts:
        nxt=Counter()
        for (c,j),v in p.items():
            nxt[c,j]+=m*v;nxt[c+1,j]+=q*v;nxt[c,j+1]+=u*v
        p=nxt
    return factorial(a)*p[a,2],factorial(a)*p[a,1],sum(factorial(a)//factorial(a-c)*p[c,0] for c in range(a+1))

assert witness([(1,0,1)]*4+[(1,1,2)]*8+[(1,2,3)]*3,11)==(134833202380800,132184004198400,136640613459780)
assert witness([(1,0,1)]*3+[(1,1,2)]*12,11)==(78908807577600,77866500096000,84989725451698)
