"""Reference uniform-defect exact solver (independent-shortcut bag enumeration).
Requires NetworkX and the earlier Agent38 checkers. See the accompanying proof
for the improved single-exponential joint-word enumeration, not implemented here.
"""
from collections import defaultdict, Counter
from itertools import combinations
from pathlib import Path
import importlib.util
import networkx as nx

def load(name,file):
    s=importlib.util.spec_from_file_location(name,Path(__file__).with_name(file))
    m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
p=load('pure_cover','pure-transition-cover-agent38.py')
pc=load('pair_curvature','nearhalf-pair-curvature-agent38.py')
dc=load('defect_cut','nearhalf-defect-cut-agent38.py')
face_data=dc.face_data

def augmented(G,h,k):
    col,order=p.embedding_data(G);ec=pc.color_edges(G,col,order)
    q=3*h+1;P=[pc.pi(h,c) for c in range(3)];S=[pc.pi(h,c,True) for c in range(3)]
    Q=[pc.inv(t) for t in P];T=[pc.inv(t) for t in S]
    H=G.copy();constraints=[]
    for u,v in G.edges():
        if col[u]:u,v=v,u
        c=ec[frozenset((u,v))]
        rows=[{P[c][x]:0,**({S[c][x]:1} if S[c][x]!=P[c][x] else {})} for x in range(q)]
        constraints.append((u,v,rows,P[c]))
    faces,_=face_data(G)
    for i,F in enumerate(faces):
        assert len(set(F))==len(F)
        f=('face',i);assert f not in H;H.add_node(f)
        rows=[{x:0} for x in range(q)];pure=list(range(q))
        for j,v in enumerate(F):
            H.add_edge(f,v)
            constraints.append((f,v,[{y:0 for y in row} for row in rows],pure[:]))
            if j+1==len(F):break
            w=F[j+1];c=ec[frozenset((v,w))]
            a,b=(P[c],S[c]) if col[v]==0 else (Q[c],T[c])
            pure=[a[x] for x in pure];nrows=[]
            for row in rows:
                R={}
                for x,cost in row.items():
                    for y,d in ((a[x],0),(b[x],1)):
                        if d and y==a[x]:continue
                        if cost+d<=k:R[y]=min(R.get(y,k+1),cost+d)
                nrows.append(R)
            rows=nrows
    assert nx.check_planarity(H)[0] and H.number_of_edges()==3*len(H)-6
    root=next(iter(G));lev=nx.single_source_shortest_path_length(H,root);period=2*k+1
    C=[(u,v,R,Puv,lev[u]%period if lev[u]==lev[v] else -1) for u,v,R,Puv in constraints]
    return H,root,lev,C,q,period

def quotient(H,lev,C,q,i):
    F=nx.Graph();F.add_nodes_from(H)
    for u,v,R,P,c in C:
        if c==i:F.add_edge(u,v,p=P,u=u)
    rep={};maps={};imaps={};dom={}
    for vs in nx.connected_components(F):
        r=next(iter(vs));rep[r]=r;maps[r]=list(range(q));todo=[r]
        while todo:
            u=todo.pop()
            for v,d in F[u].items():
                if v in rep:continue
                P=d['p'] if d['u']==u else pc.inv(d['p'])
                rep[v]=r;maps[v]=[P[x] for x in maps[u]];todo.append(v)
        D=set(range(q))
        for u,v,d in F.subgraph(vs).edges(data=True):
            P=d['p'] if d['u']==u else pc.inv(d['p'])
            D={x for x in D if maps[v][x]==P[maps[u][x]]}
        if not D:return None
        dom[r]=D
    for v in H:imaps[v]=pc.inv(maps[v])
    unary={r:{x:(0,0) for x in D} for r,D in dom.items()}
    pair={};Q=nx.Graph();Q.add_nodes_from(dom);idx={v:j for j,v in enumerate(Q)}
    for u,v,R,P,c in C:
        a,b=rep[u],rep[v]
        if a==b:
            for x in list(unary[a]):
                xx,yy=maps[u][x],maps[v][x]
                if yy not in R[xx] or (c==i and yy!=P[xx]):del unary[a][x];continue
                cost,mask=unary[a][x]
                unary[a][x]=(cost+R[xx][yy],mask|((1<<c) if 0<=c<i and yy!=P[xx] else 0))
            if not unary[a]:return None
        else:
            e=(a,b) if idx[a]<idx[b] else (b,a);new={}
            for x in dom[a]:
                xx=maps[u][x]
                for yy,cost in R[xx].items():
                    y=imaps[v][yy]
                    if y not in dom[b] or (c==i and yy!=P[xx]):continue
                    t=(x,y) if e==(a,b) else (y,x)
                    mask=(1<<c) if 0<=c<i and yy!=P[xx] else 0
                    new[t]=(cost,mask)
            if e in pair:
                old=pair[e];new={t:(d+old[t][0],m|old[t][1]) for t,(d,m) in new.items() if t in old}
            if not new:return None
            pair[e]=new;Q.add_edge(*e)
    dom={r:set(D) for r,D in unary.items()}
    for (a,b),R in pair.items():
        R2={t:v for t,v in R.items() if t[0] in dom[a] and t[1] in dom[b]}
        if not R2:return None
        pair[a,b]=R2
    return Q,rep,{r:lev[r] for r in Q},dom,unary,pair

