"""Exact replay of arbitrary-subdivision profile transfer (no solver dependency)."""
from random import Random
from itertools import product
import networkx as nx

def construct(n,edges,ks,root,ri,special,qi,redcore,boundary=None,red_aux=None):
    p=q=r=None; nxt=n; paths=[]; adj=[set() for _ in range(n+sum(ks))]
    for i,((u,v),k) in enumerate(zip(edges,ks)):
        path=[u,*range(nxt,nxt+k),v];nxt+=k;paths.append(path)
        for a,b in zip(path,path[1:]):adj[a].add(b);adj[b].add(a)
        if i==root:p=path[ri]
        if i==special:q=path[qi]
        if red_aux and i==red_aux[0]:r=path[red_aux[1]]
    assert p is not None and q is not None and p!=q
    signs={v:int(v in redcore) for v in range(n)};mixed=[];caps=[2]*n
    boundary=boundary or {}
    for i,(path,k) in enumerate(zip(paths,ks)):
        a,b=path[0],path[-1];sa,sb=signs[a],signs[b]
        if k==0:assert sa!=sb;continue
        wrong=(sa^((k+1)%2))!=sb
        if i in boundary:
            j=boundary[i];assert wrong and j in (0,k);caps[a if j==0 else b]-=1
        elif wrong and k==1:mixed.append(i);continue
        else:j=1 if wrong else k+1
        for z in range(1,k+1):signs[path[z]]=sa^(z%2)^int(z>j)
        assert (sa^((k+1)%2)^int(k+1>j))==sb
    slots=[[] for _ in range(n)];owner={}
    def aug(i,seen):
        for v in edges[i]:
            if v in seen:continue
            seen.add(v)
            if len(slots[v])<caps[v]:slots[v].append(i);owner[i]=v;return True
            for j in slots[v][:]:
                if aug(j,seen):slots[v].remove(j);slots[v].append(i);owner[i]=v;return True
        return False
    for i in mixed:assert aug(i,set())
    for i,v in owner.items():signs[paths[i][1]]=signs[v]
    assert signs[p]==1 and signs[q]==int(red_aux is not None)
    for z in (p,q) if r is None else (p,q,r):assert all(signs[v]!=signs[z] for v in adj[z])
    seen=set();adjust=set();h=0
    for v in range(len(adj)):
        if v in seen:continue
        C={v};todo=[v]
        while todo:
            a=todo.pop()
            for b in adj[a]:
                if signs[a]==signs[b] and b not in C:C.add(b);todo.append(b)
        seen|=C
        assert len(C)<=3 and sum(len(adj[a]&C) for a in C)==2*(len(C)-1)
        if len(C)==3:
            h+=2*signs[v]-1
            assert len(C&set(range(n)))==1
            adjust.add(min(C-set(range(n))))
    assert not {p,q,r}&adjust
    d=sum(2*s-1 for s in signs.values())-sum(2*signs[v]-1 for v in range(n,len(adj)) if v!=p)
    h-=sum(2*signs[v]-1 for v in adjust)
    if r is None:
        assert (d,h)==(1,0)
        assert (d,h+1)==(1,1) and (d-2,h-1)==(-1,-1)
    else:
        assert signs[q]==signs[r]==1 and (d,h)==(-1,0)
        assert (d,h-1)==(-1,-1) and (d+2,h+1)==(1,1) and (d+2,h)==(1,0)

