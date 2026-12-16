#!/usr/bin/env python3
"""Literal six-L2 construction with optional forward reserves, stdlib only."""
from collections import Counter
from itertools import product
from math import gcd
from random import Random


def S(d):
    return 1, (1 if d%3!=1 and d%5!=4 else 3 if d%3!=2 and d%5!=1 else 5)

def J(d):
    return (3 if d%3!=2 else 5 if d%5 not in (1,2) else 13),5

def repairA(d):
    x=d-2
    return 3 if x%3 else 5 if x%5 else x//2+(1 if x%4==0 else 2)

def new_profile(d,a):
    if a==1:return S(d)
    if a==2:return 2,3 if d%3==1 else 1
    if a==3:return 3,1
    assert a==5
    return 5,3 if d%3==1 else 13 if d%5==2 else 1

def primitive(p,q):
    return gcd(*(a-b for a,b in zip(p,q)))==1

def pair(a,b):
    return tuple(int(i==a)+int(i==b) for i in range(3))

def fill(P,Q,L,a,b):
    if L==2:
        assert primitive(P,pair(a,b)) and primitive(Q,pair(a,b))
        return [a,b]
    levels=[{(a,x):None for x in range(3) if primitive(P,pair(a,x))}]
    for i in range(2,L):
        nxt={}
        for x,y in levels[-1]:
            for z in ([b] if i==L-1 else range(3)):
                if z!=x and (i<L-1 or primitive(Q,pair(y,z))):nxt[y,z]=(x,y)
        assert nxt,(P,Q,L,a,b)
        levels.append(nxt)
    state=next(iter(levels[-1]));rev=[state[1]]
    for level in reversed(levels[1:]):
        state=level[state];rev.append(state[1])
    rev.append(state[0]);return rev[::-1]

def construct(bulk,skeleton,pieces):
    n=len(bulk);deg=[0]*n;adj=[set() for _ in range(n)]
    for u,v in skeleton:
        assert bulk[u]!=bulk[v]
        adj[u].add(v);adj[v].add(u)
    def role(u,v):return (bulk[v]-bulk[u])%3-1
    L2=[[[],[]] for _ in range(n)];L3=[[[],[]] for _ in range(n)]
    free=[[] for _ in range(n)];fixed=[[0,0] for _ in range(n)]
    ends=[];direct=[];counts2=Counter();directadj=[set() for _ in range(n)]
    for i,(u,v,L) in enumerate(pieces):
        assert L>=1 and (u!=v or L>=4)
        deg[u]+=1
        if v is not None:deg[v]+=1
        ends.append([bulk[u],None if v is None else bulk[v]])
        if v is None:free[u].append((i,0))
        elif L==1:
            assert v in adj[u];direct.append((i,u,v));directadj[u].add(v);directadj[v].add(u)
        elif L in (2,3):
            assert v in adj[u];pool=L2 if L==2 else L3
            pool[u][role(u,v)].append((i,0));pool[v][role(v,u)].append((i,1))
            if L==2:counts2[tuple(sorted((u,v)))]+=1
        else:
            assert u==v or v in adj[u]
            free[u].append((i,0));free[v].append((i,1))
    assert all(counts2[tuple(sorted(e))]>=6 for e in skeleton)
    stats=Counter()
    for i,u,v in direct:
        z,w=(u,v) if role(u,v)==0 else (v,u)
        color=bulk[w] if len(L2[z][0])==6 else bulk[min(u,v)]
        ends[i]=[color,color]
        for x,y in [(u,v),(v,u)]:
            if color!=bulk[x]:fixed[x][role(x,y)]+=1
    assert all(max(f)<=1 for f in fixed)
    res=[None]*n;blocked3=set();blockedF=set();U=set()
    for u in range(n):
        assert min(map(len,L2[u]))>=6
        if len(L2[u][0])+fixed[u][0]>=7:continue
        assert len(L2[u][0])==6 and fixed[u][0]==0
        if L3[u][1]:
            p=L3[u][1][0];assert p[0] not in blocked3
            blocked3.add(p[0]);res[u]=p
        else:
            cand=[p for p in free[u] if pieces[p[0]][2]>=2 or deg[u]%2==0]
            if not cand:
                U.add(u);assert all(role(u,v)==1 for v in directadj[u]);continue
            p=cand[0];assert p not in blockedF
            blockedF.add(p);res[u]=p
    poolsB=[L2[u][1]+[p for p in L3[u][0] if p[0] not in blocked3]+[p for p in free[u] if p not in blockedF] for u in range(n)]
    D={u for u in range(n) if deg[u]%2==0 and len(poolsB[u])<11}
    quota=[(7,11 if d%2==0 else 4 if d%3==2 else 6) for d in deg]
    kind=['N']*n;center={}
    for u in D:
        kind[u]='S';quota[u]=S(deg[u])
        gs=[v for v in adj[u] if role(u,v)==1];assert len(gs)==1
        if gs[0] in D:center[u]=gs[0]
    if n==3 and len(D)==3:
        assert all(12<=d<=30 for d in deg)
        for u,d in enumerate(deg):kind[u]='T';quota[u]=(1,3 if d%3!=2 else 5)
    else:
        for u,c in center.items():
            assert len(adj[u])==2 and c not in center
            w=next(w for w in adj[u] if w!=c);assert w not in D
            if S(deg[c])[1]==1:kind[u]='J';quota[u]=J(deg[u])
    for u in sorted(U-D):
        d=deg[u]
        if d%2:a=2
        else:
            bad={S(deg[v])[1] for v in directadj[u] if v in D and v not in center}
            choices=[a for a in (1,3,5) if a not in bad and (a!=3 or d%3!=2)]
            if not choices:raise ValueError(('mixed nonleaf S predecessors',u,d,bad))
            a=choices[0]
        kind[u]=f'U{a}';quota[u]=new_profile(d,a)
        if quota[u][1]==13:stats['B13']+=1
    if n!=3 or len(D)!=3:
        for v,c in center.items():
            w=next(w for w in adj[v] if w!=c)
            if w not in U-D or w not in directadj[v]:continue
            a=quota[w][0];bc=S(deg[c])[1];d=deg[v]
            if a!=1:
                quota[v]=(1 if bc!=1 else repairA(d),1)
            elif bc==1:
                quota[v]=J(d)
            elif (d-2)%3:
                quota[v]=(1,3)
            elif (d-2)%5:
                quota[v]=(1,5)
            else:
                quota[v]=(13,5)
            kind[v]='leaf-repair';stats['large_leaf_repair']+=quota[v][0]>6
    P=[]
    for u,(a,b) in enumerate(quota):
        p=[0]*3;p[bulk[u]],p[(bulk[u]+1)%3],p[(bulk[u]+2)%3]=deg[u]-a-b,a,b
        assert min(p)>=0;P.append(tuple(p))
    stats.update(kind);used3=set()
    stats['unreservable_deficient']+=len(U&D)
    for u,(a,b) in enumerate(quota):
        f=(bulk[u]+1)%3;g=(bulk[u]+2)%3
        A=list(L2[u][0]);B=list(L2[u][1]);p=res[u]
        if kind[u]=='N':
            if p is not None:A.append(p)
            if deg[u]%2==0:B=poolsB[u]
        elif u in D and a>6:
            assert u in center and not (p is not None and p in blockedF)
            A+=L3[u][1]
        elif kind[u]=='U5' and b==13:B=poolsB[u]
        for marker,ports,need in [(f,A,a-fixed[u][0]),(g,B,b-fixed[u][1])]:
            assert 0<=need<=len(ports),(u,kind[u],deg[u],a,b,fixed[u],len(A),len(B))
            for i,side in ports[:need]:
                assert ends[i][side]==bulk[u]
                if pieces[i][1] is not None and pieces[i][2]==3:
                    assert i not in used3;used3.add(i)
                ends[i][side]=marker
    edges=[];nextv=n
    for (u,v,L),(a,b) in zip(pieces,ends):
        if L==1:
            if v is None:v=nextv;nextv+=1
            edges.append((u,v,a));continue
        if v is None:
            word=[a,next(x for x in range(3) if primitive(P[u],pair(a,x)))]
            while len(word)<L:word.append((word[-2]+1)%3)
            v=nextv;nextv+=1
        else:word=fill(P[u],P[v],L,a,b)
        path=[u]+list(range(nextv,nextv+L-1))+[v];nextv+=L-1
        edges.extend(zip(path,path[1:],word))
    assert len({tuple(sorted((u,v))) for u,v,c in edges})==len(edges)
    assert all(u!=v for u,v,c in edges)
    count=[[0]*3 for _ in range(nextv)]
    for u,v,c in edges:count[u][c]+=1;count[v][c]+=1
    assert list(map(tuple,count[:n]))==P
    assert all(primitive(count[u],count[v]) for u,v,c in edges)
    return len(edges),stats

