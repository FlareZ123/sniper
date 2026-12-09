from itertools import combinations
from collections import defaultdict
import networkx as nx

def make(n,es):
    g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from(es);return g

# Complete surviving F list; see matching bound and elementary connected-case proof.
TABLE=[
 ('empty',0,[],1,2,1),
 ('P3',3,[(0,1),(0,2)],1,5,2),
 ('star3',4,[(0,1),(0,2),(0,3)],1,5,2),
 ('C4',4,[(0,2),(0,3),(1,2),(1,3)],1,5,2),
 ('K23',5,[(i,j) for i in range(2) for j in range(2,5)],1,5,2),
 ('K33',6,[(i,j) for i in range(3) for j in range(3,6)],1,5,2),
 ('P4',4,[(0,3),(1,2),(1,3)],1,8,3),
 ('C4leaf',5,[(0,3),(0,4),(1,2),(1,3),(1,4)],1,8,3),
 ('T5',5,[(0,4),(1,2),(1,3),(1,4)],1,8,3),
 ('doubleStar',6,[(0,1),(0,2),(0,3),(1,4),(1,5)],1,8,3),
 ('K23leaf',6,[(0,5),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5)],1,8,3),
 ('C4adjacentLeaves',6,[(0,5),(1,4),(1,5),(2,3),(2,4),(2,5)],1,11,4),
 ('C5',5,[(i,(i+1)%5) for i in range(5)],11,11,0),
 ('P5',5,[(0,2),(0,4),(1,3),(1,4)],2,0,0),
 ('T6',6,[(0,4),(1,5),(2,3),(2,4),(2,5)],4,0,0),
]

def covers(g,k=3):
    return [frozenset(c) for s in range(k+1) for c in combinations(g,s) if all(u in c or v in c for u,v in g.edges()) and all(any(y not in c for y in g[x]) for x in c)]

def families(g,k=3):
    cs=covers(g,k)
    for s in range(1,len(cs)+1):
        for fam in combinations(cs,s):
            if set.intersection(*(set(c) for c in fam)):continue
            if any(not any(u not in c and v not in c for c in fam) for u,v in combinations(g,2) if not g.has_edge(u,v) and not set(g[u])&set(g[v])):continue
            yield fam

def full(g,fam):
    G=g.copy();n=len(g);X=n;G.add_node(X)
    for i,c in enumerate(fam,n+1):G.add_node(i);G.add_edge(i,X);G.add_edges_from((i,b) for b in g if b not in c)
    return G

def quotient(g,m=None):
    reps={}
    for v in g:reps.setdefault(frozenset(g[v]),[]).append(v)
    h=g.subgraph([vs[0] for vs in reps.values()]).copy()
    if m is not None:
        for vs in reps.values():h.nodes[vs[0]]['w']=sum(m[v] for v in vs)
    return h

def mtf(g):
    return len(g)>=2 and not any(nx.triangles(g).values()) and all(g.has_edge(u,v) or set(g[u])&set(g[v]) for u,v in combinations(g,2))

def comp(total,n):
    if n==1:
        if total>=1:yield (total,)
        return
    for a in range(1,total-n+2):
        for tail in comp(total-a,n-1):yield (a,)+tail

def weights(g,fam,r):
    if r+3-len(g)<1 or any(r+3-len(c)>2*r-3 for c in fam):return
    for w in comp(2*r-3,len(fam)):
        if all(r<=g.degree[v]+sum(a for a,c in zip(w,fam) if v not in c)<=2*r-3 for v in g):yield w

def check():
    gs={name:make(n,es) for name,n,es,*_ in TABLE};keys=defaultdict(list)
    for name,g in gs.items():keys[(len(g),tuple(sorted(d for _,d in g.degree())))].append((name,g))
    labeled=0;surv=0;hits=set();Ffamilies={}
    for n in range(7):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            g=make(n,[e for j,e in enumerate(es) if mask>>j&1]);labeled+=1
            if any(d==0 or d>3 for _,d in g.degree()) or any(nx.triangles(g).values()) or any(g.degree[u]+g.degree[v]<3 for u,v in g.edges()):continue
            if next(families(g),None) is None:continue
            surv+=1
            match=[name for name,h in keys[(n,tuple(sorted(d for _,d in g.degree())))] if nx.is_isomorphic(g,h)]
            assert len(match)==1,(n,mask,match)
            hits.update(match)
    assert hits==set(gs)
    for name,n,es,ct,qn,d in TABLE:
        g=gs[name];fs=list(families(g));assert len(fs)==ct;Ffamilies[name]=fs
        if d:
            for fam in fs:
                q=quotient(full(g,fam));assert mtf(q) and len(q)==qn and all(t==d for _,t in q.degree()),name
        elif name=='C5':
            q=quotient(full(g,covers(g)));assert mtf(q) and sorted(t for _,t in q.degree())==[3]*5+[4]*5+[5]
    print('PASS',labeled,'labeled F graphs,',surv,'surviving labeled F,',sum(map(len,Ffamilies.values())),'canonical families')
    tests=0;cases=0
    for r in range(4,13):
        extrem=[]
        for name,g in gs.items():
            for fam in Ffamilies[name]:
                for w in weights(g,fam,r):
                    tests+=1
                    if name=='C5':assert r==4 and len(fam)==5 and w==(1,)*5
                    if name not in ('P5','T6'):continue
                    A=dict(zip(fam,w));W=lambda x:A.get(frozenset(x),0)
                    if name=='P5':assert (W((0,1)),W((0,3,4)),W((1,2,4)),W((2,3,4)))==(r-2,1,1,r-3)
                    else:
                        a,b,c,d,e=map(W,[(0,1,2),(0,2,5),(1,2,4),(3,4,5),(2,4,5)])
                        assert a in (r-4,r-3) and b==c==r-2-a and d in (r-3,r-2) and e==a+1-d and e>=0
                    q=full(g,fam);assert mtf(q)
                    assert any(all(len(set(q[v])&set(S))==2 for v in q) for S in combinations(q,6))
                    m=[1]*len(g)+[r+3-len(g)]+list(w);h=quotient(q,m)
                    assert not any(nx.is_isomorphic(h,H,node_match=lambda a,b:a==b) for H in extrem)
                    extrem.append(h);cases+=1
        assert len(extrem)==4,(r,len(extrem))
    print('PASS',tests,'feasible weight vectors,',cases,'pairwise distinct extremizers across r=4..12')
if __name__=='__main__':check()
