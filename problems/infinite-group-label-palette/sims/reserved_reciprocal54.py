#!/usr/bin/env python3
"""Six-path adaptive reciprocal construction; stdlib only.
A piece (u,v,L) is direct, a physical path, or a pendant if v=None.
The root triangle is 0,1,2; subsequent hub indices are insertion order.
"""
from collections import Counter
from itertools import product
from math import gcd
from random import Random


def quotas(kind, d):
    if kind == 0:
        return 7, 11 if d % 2 == 0 else 4 if d % 3 == 2 else 6
    assert d % 2 == 0
    if kind == 1:
        if d % 3 != 1 and d % 5 != 4:
            return 1, 1
        if d % 3 != 2 and d % 5 != 1:
            return 1, 3
        return 1, 5
    if kind == 2:
        return (3 if d % 3 != 2 else 5 if d % 5 not in (1, 2) else 13), 5
    assert kind == 3 and 12 <= d <= 30
    return 1, 3 if d % 3 != 2 else 5


def profile(b, d, kind):
    a,c=quotas(kind,d)
    out=[0]*3
    out[b],out[(b+1)%3],out[(b+2)%3]=d-a-c,a,c
    assert min(out)>=0
    return tuple(out)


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
                if z!=x and (i<L-1 or primitive(Q,pair(y,z))):
                    nxt[y,z]=(x,y)
        assert nxt,(P,Q,L,a,b)
        levels.append(nxt)
    state=next(iter(levels[-1])); rev=[state[1]]
    for level in reversed(levels[1:]):
        state=level[state];rev.append(state[1])
    rev.append(state[0]);return rev[::-1]


