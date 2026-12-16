#!/usr/bin/env python3
"""Independent exact subset-DP test, no author script or networkx matching calls."""
from itertools import combinations
from random import Random
from collections import Counter

def data(adj):
    n=len(adj); N=1<<n
    ind=[False]*N; ind[0]=True
    nbr=[0]*N; alpha=[0]*N; mu=[0]*N
    for a in range(1,N):
        x=a&-a;i=x.bit_length()-1;b=a^x
        ind[a]=ind[b] and not(adj[i]&b)
        nbr[a]=nbr[b]|adj[i]
        alpha[a]=alpha[b]
        if ind[a]:alpha[a]=a.bit_count()
        else:alpha[a]=max(alpha[a],1+alpha[b&~adj[i]])
        mu[a]=mu[b]
        c=b&adj[i]
        while c:
            y=c&-c;c^=y
            mu[a]=max(mu[a],1+mu[b^y])
    full=N-1
    if alpha[full]+mu[full]!=n-1:return None
    core=full; diadem=0; d=-n
    for a in range(N):
        if not ind[a]:continue
        if a.bit_count()==alpha[full]:core&=a
        t=a.bit_count()-nbr[a].bit_count()
        if t>d:d=t;diadem=a
        elif t==d:diadem|=a
    s=n-2*mu[full];good=0;exposed=0
    for i in range(n):
        x=1<<i;b=full^x
        if mu[b]==mu[full]:exposed|=x
        if alpha[b]+mu[b]==n-1:good|=x
    assert d in (s-1,s)
    assert good.bit_count()==(s-d)*(n+d-core.bit_count()-diadem.bit_count())
    if d==s:assert not good and exposed&~core==0
    else:
        assert good==full&~(core|nbr[diadem]);assert good
    for a in range(N):
        if not ind[a] or a.bit_count()!=alpha[full]:continue
        h=max((b.bit_count()-nbr[b].bit_count() for b in range(N) if ind[b] and b&a==b),default=0)
        assert h==d, (adj,a,d,s,h)
    single=0
    for i in range(n):
        if exposed>>i&1 and not (adj[i]&exposed):single|=1<<i
    return d,s,good,core,diadem,exposed,single

def graph(n,mask):
    adj=[0]*n
    for j,(u,v) in enumerate(combinations(range(n),2)):
        if mask>>j&1:adj[u]|=1<<v;adj[v]|=1<<u
    return adj

def run():
    hist=Counter();examples={}
    for n in range(1,7):
        for mask in range(1<<(n*(n-1)//2)):
            adj=graph(n,mask);r=data(adj)
            if r is None:continue
            d,s,g,c,D,U,S=r;hist[n,s-d]+=1
            if S&~c:examples.setdefault('noncore singleton', (n,mask,r))
    print('All labelled graphs n<=6:',sorted(hist.items()),flush=True)
    rng=Random(109);hist=Counter()
    for j in range(4000):
        n=7+j%6;p=(j%19+1)/20
        adj=[0]*n
        for u,v in combinations(range(n),2):
            if rng.random()<p:adj[u]|=1<<v;adj[v]|=1<<u
        r=data(adj)
        if r is None:continue
        d,s,g,c,D,U,S=r;hist[n,s-d]+=1
        if S&~c:examples.setdefault('noncore singleton', (n,adj,r))
    print('4000 random labelled graphs n=7..12:',sorted(hist.items()),flush=True)
    print('Structural examples:',examples)
    adj=[0]*9
    for u,v in [(0,1),(0,3),(1,3),(2,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,4)]:adj[u]|=1<<v;adj[v]|=1<<u
    print('Fig 10 G2: d,s,good,core,diadem,exposed,single =',data(adj))
if __name__=='__main__':run()