def face_bags(P,root):
    if len(P)<=2:return [set(P)],[]
    bfs=list(nx.bfs_edges(P,root));path={root:{root}}
    for u,v in bfs:path[v]=path[u]|{v}
    ok,E=nx.check_planarity(P);assert ok
    E,_=nx.algorithms.planar_drawing.triangulate_embedding(E,fully_triangulate=True)
    D={};bags=[]
    for u,v in E.edges():
        if (u,v) in D:continue
        F=E.traverse_face(u,v);assert len(F)==3
        i=len(bags);bags.append(set().union(*(path[x] for x in F)))
        for a,b in zip(F,F[1:]+F[:1]):D[a,b]=i
    T={frozenset(e) for e in bfs};edges=[];seen=set()
    for u,v in E.edges():
        e=frozenset((u,v))
        if e in T or e in seen:continue
        seen.add(e);edges.append((D[u,v],D[v,u]))
    assert len(edges)==len(bags)-1
    return bags,edges

def connected_decomposition(Q,root,lev,i,period):
    maxl=max(lev.values());selected=list(range(i,maxl+1,period));bags=[];tree=nx.Graph();owner={}
    def add_piece(V,r,attach):
        P=Q.subgraph(V);assert nx.is_connected(P)
        assert max(nx.single_source_shortest_path_length(P,r).values())<=period
        B,E=face_bags(P,r);off=len(bags);bags.extend(B)
        tree.add_nodes_from(range(off,off+len(B)));tree.add_edges_from((a+off,b+off) for a,b in E)
        if attach:
            t=next(j for j,b in enumerate(B) if r in b);tree.add_edge(owner[r],off+t)
        for j,b in enumerate(B):
            for v in b:owner.setdefault(v,off+j)
    s=selected[0] if selected else maxl
    add_piece({v for v in Q if lev[v]<=s},root,False)
    for s in selected:
        H=Q.subgraph([v for v in Q if lev[v]>s])
        for C in nx.connected_components(H):
            B={w for v in C for w in Q[v] if lev[w]==s};assert len(B)==1
            r=next(iter(B));V={v for v in C if lev[v]<=s+period}|{r}
            add_piece(V,r,True)
    assert nx.is_tree(tree)
    assert max(map(len,bags))<=3*period+1
    assert all(nx.is_connected(Q.subgraph(B)) for B in bags)
    for v in Q:assert nx.is_connected(tree.subgraph([i for i,B in enumerate(bags) if v in B]))
    for u,v in Q.edges():assert any(u in B and v in B for B in bags)
    return bags,tree

