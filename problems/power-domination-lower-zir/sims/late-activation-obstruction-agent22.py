#!/usr/bin/env python3
"""Literal exact verifier of genuine saturated late-state obstruction."""
from itertools import combinations
K_EDGES=[(0,1),(0,3),(2,3),(2,7),(3,4),(4,5),(4,8),(5,6),(5,10),(7,8),(7,12),(8,9),(9,10),(10,11),(12,13)]
K_S=[0,2,7,12];K_P=[1,6,11,13]

def graph(n,edges):
    a=[0]*n
    for x,y in edges:a[x]|=1<<y;a[y]|=1<<x
    return a

def close(a,b,inert=0):
    while True:
        old=b;z=b&~inert
        while z:
            w=z&-z;z-=w;v=w.bit_length()-1
            u=a[v]&~b
            if u and not u&(u-1):b|=u
        if old==b:return b

def mask(xs):return sum(1<<x for x in xs)

def pd(a,seeds):
    b=0
    for s in seeds:b|=(1<<s)|a[s]
    return close(a,b)

def build(h):
    assert h>=3 and h%3==0
    E=[];S=[];P=[];groups=[[] for _ in range(2*h)];n=0
    for i in range(h):
        E += [(n+x,n+y) for x,y in K_EDGES];S += [n+x for x in K_S];P += [n+x for x in K_P]
        for p,g in zip(K_P,[3*(i//3)+(i-1)%3,i,h+i,3*(i//3)+(i+1)%3]):groups[g].append(n+p)
        n+=14
    for i in range(h):
        E += [(n,n+1),(n+1,n+2),(n+2,n+3)];S += [n+1,n+2];P += [n,n+3]
        groups[h+i].append(n);groups[h+(i+1)%h].append(n+3);n+=4
    core_n=n;D=[]
    for p in P:
        D.append(n);E += [(p,n),(n,n+1),(n,n+2)];n+=3
    R=[]
    for G in groups:
        assert len(G)==3;R.append(n);E += [(p,n) for p in G];n+=1
    return graph(n,E),S,P,D,R,core_n

def check(h,exact=True):
    a,S,P,D,R,core_n=build(h);n=len(a);full=(1<<n)-1;sm=mask(S);C=(1<<core_n)-1
    assert max(u.bit_count() for u in a)<=3
    assert close(a,sm)==C
    for s in S:assert not (close(a,sm^(1<<s))>>s&1)
    checked=0
    for v in range(n):
        if sm>>v&1:continue
        q=sm|(1<<v)
        assert any(close(a,q^(1<<s))>>s&1 for s in S+[v]),v
        checked+=1
    base=pd(a,D+R[h:]);assert all(base>>r&1 for r in R[h:])
    assert not any(base>>r&1 for r in R[:h])
    ri=mask(R[:h]);effects=[]
    for v in range(n):
        c=close(a,base|a[v]|(1<<v));effects.append((c&ri).bit_count())
    assert max(effects)==1
    print('h',h,'n',n,'k',len(S),'literal maximal extensions',checked,'late state observed',base.bit_count(),'max newly active',max(effects),'PASS')
    if exact:
        options=[v for v in range(n) if v not in D and not any(a[d]>>v&1 and a[v].bit_count()==1 for d in D)]
        pd0=pd(a,D);opts=[(v, a[v]|(1<<v)) for v in options if (a[v]|(1<<v))&~pd0]
        opts=list({m&~pd0:v for v,m in opts}.items())
        for j in range(len(R)+1):
            win=None;count=0
            for c in combinations(opts,j):
                z=pd0
                for m,v in c:z|=m
                count+=1
                if close(a,z)==full:win=[v for m,v in c];break
            print('  extra seeds',j,'tested',count,'witness',win)
            if win is not None:break
        print('  exact gamma_P',len(D)+j,'zir',len(S))
        assert pd(a,D+win)==full

a=graph(14,K_EDGES);pm=mask(K_P);base=close(a,pm|1<<10,pm);ports=[0,5,12]
expected=[1,1,0,1,2,2,2,4,2,2,2,0,4,4]
for v in range(14):
    c=close(a,base|1<<v|a[v],pm)
    assert sum((c>>u&1)<<i for i,u in enumerate(ports))==expected[v]
for s in K_S:
    c=close(a,mask(K_S)^(1<<s),pm)
    good=[p for p in K_P if not c>>p&1 and close(a,c|1<<p,pm)==(1<<14)-1]
    assert good==([1,13] if s==7 else [])
for h in [3,6,9,12]:check(h,exact=(h==3))
for m in [1,2,3,4,8]:
    a,S,P,D,R,c=build(3*m)
    seeds=[14*3*j+t for j in range(m) for t in (0,4)]
    assert pd(a,D+seeds)==(1<<len(a))-1
    print("cluster family",m,"upper",len(D)+2*m,"PASS")
