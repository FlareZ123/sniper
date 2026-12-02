"""Exact gap-four boundary exclusion; Python 3 + networkx."""
from itertools import combinations
from collections import defaultdict
import networkx as nx

def coverdata(adj,k):
    n=len(adj);full=(1<<n)-1
    es=[(u,v) for u in range(n) for v in range(u+1,n) if adj[u]>>v&1]
    cs=[]
    for s in range(k+1):
        for c in combinations(range(n),s):
            m=sum(1<<v for v in c);outside=full^m
            if any(not (m>>u&1 or m>>v&1) for u,v in es):continue
            if any(not (adj[v]&outside) for v in c):continue
            cs.append(m)
    if not cs:return None
    cl=[]
    for u in range(n):
        mask=sum(1<<i for i,m in enumerate(cs) if not m>>u&1)
        if not mask:return None
        cl.append(mask)
    for u,v in combinations(range(n),2):
        if adj[u]>>v&1 or adj[u]&adj[v]:continue
        mask=sum(1<<i for i,m in enumerate(cs) if not m>>u&1 and not m>>v&1)
        if not mask:return None
        cl.append(mask)
    cl=list(set(cl));cl=[m for m in cl if not any(t!=m and t&m==t for t in cl)]
    return cs,cl

def cores(k):
    maxn=(k+2)**2//4;seen=defaultdict(list);count=0;good=0
    for c in range(k+1):
        es=list(combinations(range(c),2))
        for ee in range(1<<len(es)):
            adj0=[0]*c
            for i,(u,v) in enumerate(es):
                if ee>>i&1:adj0[u]|=1<<v;adj0[v]|=1<<u
            if any(adj0[u]&adj0[v] for u,v in es if adj0[u]>>v&1):continue
            masks=[m for m in range(1,1<<c) if not any(adj0[u]&m for u in range(c) if m>>u&1)]
            inds=[[j for j in range(c) if m>>j&1] for m in masks]
            def rec(i,left,ms,n):
                nonlocal count,good
                if i==len(masks):
                    if any(l==k for l in left):return
                    dg=[k-l for l in left]
                    if any(dg[u]+dg[v]<k for u,v in es if adj0[u]>>v&1):return
                    if any(t and any(dg[j]+len(ijs)<k for j in ijs) for ijs,t in zip(inds,ms)):return
                    count+=1
                    adj=adj0.copy();n0=c
                    for m,t in zip(masks,ms):
                        for _ in range(t):
                            adj.append(m)
                            for j in range(c):
                                if m>>j&1:adj[j]|=1<<n0
                            n0+=1
                    data=coverdata(adj,k)
                    if data is None:return
                    good+=1
                    g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from((u,v) for u in range(n) for v in range(u+1,n) if adj[u]>>v&1)
                    key=(n,tuple(sorted(d for _,d in g.degree())))
                    if any(nx.is_isomorphic(g,h) for h,_ in seen[key]):return
                    seen[key].append((g,data));return
                ijs=inds[i]
                for t in range(min(maxn-n,min(left[j] for j in ijs))+1):
                    ls=left.copy()
                    for j in ijs:ls[j]-=t
                    rec(i+1,ls,ms+[t],n+t)
            rec(0,[k-a.bit_count() for a in adj0],[],c)
        print('c',c,'valid labeled reps',count,'good',good,'unique',sum(map(len,seen.values())),flush=True)
    if k==4:assert (count,good,sum(map(len,seen.values())))==(32257,3617,64)
    return [v for vals in seen.values() for v in vals]

def fams(g,data):
    cs,cl=data
    required=0
    for m in cl:
        if m.bit_count()==1:required|=m
    optional=((1<<len(cs))-1)^required
    m=optional
    while True:
        mask=m|required
        if mask and all(mask&t for t in cl):yield [frozenset(v for v in g if cs[i]>>v&1) for i in range(len(cs)) if mask>>i&1]
        if not m:break
        m=(m-1)&optional

def full(g,fam):
    G=g.copy();n=len(g);X=n;G.add_node(X)
    for i,c in enumerate(fam,n+1):G.add_node(i);G.add_edge(i,X);G.add_edges_from((i,b) for b in g if b not in c)
    return G

def quotient(g):
    reps={}
    for v in g:reps.setdefault(frozenset(g[v]),v)
    return g.subgraph(reps.values()).copy()

def graph(word,mask):
    n=len(word);g=nx.Graph();g.add_nodes_from(range(n))
    for i,c in enumerate(word):
        for j in range(i+1,n):
            if word[j]==(c+1)%3:g.add_edge(i,j)
    outer=[i for i in range(8) if mask>>i&1]
    for i in outer:
        g.add_node(n+i)
        if i<6:
            for j,c in enumerate(word):
                if c==i%3:g.add_edge(j,n+i)
        for j in outer:
            if i>=j:continue
            if (i<3 and 3<=j<6 and i!=j%3) or (i<3 and j==6) or (3<=i<6 and j==7) or (i==6 and j==7):g.add_edge(n+i,n+j)
    return g

def templates(n):
    refs=defaultdict(list)
    for h in range(2,n+1):
        if h%3==2:
            g=quotient(graph([j%3 for j in range(h)],0));refs[len(g)].append(g)
        if h>=4 and h%3:
            for m in (127,255):
                g=quotient(graph([j%3 for j in range(h)],m));refs[len(g)].append(g)
    return refs

def degree_certificate(g,fam,k):
    n=len(g);d=[g.degree[v] for v in range(n)]
    rmin=max([k+1,n-k+1]+[2*k-len(c) for c in fam])
    O=[((1<<n)-1)^sum(1<<v for v in c) for c in fam]
    for M in range(1,1<<n):
        A=M.bit_count();base=[(M&o).bit_count() for o in O];rhs=sum(d[v] for v in range(n) if M>>v&1)
        for extra in [-1]+[v for v in range(n) if M>>v&1]:
            Aa=A+(extra>=0);a=[x+(extra>=0 and o>>extra&1) for x,o in zip(base,O)];R=rhs+(d[extra] if extra>=0 else 0)
            for upper in range(-1,n):
                Bb=int(upper>=0);a2=[x-(upper>=0 and o>>upper&1) for x,o in zip(a,O)];R2=R-(k+d[upper] if upper>=0 else 0)
                for lam in range(max(a2,default=0),(Aa-2*Bb)//2+1):
                    p=[lam-x for x in a2];rp=Aa-2*Bb-2*lam
                    z=R2-k*lam-sum(p)-rp*rmin
                    if z<0:
                        assert min(p)>=0 and rp>=0
                        return M,extra,upper,lam,z
    return None

def run(k=4):
    gs=cores(k);refs=templates(1+(k+2)**2//4+2**k)
    n=good=d2=exc=0
    for g,data in gs:
        for fam in fams(g,data):
            n+=1;q=quotient(full(g,fam))
            if any(nx.is_isomorphic(q,h) for h in refs[len(q)]):good+=1;continue
            if any(all(len(set(q[v])&set(S))==2 for v in q) for S in combinations(q,6)):d2+=1;continue
            cert=degree_certificate(g,fam,k)
            assert cert is not None, (sorted(g.edges()),fam)
            exc+=1
    print(n,good,d2,exc,0)
    if k==4:assert (n,good,d2,exc)==(187,46,111,30)
if __name__=='__main__':run()
