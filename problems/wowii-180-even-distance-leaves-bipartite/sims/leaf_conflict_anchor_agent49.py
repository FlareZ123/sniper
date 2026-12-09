"""Leaf-conflict anchor improvement: reproducible construction checks."""
import random, collections, itertools


def components(adj, S):
    S=set(S); out=[]
    while S:
        C={S.pop()}; stack=list(C)
        while stack:
            for w in adj[stack.pop()]&S:
                S.remove(w); C.add(w); stack.append(w)
        out.append(C)
    return out


def bipartite(adj,S):
    col={}
    for v in S:
        if v in col: continue
        col[v]=0; todo=[v]
        while todo:
            x=todo.pop()
            for y in adj[x]&S:
                if y in col:
                    if col[y]==col[x]: return False
                else: col[y]=1-col[x];todo.append(y)
    return True


def grow(adj,U,Y,old,color,parents):
    while True:
        for y in sorted(Y-old-color.keys()):
            if adj[y]&old: continue
            cols={color[v] for v in adj[y]&color.keys()}
            if len(cols)!=1: continue
            col=1-next(iter(cols));parents[y]=min(adj[y]&color.keys());color[y]=col
            for u in adj[y]&U-old-color.keys():
                assert not (adj[u]&(old|set(color))-{y})
                color[u]=1-col;parents[u]=y
            break
        else: return


def initial(adj,U,Y,Z0):
    color={z:0 for z in Z0};parents={z:-1 for z in Z0}
    grow(adj,U,Y,set(),color,parents)
    C=set(color); assert C&Y
    leaves=C-set(parents.values()); L0={v for v in leaves if color[v]==0}; L1=leaves-L0
    # One opposite-color pair for every blocker with only leaf neighbors.
    edges={v:set() for v in L0}
    for y in Y-C:
        N=adj[y]&C
        if not N: continue
        assert {color[v] for v in N}=={0,1}
        if N<=leaves: edges[min(N&L0)].add(min(N&L1))
    # Kuhn matching, then the standard alternating-reachability minimum cover.
    match={}
    def augment(v,seen):
        for w in sorted(edges[v]-seen):
            seen.add(w)
            if w not in match or augment(match[w],seen):
                match[w]=v; return True
        return False
    for v in sorted(L0): augment(v,set())
    reached0=L0-set(match.values()); reached1=set(); todo=list(reached0)
    while todo:
        v=todo.pop()
        for w in edges[v]-reached1:
            if match.get(w)==v: continue
            reached1.add(w)
            if w in match and match[w] not in reached0:
                reached0.add(match[w]);todo.append(match[w])
    cover=(L0-reached0)|reached1
    assert len(cover)==len(match)
    X=leaves-cover
    assert all(not ({v,w}<=X) for v in edges for w in edges[v])
    for y in Y-C:
        if adj[y]&C: assert adj[y]&(C-X)
    h=len(Z0);u=len(C&U);y=len(C&Y)
    eyy=sum(v in Y and p in Y for v,p in parents.items())
    assert len(leaves)>=max(h,h+u-y+eyy)
    assert len(X)>=max(len(L0),len(L1))
    for C2 in components(adj,C-X): assert C2&Z0
    return C,X,len(leaves),len(match)


def local(adj,U,Y,Z):
    target={y for y in Y if adj[y]&Z}
    if not target:return None
    # Use all anchors (possibly redundant), stressing the large-h case.
    Z0=Z
    C,X,L,nu=initial(adj,U,Y,Z0);old=set(C);YS=C&Y;S=C-X
    while U-old:
        u=min(U-old); color={u:0};parents={u:-1};grow(adj,U,Y,old,color,parents)
        B=set(color);YS|=B&Y;old|=B
        if len(B)>1:
            leaf=min(B-{u}-set(parents.values()));S|=B-{leaf}
    def cost(S):
        assert all(y in S or adj[y]&S for y in Y)
        cc=components(adj,S);assert all(K&(U|Z) for K in cc)
        return len(S)+sum(not K&Z for K in cc)+sum(u not in S and not adj[u]&S for u in U)
    c=cost(S); k=len(YS); h=len(Z0); lam=len(X)
    assert c<=len(U)+k+h-lam
    assert bipartite(adj,U|Z|YS|{len(adj)-1})
    U0=C&U;Y0=C&Y
    bad={y for y in Y-C if adj[y]&C and not adj[y]&U0}
    H=set()
    for y in sorted(bad):
        if not adj[y]&H:H.add(min(adj[y]&U))
    S2=(S-C)|U0|H
    c2=cost(S2); assert c2<=len(U)+k+len(U0)-len(Y0)+len(H)
    return h,lam, min(c,c2,2*len(U))<=len(U)+k, h-lam


