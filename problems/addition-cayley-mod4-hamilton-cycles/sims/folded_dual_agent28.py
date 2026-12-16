"""Independent diagnostic for folded-dual parity theorem (Agent28).
No external dependencies. Analytic proof in im-results/folded-dual-review-a-agent28.md.
"""
from collections import Counter
from math import gcd
from itertools import combinations, permutations

def fold(n,x):
    return min(x%n, -x%n)

def dual(n,steps):
    D=Counter()
    for tag,d in enumerate(steps):
        seen=set()
        for x in range(n):
            y=(x+d)%n
            e=tuple(sorted((x,y)))
            inv=tuple(sorted((-x%n,-y%n)))
            if e in seen:continue
            seen.update((e,inv))
            u,v=sorted((fold(n,x),fold(n,y)))
            if u!=v:D[u,v]+=1
    return D

def check_faces(n,b):
    center=(b-1)*pow(2,-1,n)%n
    F={}; darts={}
    for u in range(n//2+1):
        x=(center+u)%n; v=x; face=[]
        for s in [0,1,b]*(1 if u==0 else 2):
            w=(s-v)%n
            if v!=w:
                assert (v,w) not in darts
                darts[v,w]=u;face.append(v)
            v=w
        assert v==x
        F[u]=face
    E={(u,(s-u)%n) for u in range(n) for s in [0,1,b] if u!=(s-u)%n}
    assert darts.keys()==E
    D=Counter(tuple(sorted((darts[u,v],darts[v,u]))) for u,v in E if u<v)
    assert D==dual(n,[1,b-1,b])
    return F,D

def parity_factor(n,b):
    m=n//2
    F,D=check_faces(n,b)
    M=Counter({(u,v):k for (u,v),k in D.items() if (u-v)%2==0})
    Q=Counter({(u,v):k for (u,v),k in dual(n+1,[b]).items() if v<=m})
    assert M==Q
    assert sum(M.values())==m-1
    fac=set()
    for u in range(0,m+1,2):
        w=F[u]
        for i,v in enumerate(w):
            e=tuple(sorted((v,w[(i+1)%len(w)])))
            fac.symmetric_difference_update([e])
    adj=[[] for _ in range(n)]
    for u,v in fac:adj[u].append(v);adj[v].append(u)
    assert len(fac)==n and all(len(a)==2 for a in adj)
    seen=set(); k=0
    for u in range(n):
        if u in seen:continue
        k+=1;todo=[u];seen.add(u)
        while todo:
            for v in adj[todo.pop()]:
                if v not in seen:seen.add(v);todo.append(v)
    assert k==gcd(n+1,b)//2

def orbit(n,b):
    return sorted({(z-x)*pow((y-x)%n,-1,n)%n for x,y,z in permutations((0,1,b)) if gcd(y-x,n)==1})

def matching_census():
    n=21;S=(0,1,5); roots={s*pow(2,-1,n)%n for s in S}
    E={tuple(sorted((x,(s-x)%n))) for x in range(n) for s in S if x!=(s-x)%n}
    def match(U):
        if not U:yield frozenset();return
        x=min(U)
        for y in U-{x}:
            e=(x,y)
            if e in E:
                for t in match(U-{x,y}):yield t|{e}
    ms=list(match(set(range(n))-roots));assert len(ms)==8
    for M in ms:
        adj=[[] for i in range(n)]
        for u,v in E-M:adj[u].append(v);adj[v].append(u)
        assert all(len(a)==2 for a in adj)
        seen={0};todo=[0]
        while todo:
            for v in adj[todo.pop()]:
                if v not in seen:seen.add(v);todo.append(v)
        assert len(seen)<n
    F,D=check_faces(n,5)
    assert sorted(map(len,F.values()))==[3]+[5]*3+[6]*7
    assert {u for u,f in F.items() if len(f)==5}=={2,8,10}
    assert {e for e,k in D.items() if k==2}=={(2,3),(6,10),(8,9)}
    for T in [(0,1,4,5),(1,2,6),(4,5,9),(3,4,8),(1,5,6),(1,3,4),(5,9,10)]:
        assert all(e in D for e in combinations(T,2))

if __name__=='__main__':
    matching_census()
    count=0
    for n in range(5,302,4):
        for b in range(2,n,2):
            parity_factor(n,b);count+=1
    print('PASS independent 8-matchings, exact dual triangles/digons and',count,'parity 2-factors')
    for n in (5,9,13,17,21):
        orbits=[o for b in range(2,n) if b==(o:=orbit(n,b))[0]]
        bad=[o for o in orbits if not any(x%2==0 and gcd(n+1,x)==2 for x in o)]
        assert bad==([] if n<21 else [[5,17],[7,15],[9,13]])
    for b,w in [(7,[0,1,20,2,5,17,11,10,18,4,3,19,9,12,16,6,15,13,8,14,7]),(9,[0,1,20,2,7,15,6,16,14,8,13,17,5,4,18,3,19,11,10,12,9])]:
        assert sorted(w)==list(range(21)) and all((v+w[(i+1)%21])%21 in (0,1,b) for i,v in enumerate(w))
    print('PASS affine-orbit minimality and new witnesses')
