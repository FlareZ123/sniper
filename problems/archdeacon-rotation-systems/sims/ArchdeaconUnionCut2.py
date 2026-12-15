#!/usr/bin/env python3
"""Exact regression of the neighborhood-union bound and star repair.

Exhausts small labelled graphs; additionally checks large uniform blowups of
cut-minimal graphs. Uniform independent-block blowups are cut-minimal because
the signed cut slack is separately concave in the number selected per block.
"""
from itertools import combinations
from random import Random


def verify(g, minimal):
    n = len(g)
    pairs = list(combinations(range(n), 2))
    edges = [(x,y) for x,y in pairs if y in g[x]]
    m = len(edges)
    d = list(map(len,g))
    c = {(x,y): len(g[x]&g[y]) for x,y in pairs}
    def slack(s):
        return len(s)*(n-len(s))-2*sum(len(g[x]-s) for x in s)
    q = [slack(s) for s in g]
    Q = sum(q)
    D = sum(x*x for x in d)
    D3 = sum(x*x*x for x in d)
    b = w = t = a1 = iso = diamond = k4 = 0
    for x,y,z in combinations(range(n),3):
        k = (y in g[x])+(z in g[x])+(z in g[y])
        b += k%2; w += k==2; t += k==3
        if k==3:
            for r in range(n):
                if r in (x,y,z): continue
                a = (r in g[x])+(r in g[y])+(r in g[z])
                a1 += a==1; iso += a==0; k4 += a==3
    assert k4%4==0
    k4 //= 4
    for x,y in edges:
        I = g[x]&g[y]
        diamond += sum(v not in g[u] for u,v in combinations(I,2))
    assert D==2*m+2*w+6*t
    assert n*m==b+2*w+2*t+2*m
    assert Q==3*b-n*m
    assert sum(c[e] for e in edges)==3*t
    ce2=sum(c[e]**2 for e in edges)
    cn2=sum(c[e]**2 for e in pairs if e[1] not in g[e[0]])
    assert ce2==3*t+2*diamond+12*k4
    tr4=D+2*(ce2+cn2)
    P=sum(d[x]*d[y] for x,y in edges)
    ecross=extra=0
    for x,y in edges:
        S,T=g[x],g[y]; A=S-T; B=T-S; I=S&T
        cross=sum(len(g[u]&B) for u in A)
        z=sum(len(g[u]&T) for u in S)
        assert 4*cross==2*len(A)*len(B)-q[x]-q[y]+slack(S|T)+slack(I)
        e=sum(len(g[u]&(S|T)) for u in I)
        assert z==cross+e
        ecross+=z; extra+=e
    assert 2*ecross==tr4
    dt=sum(c[x,y]*(d[x]+d[y]) for x,y in edges)
    assert dt%2==0 and extra==dt//2-a1
    assert dt+2*a1==4*n*t-4*iso+8*k4
    diff=sum((d[x]-d[y])**2 for x,y in edges)
    R=sum(c[x,y]*(d[x]+d[y]-2-2*c[x,y]) for x,y in edges)
    Jnum=2*n*w-diff-4*cn2+2*R  # 2*n*J
    assert Jnum==2*n*w-diff-2*tr4+2*D+2*(dt-6*t)
    assert D3==diff+2*P
    if not minimal: return False
    assert min(q,default=0)>=0 and 2*max(d,default=0)<=n-1
    assert w+t+m<=b
    assert 2*tr4>=2*P+2*ce2-sum(x*y for x,y in zip(d,q))-4*a1
    assert Jnum<=2*n*w-D3+2*D+sum(x*y for x,y in zip(d,q))+2*((4*n-9)*t-2*diamond-4*k4-4*iso)
    if not m:
        assert b==0 and Jnum==0
        return False
    assert b>0 and 2*m*D3>=D*D and m*ce2>=9*t*t
    assert 2*m*Jnum<=4*n*m*(w+m+4*t)+n*m*Q-D*D-12*t*t
    assert 7*w<=6*b or 7*Jnum<=12*n*b
    if not t: assert 3*Jnum<=4*n*b
    # A concrete proper 3-coloring, if found, gives a separate exact bound.
    color=[-1]*n
    def paint(i):
        if i==n: return True
        for a in range(3):
            if all(color[j]!=a for j in g[i] if j<i):
                color[i]=a
                if paint(i+1):return True
        color[i]=-1
        return False
    if n<=12 and paint(0):
        crosspaths=0
        for v in range(n):
            crosspaths+=sum(color[x]!=color[y] and y not in g[x] for x,y in combinations(g[v],2))
        assert 2*crosspaths<=w+m-3*t<=b
    return 7*w>6*b


def graph(n,mask,pairs):
    g=[set() for _ in range(n)]
    for i,(x,y) in enumerate(pairs):
        if (mask>>i)&1:g[x].add(y);g[y].add(x)
    return g


def cuts(n,pairs):
    return [(sum(1<<j for j,(x,y) in enumerate(pairs) if (s>>x^s>>y)&1),s.bit_count()*(n-s.bit_count())) for s in range(1,1<<(n-1))]


def ismin(mask,cs):
    return all(2*(mask&cut).bit_count()<=size for cut,size in cs)


def blowup(g,k):
    return [{j*k+r for j in g[i] for r in range(k)} for i in range(len(g)) for _ in range(k)]


if __name__=='__main__':
    rng=Random(20261215); large=[]; count=0; active=0
    for n in range(3,7):
        p=list(combinations(range(n),2));cs=cuts(n,p)
        mincount=0
        for mask in range(1<<len(p)):
            mi=ismin(mask,cs)
            if mi:
                g=graph(n,mask,p);verify(g,True);mincount+=1
                if rng.randrange(200)==0:large.append(blowup(g,9))
        count+=mincount
        print('all cut-minimal',n,mincount,'PASS',flush=True)
    for n in (7,8,9,10,11,12):
        p=list(combinations(range(n),2));cs=cuts(n,p)
        for k in range(24):
            mask=sum((rng.randrange(100)<(10+2*k))<<j for j in range(len(p)))
            mask=min((mask,*(mask^cut for cut,_ in cs)),key=int.bit_count)
            assert ismin(mask,cs)
            verify(graph(n,mask,p),True)
        print('exact switch minima',n,24,'PASS',flush=True)
    large += [blowup([{1},{0},set()],12),blowup([{1,4},{0,2},{1,3},{2,4},{0,3},set()],8)]
    for g in large:active+=verify(g,True)
    assert active>=2
    print('PASS:',count,'small cut-minimal graphs;',len(large),'large blowups;',active,'active improved-bound cases')