def full(n,edges,ks,root,ri,rng):
    k=ks[root];u,v=edges[root];boundary={}
    if k>=2:
        f=root;qi=ri+1 if ri<k else ri-1
        fixed={u:1^(ri%2),v:1^((k+1-ri)%2)}
    elif n>=4:
        f=rng.choice([i for i,e in enumerate(edges) if not {u,v}&set(e)]);qi=1
        a,b=edges[f];fixed={u:0,v:0,a:1,b:1}
        if ks[f]%2==0:boundary[f]=ks[f]
    else:
        f,g=[i for i in range(3) if i!=root];ki,kj=ks[f],ks[g]
        if ki%2==0:boundary[f]=ki
        if kj%2==0:boundary[g]=0
        return construct(n,edges,ks,root,ri,f,1,set(),boundary,red_aux=(g,kj))
    if n==2 and len(set(fixed.values()))==1:
        return bipartite(n,edges,ks,root,ri,{0})
    red={v for v,s in fixed.items() if s};free=list(set(range(n))-fixed.keys());red.update(rng.sample(free,n//2-len(red)))
    construct(n,edges,ks,root,ri,f,qi,red,boundary)

def bipartite(n,edges,ks,root,ri,A):
    k=ks[root];u,v=edges[root];assert k>=2 and (u in A)!=(v in A)
    qi=ri+1 if ri<k else ri-1
    su=1^(ri%2);sv=1^((k+1-ri)%2);boundary={}
    if k%2:
        if ri==1:qi=2;boundary[root]=k;sv^=1
        elif ri==k:qi=k-1;boundary[root]=0;su^=1
        elif ri==2 and k==3:qi=1;boundary[root]=k;sv^=1
        elif qi==k:boundary[root]=0;su^=1
        else:boundary[root]=k;sv^=1
    assert su!=sv
    red=set(A) if (u in A)==bool(su) else set(range(n))-A
    construct(n,edges,ks,root,ri,root,qi,red,boundary)

def match_retained(n,edges,ks,root,ri,M,rng):
    u,v=edges[root];avoid={u,v,M[u],M[v]}
    f=rng.choice([i for i,k in enumerate(ks) if k and not avoid.intersection(edges[i])]);qi=rng.randint(1,ks[f]);fixed={}
    for i,j,c in [(root,ri,1),(f,qi,0)]:
        a,b=edges[i];fixed[a]=c^(j%2);fixed[b]=c^((ks[i]+1-j)%2)
    for v,s in list(fixed.items()):assert M[v] not in fixed;fixed[M[v]]=1-s
    for v in range(n):
        if v not in fixed:fixed[v]=rng.randrange(2);fixed[M[v]]=1-fixed[v]
    construct(n,edges,ks,root,ri,f,qi,{v for v,s in fixed.items() if s})

if __name__=='__main__':
    rng=Random(31151226);count=0
    for n in range(4,82,2):
        for _ in range(45):
            G=nx.random_regular_graph(3,n,seed=rng.randrange(2**32))
            if not nx.is_connected(G):continue
            edges=sorted(tuple(sorted(e)) for e in G.edges());ks=[rng.randint(1,7) for _ in edges]
            for _ in range(3):root=rng.randrange(len(edges));full(n,edges,ks,root,rng.randint(1,ks[root]),rng);count+=1
    print('full-subdivision exact cases:',count);count2=0
    for ks in product(range(1,8),repeat=3):
        for root,k in enumerate(ks):
            for ri in range(1,k+1):full(2,[(0,1)]*3,ks,root,ri,rng);count2+=1
    print('theta exact cases:',count2);count3=0
    for n in range(6,82,2):
        m=n//2
        for _ in range(30):
            edges=[]
            for i in range(3):
                while True:
                    P=list(range(m));rng.shuffle(P)
                    if all((a,m+b) not in edges for a,b in enumerate(P)):break
                edges += [(a,m+b) for a,b in enumerate(P)]
            ks=[rng.randint(0,7) for _ in edges];root=rng.randrange(len(edges));ks[root]=rng.randint(2,7)
            for ri in range(1,ks[root]+1):bipartite(n,edges,ks,root,ri,set(range(m)));count3+=1
    print('bipartite arbitrary-length root >=2 exact cases:',count3);count4=0
    for n in range(14,82,2):
        for _ in range(30):
            while True:
                P=list(range(n));rng.shuffle(P);M=[tuple(sorted((P[i],P[i+1]))) for i in range(0,n,2)]
                if all(v-u not in (1,n-1) for u,v in M):break
            edges=sorted([tuple(sorted((i,(i+1)%n))) for i in range(n)]+M);m={}
            for u,v in M:m[u]=v;m[v]=u
            ks=[0 if e in M else rng.randint(1,7) for e in edges]
            for _ in range(3):root=rng.choice([i for i,k in enumerate(ks) if k]);match_retained(n,edges,ks,root,rng.randint(1,ks[root]),m,rng);count4+=1
    print('perfect-matching-retained exact cases:',count4)
    assert (count,count2,count3,count4)==(5265,4116,5197,3060)
