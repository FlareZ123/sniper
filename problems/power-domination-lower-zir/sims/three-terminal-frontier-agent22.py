#!/usr/bin/env python3
# Reproducible literal diagnostics for local last-contact lemma.
import random

def close(adj, initial, inert=0):
    n=len(adj); seen=initial
    while True:
        prev=seen
        for v in range(n):
            if seen>>v&1 and not (inert>>v&1):
                w=adj[v]&~seen
                if w and not w&(w-1): seen|=w
        if prev==seen:return seen

def build(n, edges):
    a=[0]*n
    for u,v in edges:a[u]|=1<<v;a[v]|=1<<u
    return a

def check_local(n,edges,S,P):
    a=build(n,edges); full=(1<<n)-1; sm=sum(1<<s for s in S); pm=sum(1<<p for p in P)
    if close(a,sm,pm)!=full:return 0,0,0
    if any(a[p].bit_count()!=1 for p in P):return 0,0,0
    port=[a[p].bit_length()-1 for p in P]
    if any(pm>>v&1 for v in port):return 0,0,0
    good=set()
    for s in S:
        b=close(a,sm^(1<<s),pm)
        for p in P:
            if not (b>>p&1) and close(a,b|(1<<p),pm)==full:good.add(p)
    pair=False
    for v in range(n):
        b=close(a,pm|a[v]|(1<<v),pm)
        if sum((b>>u)&1 for u in port)>=2:pair=True;break
    if not pair:assert len(P)-len(good)>=2,(n,edges,S,P,good)
    return 1,not pair,len(good)

rng=random.Random(741155); tested=no_pair=good_total=0
for k in range(2,7):
    for _ in range(20000):
        E=[];S=[];P=[];n=0
        for i in range(k):
            L=rng.randrange(1,7);S.append(n);P.append(n+L-1)
            E.extend((u,u+1) for u in range(n,n+L-1));n+=L
        a=build(n,E)
        for _ in range(2*n):
            u,v=rng.sample(range(n),2)
            if a[u]>>v&1 or a[u].bit_count()>=(1 if u in P else 3) or a[v].bit_count()>=(1 if v in P else 3):continue
            E.append((u,v));a[u]|=1<<v;a[v]|=1<<u
        seen=1
        while True:
            q=seen
            for u in range(n):
                if seen>>u&1:q|=a[u]
            if q==seen:break
            seen=q
        if seen!=(1<<n)-1:continue
        t,b,g=check_local(n,E,S,P);tested+=t;no_pair+=b;good_total+=g
print('local valid connected path-cover models',tested,'no-two-group models',no_pair,'exchange-good ports',good_total,'PASS')

# Explicit late-state counterexample to individual terminal redundancy
# as a replacement for genuine maximality witnesses.
S=[0,6,9,11,15,21,25,27];P=[5,8,10,14,20,24,26,28];groups=[1,0,1,0,2,2,3,3]
E=[(0,1),(1,2),(2,3),(3,4),(4,5),(6,7),(7,8),(9,10),(11,12),(12,13),(13,14),(15,16),(16,17),(17,18),(18,19),(19,20),(21,22),(22,23),(23,24),(25,26),(27,28),(17,6),(11,0),(18,9),(27,0),(21,6),(25,4),(2,22)]
a=build(29,E);sm=sum(1<<s for s in S);pm=sum(1<<p for p in P);full=(1<<29)-1;port=[a[p].bit_length()-1 for p in P]
assert close(a,sm,pm)==full
for j in range(len(P)):
    init=pm|sum(1<<v for i,v in enumerate(port) if i!=j)
    assert close(a,init,pm)==full

def group_close(b,gs):
    while True:
        old=b,gs
        for i,v in enumerate(port):
            if b>>v&1:gs|=1<<groups[i]
        for i,v in enumerate(port):
            if gs>>groups[i]&1:b|=1<<v
        b=close(a,b,pm)
        if old==(b,gs):return b,gs
b,g=group_close(pm,3);assert g==3
assert all((group_close(b|a[v]|(1<<v),g)[1]&~g).bit_count()<=1 for v in range(29))
assert all((group_close(b,g|(1<<i))[1]&~g).bit_count()<=1 for i in [2,3])
witness=set()
for s in S:
    b=close(a,sm^(1<<s),pm)
    for j,p in enumerate(P):
        if b>>p&1 or close(a,b|(1<<p),pm)!=full:continue
        mate=next(i for i in range(len(P)) if i!=j and groups[i]==groups[j])
        if b>>P[mate]&1 and b>>port[mate]&1:witness.add(mate)
assert len(witness)<len(P)
print('weak-redundancy obstruction: 8/8 individually redundant; genuine witnesses',len(witness),'/8; active state groups 0,1, no single seed activates both remaining groups; PASS')
