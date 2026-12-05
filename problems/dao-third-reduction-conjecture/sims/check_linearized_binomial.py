from itertools import product
from collections import defaultdict

def comps(d,n=4):
    if n==1:
        yield (d,);return
    for k in range(d+1):
        for a in comps(d-k,n-1):yield (k,)+a

def add(a,k):return tuple(x+(i==k) for i,x in enumerate(a))
def state_graph(P,Q,A):
    # root 0; X path, Y path, cycle
    X=list(range(1,P));Y=list(range(P,P+Q-1));C=list(range(P+Q-1,P+Q+A-1));s=P+Q+A-1
    rel=[];kills=[]
    for path,var in [(X,0),(Y,1)]:
        prev=0
        for v in path:rel.append((prev,var,v,2));prev=v
        kills.append((prev,var))
    cyc=[0]+C+[0]
    for i,(u,v) in enumerate(zip(cyc,cyc[1:])):rel.append((u,0 if i==0 else 3,v,1 if i==0 else 2))
    return s,rel,kills

def literal(P,Q,A,d):
    s,rels,kills=state_graph(P,Q,A);mon=list(comps(d));ix={v:i for i,v in enumerate(mon)};N=len(mon);dead=N*s;par=list(range(dead+1));rank=[0]*(dead+1)
    def root(x):
        while par[x]!=x:par[x]=par[par[x]];x=par[x]
        return x
    def union(a,b):
        a,b=root(a),root(b)
        if a==b:return
        if rank[a]<rank[b]:a,b=b,a
        par[b]=a
        if rank[a]==rank[b]:rank[a]+=1
    if d:
        for a in comps(d-1):
            v=[ix[add(a,k)] for k in range(4)]
            for i,k,j,l in rels:union(i*N+v[k],j*N+v[l])
            for i,k in kills:union(i*N+v[k],dead)
    rd=root(dead)
    return {a:None if root(i)==rd else root(i) for i,a in enumerate(mon)}

def expected(P,Q,A,v):
    i,j,k,l=v;p=i+j;q=k+l;r=k+A*i
    lo=max(0,(r-q+A-1)//A);hi=min(p,r//A)
    if hi>=P or p-lo>=Q:return None
    return p,q,r

checks=0
for P,Q,A in [(2,2,2),(2,3,3),(3,3,2),(3,4,3),(4,5,3),(4,6,4)]:
    e=A*P+Q-2
    for d in range(e+3):
        got=literal(P,Q,A,d);fwd={};rev={}
        for v,c in got.items():
            z=expected(P,Q,A,v);assert (c is None)==(z is None),(P,Q,A,d,v,c,z)
            if z is not None:
                assert fwd.setdefault(z,c)==c
                assert rev.setdefault(c,z)==z
            checks+=1
    top=(1,Q-1,A*(P-1)-1,A-1)
    zminus=(top[0],top[1],top[2]-1,top[3]);wminus=(top[0],top[1],top[2],top[3]-1)
    assert sum(top)==e and expected(P,Q,A,top) is not None
    assert all(expected(P,Q,A,add(top,k)) is None for k in range(4))
    assert expected(P,Q,A,zminus)!=expected(P,Q,A,wminus)
    for v,k in [(zminus,2),(wminus,3)]:
        assert expected(P,Q,A,add(v,k))==expected(P,Q,A,top)
        assert all(expected(P,Q,A,add(v,l)) is None for l in range(4) if l!=k)
    print('PASS',P,Q,A,'e',e,'states',P+Q+A-1)
for D in range(6,100000):
    from math import isqrt
    m=isqrt(D);r=D-m*m;c=(r+m-1)//m
    t=0
    while t*(t+c)<c*m-r:t+=1
    P=m-t;a=m+t+c-1;Q=D-a*P
    if P<2 or a<2 or Q<P:
        P=m;a=D//P-1;Q=D-a*P
    assert P>=2 and Q>=P and a>=2 and a*P+Q==D
print('PASS',checks,'root monomials and 99994 exact size choices')
