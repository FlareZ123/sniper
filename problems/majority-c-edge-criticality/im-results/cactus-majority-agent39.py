"""Linear-time majority C-chromatic number and all single-edge deltas on cacti.
NetworkX supplies the biconnected decomposition only; all messages are exact.
"""
import networkx as nx
from itertools import combinations
NEG=float('-inf')
ID=((0,NEG),(NEG,0))

def matmul(A,B):
    return tuple(tuple(max(A[i][k]+B[k][j] for k in (0,1)) for j in (0,1)) for i in (0,1))
def mat(a):
    return tuple(tuple(a[i+j]+j for j in (0,1)) for i in (0,1))
def prefixes(ms):
    pre=[ID]
    for m in ms:pre.append(matmul(pre[-1],m))
    suf=[ID]*(len(ms)+1)
    for i in range(len(ms)-1,-1,-1):suf[i]=matmul(ms[i],suf[i+1])
    return pre,suf

def block_order(G,es):
    vs=set(x for e in es for x in e)
    if len(es)==1:return list(es[0])
    adj={v:[] for v in vs}
    for u,v in es:adj[u].append(v);adj[v].append(u)
    if len(es)!=len(vs) or any(len(a)!=2 for a in adj.values()):raise ValueError('not a cactus')
    root=next(iter(vs));out=[root];prev=root;cur=adj[root][0]
    while cur!=root:
        out.append(cur);nxt=next(v for v in adj[cur] if v!=prev);prev,cur=cur,nxt
    assert len(out)==len(vs)
    return out

def units(B):
    assert B[0]!=NEG
    if B[1]==B[0]+1:return (B[0],2 if B[2]==B[0]+2 else 1,0)
    return (B[0],0,int(B[2]==B[0]+1))

