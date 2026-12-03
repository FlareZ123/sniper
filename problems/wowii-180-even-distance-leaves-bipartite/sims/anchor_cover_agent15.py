import random,collections,itertools

def check(adj,r,I):
    n=len(adj); V=set(range(n)); E={r}; O=set(); d={r:0}; q=collections.deque([r])
    while q:
        v=q.popleft()
        for w in adj[v]-d.keys():
            d[w]=d[v]+1; (O if d[w]%2 else E).add(w);q.append(w)
    def comps(S):
        S=set(S); out=[]
        while S:
            C={S.pop()}; stack=list(C)
            while stack:
                for w in adj[stack.pop()]&S: S.remove(w);C.add(w);stack.append(w)
            out.append(C)
        return out
    J=V-I; C=[c for c in comps(O) if c&J];g=len(C);A=set().union(*C);U=O-A;Y={v for v in E if not adj[v]&A};Z=E&I
    if not C:return 0
    R={min(c&J) for c in C}; h=0;Z0=set();target={y for y in Y if adj[y]&Z}
    for h in range(len(Z)+1):
        found=False
        for zz in itertools.combinations(sorted(Z),h):
            if all(adj[y]&set(zz) for y in target):Z0=set(zz);found=True;break
        if found:break
    if not h:return 0
    ci={v:i for i,c in enumerate(C) for v in c}; seen=set();D=set(A);c=0
    for i in range(g):
        if i in seen:continue
        c+=1; seen.add(i);todo=[i]
        while todo:
            v=todo.pop()
            for w in set().union(*(adj[a]&E for a in C[v])):
                for j in {ci[x] for x in adj[w]&A}-seen:
                    seen.add(j);todo.append(j);D.add(w)
    assert len(D)<=len(A)+g-c
    colored={};old=set();YS=set(); color={z:0 for z in Z0};parents={z:-1 for z in Z0}
    def grow(color,parents):
        while True:
            for y in sorted(Y-old-color.keys()):
                if adj[y]&old:continue
                cols={color[v] for v in adj[y]&color.keys()}
                if len(cols)!=1:continue
                col=1-next(iter(cols));parents[y]=min(adj[y]&color.keys());color[y]=col
                for u in adj[y]&U-old-color.keys():
                    assert not (adj[u]&(old|set(color))-{y})
                    color[u]=1-col;parents[u]=y
                break
            else:break
        return color,parents
    grow(color,parents);assert set(color)&Y
    leaf=min((set(color)-Z0)-set(parents.values())); D.update(set(color)-{leaf});old.update(color);YS.update(set(color)&Y);colored.update(color)
    while U-old:
        reached=A|(U&old)
        ps=[p for p in E if adj[p]&reached and adj[p]&(U-old)];assert ps
        p=min(ps);u=min(adj[p]&(U-old));color={u:0};parents={u:-1};grow(color,parents)
        if len(color)>1:
            leaf=min(set(color)-{u}-set(parents.values()));D.update(set(color)-{leaf})
        D.add(p);old.update(color);YS.update(set(color)&Y);colored.update(color)
    assert len(D)<=len(O)+g-c+len(YS)+h-1
    assert all(v in D or adj[v]&D for v in V),(adj,r,I,D,'dom')
    assert len(comps(D))<=c,(adj,r,I,D,'comps')
    W=I|R|YS; col={}
    for v in W:
        if v in col:continue
        col[v]=0;todo=[v]
        while todo:
            w=todo.pop()
            for a in adj[w]&W:
                if a in col:assert col[a]!=col[w],(adj,r,I,W,'bip')
                else:col[a]=1-col[w];todo.append(a)
    return 1

def main():
    rng=random.Random(150312);hard=0
    for i in range(100000):
        n=rng.randrange(5,25);adj=[set() for _ in range(n)]
        def edge(v,w):adj[v].add(w);adj[w].add(v)
        for v in range(1,n):edge(v,rng.randrange(v))
        p=rng.random()*.35
        for v in range(n):
            for w in range(v):
                if rng.random()<p:edge(v,w)
        order=list(range(n));rng.shuffle(order);I=set()
        for v in order:
            if not adj[v]&I and rng.random()<.85:I.add(v)
        hard+=check(adj,rng.randrange(n),I)
    print('PASS 100000; nontrivial anchored constructions',hard)
if __name__=='__main__':main()