def count_class(H,root,lev,C,q,period,i,k,verbose=False):
    R=quotient(H,lev,C,q,i)
    if R is None:return 0
    Q,rep,L,dom,unary,pair=R
    bags,tree=connected_decomposition(Q,rep[root],L,i,period)
    Ub=[[] for _ in bags];Pb=[[] for _ in bags];adj={}
    for v in Q:
        t=next(j for j,B in enumerate(bags) if v in B);Ub[t].append(v)
        dom[v]={x for x in dom[v] if unary[v][x][0]<=k}
        if not dom[v]:return 0
    for (u,v),R in pair.items():
        t=next(j for j,B in enumerate(bags) if u in B and v in B);Pb[t].append((u,v))
        F=defaultdict(set);B=defaultdict(set)
        for (x,y),(cost,mask) in R.items():
            if cost<=k and x in dom[u] and y in dom[v]:F[x].add(y);B[y].add(x)
        adj[u,v]=F;adj[v,u]=B
    bfs=list(nx.bfs_edges(tree,0));par={v:u for u,v in bfs};kids=defaultdict(list)
    for u,v in bfs:kids[u].append(v)
    order=[0]+[v for u,v in bfs];tables={};seps={0:()};vid={v:j for j,v in enumerate(Q)}
    for t in order[1:]:seps[t]=tuple(sorted(bags[t]&bags[par[t]],key=vid.get))
    count_assign=0
    for t in reversed(order):
        B=bags[t];out=defaultdict(Counter);broot=next(iter(B));btree=list(nx.bfs_edges(Q.subgraph(B),broot))
        bn=[broot]+[v for u,v in btree];bp={v:u for u,v in btree};X={}
        def gen(j):
            if j==len(bn):yield X;return
            v=bn[j];D=dom[v] if j==0 else adj[bp[v],v].get(X[bp[v]],set())
            for x in D:
                if any(x not in adj[w,v].get(X[w],set()) for w in Q[v] if w in X):continue
                X[v]=x;yield from gen(j+1);del X[v]
        for X in gen(0):
            count_assign+=1;cost=mask=0
            for v in Ub[t]:d,m=unary[v][X[v]];cost+=d;mask|=m
            for u,v in Pb[t]:d,m=pair[u,v][X[u],X[v]];cost+=d;mask|=m
            if cost>k:continue
            T=Counter({(cost,mask):1})
            for child in kids[t]:
                key=tuple(X[v] for v in seps[child]);R=tables[child].get(key,{})
                U=Counter()
                for (d,m),c in T.items():
                    for (e,n),b in R.items():
                        if d+e<=k:U[d+e,m|n]+=c*b
                T=U
                if not T:break
            key=tuple(X[v] for v in seps[t]);out[key].update(T)
        tables[t]=out
        for child in kids[t]:del tables[child]
    ans=sum(n for (d,m),n in tables[0].get((),{}).items() if m==(1<<i)-1)
    if verbose:print('class',i,'Q',len(Q),'bags',len(bags),'maxbag',max(map(len,bags)),'assignments',count_assign,'count',ans,flush=True)
    return ans

def count(G,h,k,verbose=False):
    if len(G)%(6*h+2):return 0
    H,root,lev,C,q,period=augmented(G,h,k);ans=0;used={t[-1] for t in C}
    for i in range(period):
        ans+=count_class(H,root,lev,C,q,period,i,k,verbose)
        if i not in used:break
    return ans

def direct(G,h):
    col,order=p.embedding_data(G);a=len(G)//(6*h+2);A=[v for v in G if not col[v]];C=Counter()
    for X in combinations(A,a):
        ht=nx.multi_source_dijkstra_path_length(G,X)
        if p.valid_height(G,ht,h,col):C[len(p.defects(G,p.encode(G,ht,h,col,order),h,col,order))]+=1
    return C

if __name__=='__main__':
    tests=[(p.sharp(h,a)[0],h,[0,1,2]) for h,a in [(2,1),(3,1),(5,1),(2,2),(3,2)]]
    tests.extend([(dc.d4()[0],2,[0,2,3,4]),(p.switch(1)[0],2,[0,4,6])])
    n=0
    for G,h,budgets in tests:
        C=direct(G,h);print('direct',len(G),h,C,flush=True)
        for k in budgets:
            got=count(G,h,k);want=sum(v for d,v in C.items() if d<=k)
            assert got==want,(len(G),h,k,got,want)
            n+=1;print('budget',k,got,'PASS',flush=True)
    assert n==22
