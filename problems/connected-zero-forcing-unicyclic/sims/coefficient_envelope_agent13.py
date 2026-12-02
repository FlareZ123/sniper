"""Sharp f2 envelopes; Python 3 + networkx. Independent direct forcing replay."""
import random
from collections import Counter, defaultdict
from math import comb
import networkx as nx

def data(G):
    c=nx.cycle_basis(G)[0]; C=set(c)
    L=[v for v in G if G.degree(v)==1]
    return c,C,L,Counter(next(iter(G[v])) for v in L)

def formula(G):
    c,C,L,par=data(G);p=len(L)
    b=sum(G.degree(v)==2 for v in c)
    u=sum(G.degree(next(iter(G[v])))==2 and next(iter(G[v])) not in C for v in L)
    v=sum(G.degree(w)==3 and par[w]==1 for w in c)
    e=sum(G.degree(a)==G.degree(b)==2 for a,b in zip(c,c[1:]+c[:1])) if len(c)>=4 else 0
    return comb(p,2)-sum(comb(t,2) for t in par.values())+u+v+p*b+e

def brute(G):
    G=nx.convert_node_labels_to_integers(G);n=len(G);full=(1<<n)-1
    adj=[sum(1<<w for w in G[v]) for v in range(n)]
    ans=0
    for a in range(n):
        for b in range(a+1,n):
            white=(1<<a)|(1<<b);blue=full^white
            if not blue:continue
            q=blue&-blue;seen=0
            while q:
                bit=q&-q;q^=bit;seen|=bit
                q|=adj[bit.bit_length()-1]&blue&~seen
            if seen!=blue:continue
            while white:
                force=0
                for v in range(n):
                    if white>>v&1:continue
                    a2=adj[v]&white
                    if a2 and a2&(a2-1)==0:force|=a2
                if not force:break
                white^=force
            if not white:ans+=1
    return ans

def lower(p,n):
    if p==0:return n if n>=4 else 0
    if p==1:return 3
    if p==2:return 4
    if p==3:return 6
    return 2*p-1

def upper(p,n):
    if p==0:return lower(p,n)
    M=n-p
    vals=[]
    for s in range(1,min(p,M)+1):
        q,r=divmod(p,s);groups=[q+1]*r+[q]*(s-r)
        b=M-s
        vals.append(comb(p,2)-sum(comb(t,2) for t in groups)+groups.count(1)+p*b+(max(0,b-1) if M>=4 else 0))
    return max(vals)

def equality_min(G):
    c,C,L,par=data(G);p=len(L)
    if p<=1:return formula(G)==lower(p,len(G))
    groups=[];same_parent=True
    for root in c:
        W=set();todo=[root]
        while todo:
            v=todo.pop()
            if v in W:continue
            W.add(v)
            todo.extend(w for w in G[v] if w not in C and w not in W)
        leaves=[v for v in W if G.degree(v)==1]
        if leaves:
            groups.append(len(leaves))
            same_parent &= len({next(iter(G[v])) for v in leaves})==1
    groups=tuple(sorted(groups))
    if p==2:return len(c)==3 and groups==(2,) and same_parent
    if p==3:return len(c)==3 and same_parent
    return len(c)==3 and same_parent and (groups==(1,1,p-2) or p==5 and groups==(1,2,2))

def main():
    D=defaultdict(list);k=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<3 or G.number_of_edges()!=n or not nx.is_connected(G):continue
        p=sum(d==1 for _,d in G.degree());t=brute(G)
        assert t==formula(G)
        assert (t==lower(p,n))==equality_min(G)
        D[n,p].append(t);k+=1
    for (n,p),V in D.items():assert (min(V),max(V))==(lower(p,n),upper(p,n))
    print(k,'atlas unicyclic graphs,',len(D),'(n,p) cases passed')
    rng=random.Random(13)
    for _ in range(3000):
        n=rng.randrange(3,61);c=rng.randrange(3,n+1);G=nx.cycle_graph(c)
        for v in range(c,n):G.add_edge(v,rng.randrange(v))
        p=sum(d==1 for _,d in G.degree());t=formula(G)
        assert lower(p,n)<=t<=upper(p,n)
        assert (t==lower(p,n))==equality_min(G)
    print('3000 random structural bounds passed')
    cases=0
    for n in range(4,101):
        for p in range(1,n-2):
            M=n-p;vs=[]
            for s in range(1,min(p,M)+1):
                q,r=divmod(p,s);G=nx.cycle_graph(M);v=M
                for w in range(s):
                    for _ in range(q+(w<r)):G.add_edge(w,v);v+=1
                vs.append(formula(G))
            assert max(vs)==upper(p,n);cases+=1
    print(cases,'parameter pairs, explicit upper attainment checked')

if __name__=='__main__':main()
