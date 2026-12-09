"""Exact certificate for A94's 3-rail asymptotically tight fort family."""
from itertools import product
DIRECT=((0,1),(4,2),(5,4),(6,4),(9,4),(10,9),(11,4),(11,9),(12,11))
RAILS=((1,3),(0,4),(3,5),(2,6),(5,7),(6,8),(7,9),(8,10),(10,11),(4,12))
PATTERNS=((3396,936),(4113,607),(682,343))
CORE=(4,5,6,9,10,11)
CORE_DIRECT=((4,5),(4,6),(4,9),(9,10),(4,11),(9,11))
CORE_PATH=((4,5,0),(4,6,0),(5,9,0),(6,10,0),(10,11,1),(4,11,0))

def graph(m):
    n=13;edges=list(DIRECT);chains=[]
    for u,v in RAILS:
        p=[u]+list(range(n,n+2*m))+[v];n+=2*m;chains.append(p)
        edges+=list(zip(p,p[1:]))
    a=[set() for _ in range(n)]
    for u,v in edges:a[u].add(v);a[v].add(u)
    return a,chains

def verify(m):
    a,chains=graph(m);n=len(a);blue={0,1,2}
    for p in chains:
        for u,v in zip(p,p[1:]):
            assert u in blue and a[u]-blue=={v}
            blue.add(v)
    assert len(blue)==n
    loads=[0]*n;count=0
    for t in range(m):
        for eps in (0,1):
            f=[{v for v in range(13) if mask>>v&1} for mask,h in PATTERNS]
            for i,p in enumerate(chains):
                active=[j for j,(mask,h) in enumerate(PATTERNS) if h>>i&1]
                assert len(active) in (1,2)
                if len(active)==1:
                    f[active[0]].update(p[1:-1]);continue
                u,v=p[0],p[-1];l=next(j for j in active if u in f[j]);r=next(j for j in active if v in f[j]);other=next(j for j in active if j!=l)
                for j in range(m):
                    x,y=p[2*j+1:2*j+3]
                    if l!=r or j<t:
                        f[other].add(x);f[l].add(y)
                    elif j>t:
                        f[other].add(y);f[l].add(x)
                    else:
                        f[other].update((x,y));f[l].add((x,y)[eps])
            for s in f:
                assert s and all(len(a[v]&s)!=1 for v in range(n) if v not in s)
                count+=1
                for v in s:loads[v]+=1
    assert count==6*m and max(loads)<=2*m+1
    return n,count,max(loads)

def pair_check():
    cd=[(CORE.index(u),CORE.index(v)) for u,v in CORE_DIRECT]
    cp=[(CORE.index(u),CORE.index(v),p) for u,v,p in CORE_PATH]
    tested=0
    for colors in product(range(3),repeat=6):
        opts=[]
        for u,v,parity in cp:
            x,y=colors[u],colors[v];req=x|y
            opts.append([h for h in range(4) if (h&req)==req and (h!=3 or (x and y and (x!=y)==bool(parity)))])
        for hs in product(*opts):
            tested+=1;seen=0
            for c in colors:seen|=c
            for h in hs:seen|=h
            if seen!=3:continue
            counts=[[0,0,0] for _ in CORE]
            for u,v in cd:
                counts[u][colors[v]]+=1;counts[v][colors[u]]+=1
            for (u,v,p),h in zip(cp,hs):
                for c in (1,2):
                    if h&c:counts[u][c]+=1;counts[v][c]+=1
            assert not all(counts[i][c]!=1 for i in range(6) for c in (1,2) if colors[i]!=c)
    assert tested==4537
    return tested

def single_core():
    count=0
    cd=[(CORE.index(u),CORE.index(v)) for u,v in CORE_DIRECT]
    cp=[(CORE.index(u),CORE.index(v),p) for u,v,p in CORE_PATH]
    for c in product(range(2),repeat=6):
        for hs in product(range(2),repeat=6):
            if any((c[u] or c[v]) and not h for (u,v,_),h in zip(cp,hs)):continue
            if hs[1]!=int(not hs[0] or c[0]):continue
            counts=[0]*6
            for u,v in cd:counts[u]+=c[v];counts[v]+=c[u]
            for (u,v,_),h in zip(cp,hs):counts[u]+=h;counts[v]+=h
            if any(not c[i] and counts[i]==1 for i in range(6)):continue
            count+=1
            assert c[0] or hs[4]
            assert hs[0] or (hs[4] and c[4]==c[5])
    assert count==58
    return count

def strict_gap():
    count=0
    for mask in range(1,1<<13):
        if (mask&7).bit_count()!=1:continue
        req=sum(1<<i for i,(u,v) in enumerate(RAILS) if mask>>u&1 or mask>>v&1)
        optional=((1<<10)-1)^req;h=optional
        while True:
            act=req|h
            counts=[0]*13
            for u,v in DIRECT:counts[u]+=mask>>v&1;counts[v]+=mask>>u&1
            for i,(u,v) in enumerate(RAILS):
                if act>>i&1:counts[u]+=1;counts[v]+=1
            if all(mask>>v&1 or counts[v]!=1 for v in range(13)):
                count+=1
                assert mask>>4&1 or act>>8&1
                assert act&1 or (act>>8&1 and (mask>>10&1)==(mask>>11&1))
            if not h:break
            h=(h-1)&optional
    assert count==1052
    return count

if __name__=='__main__':
    print('pair constraints PASS',pair_check())
    print('single core PASS',single_core())
    for m in (1,2,3,4,10,50,100):print(m,verify(m))
    print('strict equality obstruction PASS',strict_gap())