def twotree(n,rng):
    bulk=[0,1,2];es=[(0,1),(0,2),(1,2)]
    for u in range(3,n):
        v,w=rng.choice(es);bulk.append(3-bulk[v]-bulk[w]);es.extend([(v,u),(w,u)])
    return bulk,es

def run():
    rng=Random(54120720);stats=Counter();edges=graphs=skipped=0
    def test(b,es,p,strict=False):
        nonlocal edges,graphs,skipped
        try:e,s=construct(b,es,p)
        except ValueError:
            assert not strict;skipped+=1;return
        edges+=e;graphs+=1;stats.update(s);return s
    b=[0,1,2];es=[(0,1),(0,2),(1,2)]
    for ms in product(range(6,12),repeat=3):
        base=[(u,v,2) for (u,v),m in zip(es,ms) for _ in range(m)]
        for ds in product(range(2),repeat=3):
            test(b,es,base+[(u,v,1) for (u,v),d in zip(es,ds) if d],True)
    # Odd unreservable U, d_v=32 symbolic repair, d_center=18.
    p=[(u,v,2) for (u,v),m in zip(es,[9,6,21]) for _ in range(m)]
    s=test(b,es,p+[(0,1,1),(1,2,1)]+[(0,None,1)]*2+[(2,None,1)],True)
    assert s['large_leaf_repair']==1 and s['U2']==1,s
    # Even unreservable U degree 32, isolated S predecessor B=1, E5 B=13.
    p=[(u,v,2) for (u,v),m in zip(es,[6,6,25]) for _ in range(m)]
    s=test(b,es,p+[(1,2,1)]+[(0,None,2)]*5,True)
    assert s['U5']==1 and s['B13']==1,s
    for j in range(1500):
        n=rng.randrange(3,60) if j<1480 else rng.randrange(200,1001)
        b,es=twotree(n,rng);p=[]
        for u,v in es:
            p += [(u,v,2)]*rng.choice([6,6,6,6,7,8,9,10,11,15,30])
            if rng.randrange(2):p.append((u,v,1))
            if rng.randrange(4)==0:p += [(u,v,3)]*rng.randrange(1,5)
            if rng.randrange(5)==0:p.append((u,v,rng.randrange(4,12)))
        for u in range(n):
            if rng.randrange(3)==0:p.append((u,None,rng.randrange(1,9)))
            if rng.randrange(5)==0:p.append((u,u,rng.randrange(4,12)))
        test(b,es,p)
    print(f'PASS graphs={graphs} literal_edges={edges} unsupported={skipped}')
    print(dict(sorted(stats.items())))
if __name__=='__main__':run()