def vertex_msg(cap,totals):
    base,U,P=totals
    return tuple(NEG if cap<j else base+min(U,cap-j)+min(P,(cap-j-min(U,cap-j))//2) for j in range(3))

def block_to_one(vs,i,msg):
    if len(vs)==2:
        a=msg[vs[1-i]];return (a[0],1+a[1],NEG)
    order=vs[i+1:]+vs[:i];P=ID;base=0
    for w in order:
        a=msg[w];P=matmul(P,mat(a));base+=a[0]
    return (max(base,P[0][0]-1),max(P[1][0],P[0][1]-1),P[1][1])

def block_all(vs,msg):
    if len(vs)==2:return {v:block_to_one(vs,i,msg) for i,v in enumerate(vs)}
    pre,suf=prefixes([mat(msg[v]) for v in vs]);base=sum(msg[v][0] for v in vs);out={}
    for i,v in enumerate(vs):
        P=matmul(suf[i+1],pre[i])
        out[v]=(max(base-msg[v][0],P[0][0]-1),max(P[1][0],P[0][1]-1),P[1][1])
    return out

def block_deletions(vs,msg,degree):
    eps=lambda v:int(degree[v]%2==0)
    if len(vs)==2:
        u,v=vs;return {frozenset((u,v)):2+msg[u][eps(u)]+msg[v][eps(v)]}
    L=len(vs);ms=[mat(msg[v]) for v in vs];pre,suf=prefixes(ms);interior=ID
    for m in ms[1:-1]:interior=matmul(interior,m)
    ans={}
    for i,u in enumerate(vs):
        v=vs[(i+1)%L];P=matmul(suf[i+2],pre[i]) if i<L-1 else interior
        start=[msg[v][b+eps(v)]+b for b in (0,1)]
        end=[msg[u][a+eps(u)] for a in (0,1)]
        val=1+max(start[b]+P[b][a]+end[a] for a in (0,1) for b in (0,1))
        ans[frozenset((u,v))]=val
    return ans

def connected_majority(G):
    assert len(G)>0 and nx.is_connected(G)
    vs=list(G);index={v:i for i,v in enumerate(vs)};n=len(vs)
    blocks=[block_order(G,list(es)) for es in nx.biconnected_component_edges(G)]
    incidence=[[] for _ in range(n+len(blocks))]
    for bi,block in enumerate(blocks,n):
        for v in block:i=index[v];incidence[i].append(bi);incidence[bi].append(i)
    parent={0:-1};order=[0]
    for i in order:
        for j in incidence[i]:
            if j==parent[i]:continue
            assert j not in parent
            parent[j]=i;order.append(j)
    assert len(order)==len(incidence)
    deg=dict(G.degree());messages={}
    for i in order[:0:-1]:
        p=parent[i]
        if i<n:
            vals=[units(messages[j,i]) for j in incidence[i] if j!=p]
            totals=tuple(sum(a[k] for a in vals) for k in range(3))
            messages[i,p]=vertex_msg(deg[vs[i]]//2,totals)
        else:
            block=blocks[i-n];v=vs[p];idx=block.index(v)
            msgs={w:messages[index[w],i] for w in block if w!=v}
            messages[i,p]=block_to_one(block,idx,msgs)
    result=None;deletions={}
    for i in order:
        if i<n:
            us={j:units(messages[j,i]) for j in incidence[i]}
            totals=tuple(sum(a[k] for a in us.values()) for k in range(3));cap=deg[vs[i]]//2
            if i==0:result=1+vertex_msg(cap,totals)[0]
            for j,a in us.items():
                if j==parent[i]:continue
                messages[i,j]=vertex_msg(cap,tuple(totals[k]-a[k] for k in range(3)))
        else:
            block=blocks[i-n];msgs={v:messages[index[v],i] for v in block}
            for v,m in block_all(block,msgs).items():messages[i,index[v]]=m
            deletions.update(block_deletions(block,msgs,deg))
    assert result is not None
    assert all(v!=NEG for v in deletions.values())
    return result,{e:int(v) for e,v in deletions.items()}

def majority(G):
    total=0;values={}
    for comp in nx.connected_components(G):
        m,ds=connected_majority(G.subgraph(comp));total+=m;values.update({e:v-m for e,v in ds.items()})
    return total,values

def stability(G):
    M,ds=majority(G)
    if not ds:raise ValueError('edgeless graph has no deletion stability')
    if any(ds.values()):return 1
    E=list(G.edges())
    for e,f in combinations(E,2):
        H=G.copy();H.remove_edges_from([e,f]);m,_=majority(H)
        if m!=M:return 2
    return 3 # universal min-positive-degree+1 theorem, delta<=2 for cacti

def maxclasses(G):
    # Independent exhaustive cut-set enumeration, deliberately not the DP.
    vs=list(G); cap={v:G.degree(v)//2 for v in vs}
    edges=[(u,v) for u,v in G.edges() if cap[u] and cap[v]]
    H=G.copy(); best=nx.number_connected_components(H)
    def visit(i):
        nonlocal best
        if i==len(edges):
            best=max(best,nx.number_connected_components(H));return
        u,v=edges[i];visit(i+1)
        if cap[u] and cap[v]:
            cap[u]-=1;cap[v]-=1;H.remove_edge(u,v)
            visit(i+1)
            H.add_edge(u,v);cap[u]+=1;cap[v]+=1
    visit(0);return best

if __name__=='__main__':
    import random
    checked=edges=0;counts={}
    for G in nx.graph_atlas_g():
        if len(G)==0 or not nx.is_connected(G):continue
        try:M,ds=majority(G)
        except ValueError:continue
        assert M==maxclasses(G),(G.edges(),M,maxclasses(G))
        for e,d in ds.items():
            H=G.copy();H.remove_edge(*e);assert maxclasses(H)==M+d,(G.edges(),e,d,maxclasses(H)-M)
        checked+=1;edges+=len(ds)
        if ds:
            if all(ds.values()):assert all(d==1 for d in ds.values())
            st=stability(G);counts[st]=counts.get(st,0)+1
            for k in range(1,st+1):
                ok=False
                for deletions in combinations(list(G.edges()),k):
                    H=G.copy();H.remove_edges_from(deletions)
                    if maxclasses(H)!=M:ok=True;break
                assert ok==(k==st)
    print('atlas',checked,'cacti,',edges,'single-edge deletions, stability',counts)
    rng=random.Random(391221)
    for k in range(300):
        G=nx.Graph();G.add_node(0)
        while len(G)<12:
            root=rng.choice(list(G));s=min(rng.choice([1,1,2,3,4]),12-len(G));new=list(range(len(G),len(G)+s));nx.add_path(G,[root]+new)
            if s>=2:G.add_edge(new[-1],root)
        M,ds=majority(G);assert M==maxclasses(G)
        for e,d in ds.items():
            H=G.copy();H.remove_edge(*e);assert maxclasses(H)==M+d
        if ds and all(ds.values()):assert all(d==1 for d in ds.values())
    print('random 300 cacti of order 12: all original and deletion values agree')
