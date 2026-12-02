"""Exact finite diagnostics for pure-transition-cover-agent38.md (NetworkX)."""
from itertools import product
from collections import Counter
import networkx as nx

def embedding_data(G):
    planar, emb = nx.check_planarity(G)
    assert planar and nx.is_bipartite(G) and nx.is_connected(G)
    assert all(G.degree(v) == 3 for v in G)
    colors = nx.bipartite.color(G)
    if colors[next(iter(G))]:
        colors = {v: 1-c for v,c in colors.items()}
    return colors, {v: tuple(emb.neighbors_cw_order(v)) for v in G}

def perm(u,v,label,h,color,order,alternate=False):
    iu,iv = order[u].index(v),order[v].index(u)
    if label == 0:
        j = 1 if color[u] == 0 else h
        return 1+3*(j-1)+iv
    j,s=divmod(label-1,3); j+=1
    if s==iu:
        j += 1 if color[u]==0 else -1
        return 0 if not 1<=j<=h else 1+3*(j-1)+iv
    d=(s-iu)%3
    if alternate: d=3-d
    return 1+3*(j-1)+(iv+d)%3

def encode(G,height,h,color,order):
    if any((height[v]%2)!=color[v] for v in G):
        height={v:2*h+1-i for v,i in height.items()}
    assert all(height[v]%2==color[v] for v in G)
    labels={}
    for v in G:
        i=height[v]
        if i in (0,2*h+1): labels[v]=0
        else:
            j=(i+1)//2
            s,=[s for s,w in enumerate(order[v]) if height[w]-i==(1 if color[v]==0 else -1)]
            labels[v]=1+3*(j-1)+s
    return labels

def decode(labels,h,color):
    return {v:(0 if color[v]==0 else 2*h+1) if s==0 else
            2*((s-1)//3+1)-color[v] for v,s in labels.items()}

def valid_height(G,height,h,color):
    for v in G:
        i=height[v]
        if not (0<=i<=2*h+1 and i%2==color[v]): return False
        f=3 if i==0 else 0 if i==2*h+1 else 1 if i%2==0 else 2
        if sum(height[w]==i+1 for w in G[v])!=f: return False
        if any(abs(height[w]-i)!=1 for w in G[v]): return False
    return True

def defects(G,labels,h,color,order):
    ans=[]
    for u,v in G.edges():
        a=perm(u,v,labels[u],h,color,order)
        b=perm(u,v,labels[u],h,color,order,True)
        assert labels[v] in (a,b)
        if labels[v]!=a: ans.append((u,v))
    return ans

def sections(G,h,color,order):
    visited=set(); result=[]
    for v in G:
        for s in range(3*h+1):
            if (v,s) in visited: continue
            todo=[(v,s)]; visited.add((v,s)); comp=[]
            while todo:
                u,t=todo.pop(); comp.append((u,t))
                for w in G[u]:
                    state=w,perm(u,w,t,h,color,order)
                    if state not in visited:
                        visited.add(state); todo.append(state)
            if len(comp)==len(G):
                labels=dict(comp)
                assert len(labels)==len(G)
                assert valid_height(G,decode(labels,h,color),h,color)
                assert not defects(G,labels,h,color,order)
                result.append(labels)
    return result

def turns(word):
    n=len(word)
    return sum(word[i]!=word[(i+1)%n] for i in range(n))

def rotation(side,cut):
    n=len(side); seq=[(cut+i)%n for i in range(n)]
    return [i%2 for i in seq if side[i]==0]+[i%2 for i in reversed(seq) if side[i]==1]

def rotation_bound(maxlen=16):
    checked=0
    for n in range(4,maxlen+1,2):
        for side in product((0,1),repeat=n):
            D=n-turns(side); T=max(turns(rotation(side,c)) for c in range(n))
            assert T==D if len(set(side))==1 else T>=D+2
            checked+=1
    return checked

def sharp(h,a):
    m=3*a; G=nx.Graph(); typ={}
    for i in range(m):
        for k in range(h):
            v=2*(k*m+i); G.add_edge(v,v+1); G.add_edge(v+1,2*(k*m+(i+1)%m)); typ[v]=2*k+1;typ[v+1]=2*k+2
        for k in range(h-1): G.add_edge(2*(k*m+i)+1,2*((k+1)*m+i))
    word=[i for i in range(a-1) for _ in range(2)]+[a-1]*3+list(range(a-2,-1,-1))
    for i,j in enumerate(word):
        u=2*h*m+j;v=2*h*m+a+j;G.add_edge(u,2*i);G.add_edge(v,2*((h-1)*m+i)+1);typ[u]=0;typ[v]=2*h+1
    return G,typ

def switch(k,reflected=False):
    m=24*k; G=nx.Graph(); E=[]
    for t in range(m):
        for s in (0,1): E.append((2*t+s,2*((t+1)%m)+s))
        if t%4!=2: E.append((2*t,2*t+1))
    for s in (0,1):
        for g in range(k):
            b=2*m+4*(s*k+g);root=b+3
            for j in range(3): E += [(b+j,2*(24*g+8*j+2)+s),(b+j,2*(24*g+8*j+6)+s),(b+j,root)]
    G.add_edges_from(E); i={}
    for t in range(m):
        a=min(t%8,8-t%8)
        if reflected: a=4-a
        i[2*t]=a;i[2*t+1]=a+1
    for s in (0,1):
        for g in range(k):
            b=2*m+4*(s*k+g)
            for j in range(3):i[b+j]=1 if s==0 else 4
            i[b+3]=0 if s==0 else 5
    return G,i

def check_instance(G,height,h):
    color,order=embedding_data(G); labels=encode(G,height,h,color,order); height=decode(labels,h,color)
    assert valid_height(G,height,h,color)
    for u,v in G.edges():
        for s in range(3*h+1):
            for alt in (False,True):
                assert perm(v,u,perm(u,v,s,h,color,order,alt),h,color,order,alt)==s
    D=defects(G,labels,h,color,order)
    rings=nx.Graph(); rings.add_edges_from((u,v) for u,v in G.edges() if min(height[u],height[v])%2)
    b=0
    for C in nx.connected_components(rings):
        d=sum(u in C for u,v in D)
        assert d%2==0
        b+=d==len(C)
    a=len(G)//(6*h+2)
    assert len(D)<=4*a-4+2*b<=8*a-8
    pure=sections(G,h,color,order)
    assert (labels in pure)==(len(D)==0)
    return len(D),b,len(pure)

def holonomy():
    for h in range(2,31):
        R=lambda x: 0 if not x else 1+3*((x-1)//3)+x%3
        P=lambda x: 1 if not x else (0 if x==3*h-2 else x+3) if (x-1)%3==0 else x
        inv={P(x):x for x in range(3*h+1)}
        F=lambda x:R(inv[R(P(x))])
        sizes=Counter();seen=set()
        for s in range(3*h+1):
            if s in seen:continue
            cur=s;L=0
            while cur not in seen:seen.add(cur);L+=1;cur=F(cur)
            assert cur==s;sizes[L]+=1
        assert sizes=={2:2,3:h-1}
    print('holonomy h=2..30 PASS')

if __name__=='__main__':
    print('rotation words checked:',rotation_bound(),flush=True)
    for h in range(2,7):
        for a in range(1,6):
            G,i=sharp(h,a);out=check_instance(G,i,h)
            assert out[0]==0
        print('sharp radius',h,': 5 instances',flush=True)
    for k in range(1,5):
        for flip in (False,True):
            G,i=switch(k,flip)
            print('switch',k,flip,check_instance(G,i,2),flush=True)
    holonomy()