def global_case(adj,r,I):
    n=len(adj);V=set(range(n));dist={r:0};q=collections.deque([r]);E={r};O=set()
    while q:
        v=q.popleft()
        for w in adj[v]-dist.keys():
            dist[w]=dist[v]+1;(O if dist[w]%2 else E).add(w);q.append(w)
    J=V-I; C=[c for c in components(adj,O) if c&J];g=len(C)
    if not C:return None
    A=set().union(*C);U=O-A;Y={v for v in E if not adj[v]&A};Z=E&I
    target={y for y in Y if adj[y]&Z}
    if not target:return None
    Z0=None
    for h in range(1,len(Z)+1):
        for zz in itertools.combinations(sorted(Z),h):
            if all(adj[y]&set(zz) for y in target):Z0=set(zz);break
        if Z0 is not None:break
    assert Z0
    ci={v:i for i,c in enumerate(C) for v in c};seen=set();D=set(A);c=0
    for i in range(g):
        if i in seen:continue
        c+=1;seen.add(i);todo=[i]
        while todo:
            v=todo.pop()
            for w in set().union(*(adj[a]&E for a in C[v])):
                for j in {ci[x] for x in adj[w]&A}-seen:
                    seen.add(j);todo.append(j);D.add(w)
    assert len(D)<=len(A)+g-c
    B,X,L,nu=initial(adj,U,Y,Z0);D|=B-X;old=set(B);YS=B&Y
    while U-old:
        reached=A|(U&old);ps=[p for p in E if adj[p]&reached and adj[p]&(U-old)];assert ps
        p=min(ps);u=min(adj[p]&(U-old));color={u:0};parents={u:-1};grow(adj,U,Y,old,color,parents)
        B=set(color)
        if len(B)>1:
            leaf=min(B-{u}-set(parents.values()));D|=B-{leaf}
        D.add(p);old|=B;YS|=B&Y
    assert len(D)<=len(O)+g-c+len(YS)+h-len(X)
    assert all(v in D or adj[v]&D for v in V)
    assert len(components(adj,D))<=c
    R={min(c&J) for c in C};assert bipartite(adj,I|R|YS)
    return h,len(X),h-len(X)


def main():
    rng=random.Random(491803);loc=collections.Counter();glob=collections.Counter()
    for _ in range(50000):
        u,z,y=(rng.randrange(1,11),rng.randrange(1,9),rng.randrange(1,16));n=u+z+y+1
        U=set(range(u));Z=set(range(u,u+z));Y=set(range(u+z,n-1));adj=[set() for _ in range(n)]
        def edge(v,w):adj[v].add(w);adj[w].add(v)
        p,q,t=(rng.random() for _ in range(3))
        for v in Y:
            edge(v,rng.randrange(u))
            for w in U:
                if rng.random()<p:edge(v,w)
            for w in Z:
                if rng.random()<q:edge(v,w)
            for w in Y:
                if w<v and rng.random()<t:edge(v,w)
        for w in Z:edge(n-1,w)
        res=local(adj,U,Y,Z)
        if res:
            h,lam,exact,pen=res;loc['total']+=1;loc['exact']+=exact;loc['leaf_exact']+=lam>=h;loc['improved']+=pen<h-1
    for _ in range(100000):
        n=rng.randrange(5,31);adj=[set() for _ in range(n)]
        def edge(v,w):adj[v].add(w);adj[w].add(v)
        for v in range(1,n):edge(v,rng.randrange(v))
        p=rng.random()*.35
        for v in range(n):
            for w in range(v):
                if rng.random()<p:edge(v,w)
        order=list(range(n));rng.shuffle(order);I=set()
        for v in order:
            if not adj[v]&I and rng.random()<.85:I.add(v)
        res=global_case(adj,rng.randrange(n),I)
        if res:
            h,lam,pen=res;glob['total']+=1;glob['exact']+=lam>=h;glob['improved']+=pen<h-1
    print('PASS local',dict(loc),'global',dict(glob))
if __name__=='__main__':main()