def construct(bulk,skeleton,pieces):
    n=len(bulk);deg=[0]*n
    adj=[set() for _ in range(n)]
    for u,v in skeleton:
        assert bulk[u]!=bulk[v]
        adj[u].add(v);adj[v].add(u)
    def role(u,v):return (bulk[v]-bulk[u])%3-1
    L2=[[[],[]] for _ in range(n)];L3=[[[],[]] for _ in range(n)]
    free=[[] for _ in range(n)];fixed=[[0,0] for _ in range(n)]
    ends=[];direct=[]
    counts2=Counter()
    for i,(u,v,L) in enumerate(pieces):
        assert L>=1 and (u!=v or L>=4)
        deg[u]+=1
        if v is not None:deg[v]+=1
        ends.append([bulk[u],None if v is None else bulk[v]])
        if v is None:free[u].append((i,0))
        elif L==1:
            assert v in adj[u];direct.append((i,u,v))
        elif L in (2,3):
            assert v in adj[u]
            pool=L2 if L==2 else L3
            pool[u][role(u,v)].append((i,0));pool[v][role(v,u)].append((i,1))
            if L==2:counts2[tuple(sorted((u,v)))]+=1
        else:
            assert u==v or v in adj[u]
            free[u].append((i,0));free[v].append((i,1))
    assert all(counts2[tuple(sorted(e))]>=6 for e in skeleton)
    stats=Counter()
    for i,u,v in direct:
        # Default earlier bulk. If forward reserve is exactly six, use
        # the other bulk on the unique forward direct edge instead.
        z,w=(u,v) if role(u,v)==0 else (v,u)
        if len(L2[z][0])==6:
            color=bulk[w];stats['direct_A']+=1
        else:color=bulk[min(u,v)]
        ends[i]=[color,color]
        for x,y in [(u,v),(v,u)]:
            if color!=bulk[x]:fixed[x][role(x,y)]+=1
    assert all(max(f)<=1 for f in fixed)
    # Pre-reserve at most one A port per hub. L3 reservations are unique
    # because only one endpoint sees its neighbor as backward (g).
    res=[None]*n;blocked3=set();blockedF=set()
    for u in range(n):
        assert len(L2[u][0])>=6 and len(L2[u][1])>=6
        if len(L2[u][0])+fixed[u][0]>=7:continue
        assert len(L2[u][0])==6 and fixed[u][0]==0
        if L3[u][1]:
            p=L3[u][1][0];assert p[0] not in blocked3
            blocked3.add(p[0]);res[u]=p;stats['reserve_L3']+=1
        else:
            cand=[p for p in free[u] if pieces[p[0]][2]>=2 or deg[u]%2==0]
            if not cand:raise ValueError(('missing A reserve',u,deg[u]))
            p=cand[0];assert p not in blockedF
            blockedF.add(p);res[u]=p;stats['reserve_flexible']+=1
    poolsB=[L2[u][1]+[p for p in L3[u][0] if p[0] not in blocked3]+
            [p for p in free[u] if p not in blockedF] for u in range(n)]
    D={u for u in range(n) if deg[u]%2==0 and len(poolsB[u])<11}
    kind=[int(u in D) for u in range(n)];center={}
    for u in D:
        gs=[v for v in adj[u] if role(u,v)==1];assert len(gs)==1
        if gs[0] in D:center[u]=gs[0]
    if n==3 and len(D)==3:
        kind=[3]*3;stats[f'triangle_degree_{max(deg)}']+=1
    else:
        for u,v in center.items():
            assert len(adj[u])==2 and v not in center
            other=next(w for w in adj[u] if w!=v);assert other not in D
            if quotas(1,deg[v])[1]==1:kind[u]=2
    P=[profile(b,d,k) for b,d,k in zip(bulk,deg,kind)]
    stats.update(kind);used3=set()
    for u in range(n):
        a,b=quotas(kind[u],deg[u]);f=(bulk[u]+1)%3;g=(bulk[u]+2)%3
        A=list(L2[u][0]);B=list(L2[u][1]);p=res[u]
        if kind[u]==0:
            if p is not None:A.append(p)
            if deg[u]%2==0:B=poolsB[u]
        elif kind[u]==2:
            A+=L3[u][1]
            if p is not None and p in blockedF:A.append(p)
            if a==13:stats['repair13']+=1
        for marker,ports,need in [(f,A,a-fixed[u][0]),(g,B,b-fixed[u][1])]:
            assert 0<=need<=len(ports),(u,kind[u],deg[u],a,b,fixed[u],len(A),len(B))
            for i,side in ports[:need]:
                assert ends[i][side]==bulk[u]
                if pieces[i][1] is not None and pieces[i][2]==3:
                    assert i not in used3
                    used3.add(i)
                    if marker==f:stats['selected_A3']+=1
                if (i,side) in blockedF and kind[u]==2:stats['repair_F']+=1
                ends[i][side]=marker
    edges=[];nextv=n
    for (u,v,L),(a,b) in zip(pieces,ends):
        if L==1:
            if v is None:v=nextv;nextv+=1
            edges.append((u,v,a));continue
        if v is None:
            word=[a,next(x for x in range(3) if primitive(P[u],pair(a,x))) ]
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
    rng=Random(54120706);stats=Counter();edges=graphs=0
    def test(b,es,p):
        nonlocal edges,graphs
        e,s=construct(b,es,p);edges+=e;graphs+=1;stats.update(s);return s
    b=[0,1,2];es=[(0,1),(0,2),(1,2)]
    # Root multiplicities, every direct mask; one L3 each edge, and pure L2
    # with all direct edges.
    for ms in product(range(6,12),repeat=3):
        base=[(u,v,2) for (u,v),m in zip(es,ms) for _ in range(m)]
        for ds in product(range(2),repeat=3):
            test(b,es,base+[(u,v,3) for u,v in es]+[(u,v,1) for (u,v),d in zip(es,ds) if d])
        test(b,es,base+[(u,v,1) for u,v in es])
    # Same six-reserve theorem with arbitrary mixed long, direct, and pendant pieces.
    for j in range(1200):
        n=rng.randrange(3,60) if j<1175 else rng.randrange(200,1001)
        b,es=twotree(n,rng);p=[]
        mode=j%4
        for u,v in es:
            p += [(u,v,2)]*rng.choice([6,6,6,7,8,9,10,11,15,30])
            if mode==0 or rng.randrange(2):p.append((u,v,1))
            if mode==1 or (mode!=0 and rng.randrange(3)==0):p += [(u,v,3)]*rng.randrange(1,5)
            if rng.randrange(4)==0:p.append((u,v,rng.randrange(4,12)))
        # Mode 2/3: fill any missing reservation by an independent long arm.
        for u in range(n):
            if rng.randrange(3)==0:p.append((u,None,rng.randrange(1,9)))
            if rng.randrange(5)==0:p.append((u,u,rng.randrange(4,12)))
        if mode>=2:
            lf=[0]*n;df=[False]*n;tg=[False]*n;flex=[False]*n
            for u,v,L in p:
                if v is None:
                    if L>=2:flex[u]=True
                elif L>=4:flex[u]=flex[v]=True
                else:
                    for x,y in [(u,v),(v,u)]:
                        if b[y]==(b[x]+1)%3:
                            if L==2:lf[x]+=1
                            if L==1:df[x]=True
                        elif L==3:tg[x]=True
            for u in range(n):
                if lf[u]==6 and not df[u] and not tg[u] and not flex[u]:p.append((u,None,2))
        test(b,es,p)
    assert all(stats[k] for k in range(4)),stats
    assert stats['reserve_L3'] and stats['reserve_flexible'] and stats['direct_A']
    print(f'PASS graphs={graphs} literal_edges={edges} kinds={[stats[k] for k in range(4)]}')
    print('reservation and repair stats',dict(sorted((str(k),v) for k,v in stats.items() if not isinstance(k,int))))


if __name__=='__main__':run()
