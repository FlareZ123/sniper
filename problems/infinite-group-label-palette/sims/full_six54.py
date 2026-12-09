#!/usr/bin/env python3
"""Construct an unrestricted six-L2 palette; check every literal edge."""
from collections import Counter
from itertools import product
from math import gcd
from random import Random


def S(d):
    return 1, (1 if d%3!=1 and d%5!=4 else 3 if d%3!=2 and d%5!=1 else 5)


def J(d):
    return (3 if d%3!=2 else 5 if d%5 not in (1,2) else 13),5


def A14(d):
    x=d-2
    return x//2+(1 if x%4==0 else -2)


def repairA(d):
    x=d-2
    return 3 if x%3 else 5 if x%5 else x//2+(1 if x%4==0 else 2)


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
    kind=['N']*n;center={};back={}
    for u in D:
        kind[u]='S';quota[u]=S(deg[u])
        gs=[v for v in adj[u] if role(u,v)==1];assert len(gs)==1
        back[u]=gs[0]
        if gs[0] in D:center[u]=gs[0]
    evenU={u for u in U-D if deg[u]%2==0}
    for u in U-D:
        d=deg[u]
        if d%2:kind[u]='O';quota[u]=(2,3 if d%3==1 else 1)
        else:kind[u]='E5';quota[u]=(5,3 if d%3==1 else 13 if d%5==2 else 1)
    if n==3 and len(D)==3:
        assert all(12<=d<=30 for d in deg)
        for u,d in enumerate(deg):kind[u]='T';quota[u]=(1,3 if d%3!=2 else 5)
    else:
        for u in D-center.keys():
            if quota[u][1]!=5 or not directadj[u]&evenU:continue
            d=deg[u];w=back[u]
            assert w not in D and res[u] is None
            if d%30==16:kind[u]='P16';quota[u]=(5,3)
            else:
                assert d%30==14
                if w not in directadj[u]:kind[u]='P14unit';quota[u]=(1,1)
                else:
                    assert kind[w]=='N';kind[u]='P14';quota[u]=(A14(d),1)
        for v,c in center.items():
            assert len(adj[v])==2 and c not in center
            w=next(w for w in adj[v] if w!=c);assert w==back[c] and w not in D
            bc=quota[c][1];d=deg[v]
            if w in U-D and w in directadj[v]:
                assert quota[w][0] in (2,5)
                if bc==1:assert quota[c][0]==1
                quota[v]=(1 if bc!=1 else repairA(d),1);kind[v]='leaf-repair'
            elif bc==1:quota[v]=J(d);kind[v]='J'
    P=[]
    for u,(a,b) in enumerate(quota):
        p=[0]*3;p[bulk[u]],p[(bulk[u]+1)%3],p[(bulk[u]+2)%3]=deg[u]-a-b,a,b
        assert min(p)>=0;P.append(tuple(p))
    stats.update(kind);used3=set()
    for u in sorted(range(n),key=lambda u:u in D):
        a,b=quota[u];f=(bulk[u]+1)%3;g=(bulk[u]+2)%3
        A=list(L2[u][0]);B=list(L2[u][1]);p=res[u]
        if kind[u]=='N':
            if p is not None:A.append(p)
            if deg[u]%2==0:B=poolsB[u]
        elif u in D and a>6:
            assert u in center or kind[u]=='P14'
            assert not (p is not None and p in blockedF)
            A += [p for p in L3[u][1] if p[0] not in used3]
        elif kind[u]=='E5' and b==13:B=poolsB[u]
        for marker,ports,need in [(f,A,a-fixed[u][0]),(g,B,b-fixed[u][1])]:
            assert 0<=need<=len(ports),(u,kind[u],deg[u],a,b,fixed[u],len(A),len(B))
            for i,side in ports[:need]:
                assert ends[i][side]==bulk[u]
                if pieces[i][1] is not None and pieces[i][2]==3:
                    assert i not in used3;used3.add(i)
                    if kind[u]=='P14':stats['P14_extra_L3']+=1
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
    rng=Random(54120721);stats=Counter();edges=graphs=0
    def test(b,es,p):
        nonlocal edges,graphs
        e,s=construct(b,es,p);edges+=e;graphs+=1;stats.update(s);return s
    b=[0,1,2];es=[(0,1),(0,2),(1,2)]
    for ms in product(range(6,12),repeat=3):
        base=[(u,v,2) for (u,v),m in zip(es,ms) for _ in range(m)]
        for ds in product(range(2),repeat=3):
            test(b,es,base+[(u,v,1) for (u,v),d in zip(es,ds) if d])
    # Four deficient predecessor profiles exhaust the old choices {1,3,5}.
    b=[0,1,2,2,2,2];es=[(0,1)]+[(u,v) for v in range(2,6) for u in (0,1)]
    for extra in (0,30,60,90):
        p=[(0,1,2)]*6
        for v,m in enumerate((6,8,13,15),2):
            p += [(0,v,2)]*m+[(1,v,2)]*6+[(0,v,1)]
        p += [(1,2,1),(1,3,1)]+[(1,2,3)]*extra+[(1,None,2)]*6
        s=test(b,es,p);assert s['P14']==s['P16']==s['E5']==1,s
        if extra:assert s['P14_extra_L3']>0,s
    # Modified center with a default J13 leaf; symbolic A14 may be large.
    b=[0,1,2,0];es=[(0,1),(0,2),(1,2),(1,3),(2,3)]
    p=[(0,1,2)]*6+[(0,2,2)]*29+[(1,2,2)]*6+[(1,3,2)]*24+[(2,3,2)]*6
    s=test(b,es,p+[(0,2,1),(1,2,1),(1,3,1),(2,3,1)])
    assert s['P14']==s['J']==s['E5']==1,s
    # Same geometry but backward hub is U; unit center and large adaptive leaf.
    p=[(0,1,2)]*6+[(0,2,2)]*29+[(1,2,2)]*6+[(1,3,2)]*23+[(2,3,2)]*7
    s=test(b,es,p+[(0,2,1),(1,3,1),(2,3,1)])
    assert s['P14unit']==s['leaf-repair']==1 and s['E5']==2,s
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
    print(f'PASS graphs={graphs} literal_edges={edges}')
    print(dict(sorted(stats.items())))


if __name__=='__main__':run()
