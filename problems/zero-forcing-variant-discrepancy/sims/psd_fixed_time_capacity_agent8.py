"""Exact diagnostics for fixed-fast-time serial PSD capacity.
Run with --atlas for NetworkX graph atlas tests; no finite test is a proof premise.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations
import argparse

def prodcap(m,t):
    q,r=divmod(m,t)
    return (q+1)**(t-r)*(q+2)**r

def pivots(hubs,t):
    q,r=divmod(len(hubs),t);levels=[];j=0
    for d in range(t):
        a=q+(d<r);levels.append(hubs[j:j+a]);j+=a
    def rec(d):
        if d==t:return []
        tail=rec(d+1);out=list(tail)
        for h in levels[d]:out.extend([h]+tail)
        return out
    out=rec(0);assert len(out)==prodcap(len(hubs),t)-1
    return out

def family(k,t):
    p=k-2;assert p>=3 and t>=1
    z,w=p,p+1;adj=[set() for _ in range(k)];S=set(range(k));T=set();blocks={};attachment={}
    def edge(a,b):adj[a].add(b);adj[b].add(a)
    def block(name,attachments,cycle=False):
        V=[]
        for aa in attachments:
            v=len(adj);adj.append(set());V.append(v);attachment[v]=tuple(aa)
            for u in aa:edge(u,v)
        for u,v in zip(V,V[1:]):edge(u,v)
        if cycle:edge(V[-1],V[0])
        blocks[name]=V;return V
    for i,j in combinations(range(p),2):edge(i,j)
    edge(z,w)
    def path(name,first,interior,last):
        return block(name,[(first,)]+[(x,) for x in pivots(list(interior),t)]+[tuple(last)])
    T.add(block('h',[(0,)])[0])
    for i in range(p-1):T.add(path('P'+str(i+1),i,range(i),(i+1,))[0])
    T.add(path('Q0',p-1,range(1,p-1),(0,z,w))[0])
    path('Q1',0,range(2,p),(1,z,w))
    T.add(block('Q2',[(0,z,w),(1,)]+[(x,) for x in pivots(list(range(3,p)),t)]+[(2,z,w)],True)[0])
    for i in range(2,p-1):path('Q'+str(i+1),i,range(i+2,p),(i+1,z,w))
    block('Q'+str(p),[(p-1,z)])
    n=len(adj);assert len(T)==k
    assert n==3*p+4+2*sum(prodcap(m,t) for m in range(p-1))+prodcap(p-2,t)
    return adj,S,T,blocks,attachment

def components(adj,W):
    todo=set(W)
    while todo:
        v=todo.pop();C={v};stack=[v]
        while stack:
            u=stack.pop();new=adj[u]&todo;todo-=new;C|=new;stack.extend(new)
        yield C

def psd(adj,S):
    W=set(range(len(adj)))-S;j=0
    while W:
        F={}
        for C in components(adj,W):
            nbr=set().union(*(adj[v] for v in C))-W
            for u in nbr:
                nn=adj[u]&C
                if len(nn)==1:F[next(iter(nn))]=u
        if not F:return None
        W-=F.keys();j+=1
    return j

def serial(adj,T):
    n=len(adj);W=set(range(n))-T;B=set(T)
    cnt=[len(a&W) for a in adj];ready={u for u in B if cnt[u]==1};steps=[]
    while W:
        v0=next(iter(W));seen={v0};todo=[v0]
        while todo:
            x=todo.pop();new=(adj[x]&W)-seen;seen|=new;todo.extend(new)
        assert len(seen)==len(W)
        targets={next(v for v in adj[u] if v in W):u for u in ready}
        assert len(targets)==1
        v,u=next(iter(targets.items()));steps.append((u,v));W.remove(v);B.add(v)
        for x in adj[v]:
            cnt[x]-=1
            if x in B:
                if cnt[x]==1:ready.add(x)
                else:ready.discard(x)
        if cnt[v]==1:ready.add(v)
    return steps

def inverse(A):
    n=len(A);M=[list(map(Q,row))+[Q(i==j) for j in range(n)] for i,row in enumerate(A)]
    for j in range(n):
        b=M[j][j];assert b>0
        M[j]=[x/b for x in M[j]]
        for i in range(n):
            if i==j:continue
            b=M[i][j]
            if b:M[i]=[x-b*y for x,y in zip(M[i],M[j])]
    return [r[n:] for r in M]

def gram_certificate(adj,S,blocks,attachment):
    k=len(S);p=k-2;z,w=p,p+1
    inv={name:inverse([[4 if u==v else -int(v in adj[u]) for v in V] for u in V]) for name,V in blocks.items()}
    B={v:{s:Q(1) for s in aa} for v,aa in attachment.items()}
    term0,term1=blocks['Q0'][-1],blocks['Q1'][-1]
    lam=inv['Q0'][-1][-1]/inv['Q1'][-1][-1]
    B[term1][w]=-lam
    for v in blocks['Q2']:
        if w in B[v]:B[v][w]=Q(2)
    def cross(name,i,j):
        V=blocks[name];A=inv[name]
        return sum(A[a][b]*B[u].get(i,0)*B[v].get(j,0) for a,u in enumerate(V) if i in B[u] for b,v in enumerate(V) if j in B[v])
    eps=cross('Q2',p-1,z);B[blocks['Q'+str(p)][0]][z]=min(Q(1),eps)
    for i in range(p):
        alpha=sum(cross(name,i,z) for name in blocks if name not in ('Q0','Q1'))
        gamma=sum(cross(name,i,w) for name in blocks if name not in ('Q0','Q1'))
        assert 0<alpha<gamma
        a=cross('Q0',i,z);b=cross('Q1',i,z);assert a>0 and b>0
        x=-(lam*alpha+gamma)/((1+lam)*a);y=(gamma-alpha)/((1+lam)*b)
        for v in blocks['Q0']:
            if i in B[v]:B[v][i]*=x
        for v in blocks['Q1']:
            if i in B[v]:B[v][i]*=y
    for i,j in combinations(range(k),2):
        v=sum(cross(name,i,j) for name in blocks)
        assert bool(v)==(j in adj[i])
    assert all(v for r in B.values() for v in r.values())

def run_bound(k,t,m,l):
    M=m+2*l;err=0 if t==1 else 4*(t-1)*l*(M+l)*(M+1)**(t-2)
    return prodcap(M,t)-1+(l-1)*(prodcap(M,t-1)-1 if t>1 else 0)+err+l

def check_local(adj,S,T,t):
    k=len(S);n=len(adj);st=serial(adj,T)
    birth={v:0 for v in T};end={v:n-k+1 for v in range(n)}
    for i,(u,v) in enumerate(st,1):birth[v]=i;end[u]=i
    Cid={v:ci for ci,C in enumerate(components(adj,set(range(n))-S)) for v in C}
    pred={v:u for u,v in st};ls=defaultdict(int)
    for v in Cid:
        if v not in pred or pred[v] in S:ls[Cid[v]]+=1
    assert sum(ls.values())<=2*k
    B=set(T);U=set();run=[];runs=0
    def flush():
        nonlocal run,runs
        if not run:return
        i0,u0,v0=run[0];i1,_,_=run[-1];C=Cid[v0];l=ls[C]
        assert all(Cid[u]==Cid[v]==C for _,u,v in run)
        W={v for v in Cid if Cid[v]==C and birth[v]>=i0 and end[v]<=i1}
        boundary={v for v in Cid if Cid[v]==C and v not in W and birth[v]<=i1 and end[v]>=i0}
        a=len(B&S);j=len(U&S);m=a-j;A=(B&S)-U
        assert len(boundary)<=2*l and len(run)-len(W)<=l
        assert all((adj[v]-W)<=(A|boundary) for v in W)
        assert len(run)<=run_bound(k,t,m,l)
        runs+=1;run=[]
    for i,(u,v) in enumerate(st,1):
        if u in S or v in S:flush()
        else:run.append((i,u,v))
        B.add(v);U.add(u)
    flush();return runs

def checks(atlas=False):
    for t in range(1,7):
        for m in range(61):
            assert prodcap(m,t)==max((1+f)*(prodcap(m-f,t-1) if t>1 else 1) for f in range(m+1))
    schedules=certs=runs=0
    for t in range(1,5):
        for k in range(5,15 if t<3 else 11):
            adj,S,T,blocks,attachment=family(k,t);assert psd(adj,S)<=t
            runs+=check_local(adj,S,T,t);schedules+=1
            if k<=7 and t<=3:gram_certificate(adj,S,blocks,attachment);certs+=1
    print('family schedules:',schedules,'exact Gram certificates:',certs,'local runs:',runs,'PASS')
    if atlas:
        import networkx as nx
        pairs=graphs=aruns=0
        for G in nx.graph_atlas_g():
            n=len(G)
            if not n:continue
            adj=[set(G[u]) for u in range(n)]
            for k in range(1,n):
                seeds=[]
                for X in combinations(range(n),k):
                    X=set(X);t=psd(adj,X)
                    if t is not None:seeds.append((X,t))
                if seeds:break
            else:continue
            slow=[T for T,t in seeds if t==n-k]
            if not slow:continue
            graphs+=1
            for S,t in seeds:
                for T in slow:aruns+=check_local(adj,S,T,t);pairs+=1
        print('atlas graphs:',graphs,'pairs:',pairs,'internal runs:',aruns,'PASS')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--atlas',action='store_true');checks(p.parse_args().atlas)
