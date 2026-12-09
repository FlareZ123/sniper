"""Exact replay of short-path wrap repair. Python 3 + networkx."""
from collections import defaultdict
from itertools import combinations
from pathlib import Path
import runpy
import random
import networkx as nx
_dep=runpy.run_path(str(Path(__file__).with_name("check-split-core-agent51.py")))
Edge, solve, incidences=(_dep[k] for k in ("Edge","solve","incidences"))


def repair(V,E,m,A,P,R,r):
    """Return tested partition and numbers of initial wraps, cycles, swaps."""
    assert r>=3
    slack=(r-2)//6;delta=slack+1;minimum=r-slack-2
    assert all(x>=minimum for x in m.values())
    A={k:list(x) for k,x in A.items()}
    def H(v):return (None,v,0)
    def arm(p):return [(p[0],p[1],d) for d in range(1,A[p[0]][p[1]]+1)]
    bins=defaultdict(list);ties={}
    D=r+(r-2)//6
    for v in V:
        for p,q in P[v]:
            s=arm(p)+arm(q)
            if s:bins[v].append(set(s))
        a=sorted([arm(p) for p in R[v]],key=len,reverse=True)
        if sum(map(len,a))==r-1:bins[v].append(set([H(v)]+sum(a,[])))
        else:
            h=[H(v)]+a[0];need=r-len(h);rest=[]
            for b in a[:0:-1]:
                take=min(need,len(b));h+=b[:take];rest+=b[take:];need-=take
            assert not need and len(h)==len(rest)==r
            bins[v]+=[set(h),set(rest)]
            if len(a[0])==len(a[1]):
                ties[v]={tuple(a[0][0][:2]):tuple(a[2][0][:2]),tuple(a[1][0][:2]):tuple(a[2][0][:2])}
    W=nx.Graph();W.add_nodes_from(V)
    for k,e in E.items():
        if sum(A[k])>m[k]:
            assert sum(A[k])==m[k]+r and min(A[k])>=r-delta
            W.add_edge(e.u,e.v,k=k)
    nwrap=W.number_of_edges();ncycle=nswap=0
    def containing(v,p):
        z=set(arm(p));assert z
        return next(b for b in bins[v] if z<=b)
    def token(v,k):return (k,0 if E[k].u==v else 1)
    while True:
        try:cyc=nx.find_cycle(W)
        except nx.NetworkXNoCycle:break
        ncycle+=1
        for i,(v,w) in enumerate(cyc):
            prev=cyc[i-1][0];assert cyc[i-1][1]==v
            p=token(v,W[v][w]['k']);q=token(v,W[prev][v]['k'])
            bp,bq=containing(v,p),containing(v,q);assert bp is not bq
            s=(bp|bq)-set(arm(p))-set(arm(q))
            A[p[0]][p[1]]+=delta-r;A[q[0]][q[1]]-=delta
            s.update(arm(p));s.update(arm(q));assert len(s)==r
            bins[v].remove(bp);bins[v].remove(bq);bins[v].append(s)
        W.remove_edges_from(cyc)
    def critical(v,k):
        p=token(v,k);return A[p[0]][p[1]]==r-1 or p in ties.get(v,{})
    F=nx.Graph();F.add_nodes_from(V)
    for u,v,dat in W.edges(data=True):
        k=dat['k']
        if m[k]==minimum and critical(u,k) and critical(v,k):F.add_edge(u,v,k=k)
    ndeep=0
    for C in nx.connected_components(F):
        root=min(C)
        for v,w in nx.bfs_edges(F,root):
            p=token(w,F[v][w]['k']);b=containing(w,p)
            if H(w) not in b:
                h=next(z for z in bins[w] if H(w) in z)
                d=r-A[p[0]][p[1]]
                if d==1:
                    singleton,=b-set(arm(p));assert singleton[2]==1
                    b.remove(singleton);b.add(H(w));h.remove(H(w));h.add(singleton)
                else:
                    q=ties[w][p]
                    prefix={(q[0],q[1],j) for j in range(1,d)}
                    suffix={(q[0],q[1],j) for j in range(d,2*d)}
                    assert prefix<=h and b-set(arm(p))==suffix
                    h.difference_update(prefix|{H(w)});h.update(suffix)
                    b.difference_update(suffix);b.update(prefix|{H(w)})
                    ndeep+=1
                nswap+=1
    G=nx.Graph();G.add_nodes_from(V);paths={};amap={};parts=[];nxt=max(V)+1
    for k,e in E.items():
        p=list(range(nxt,nxt+m[k]));nxt+=m[k];paths[k]=p
        nx.add_path(G,[e.u]+p+[e.v])
        if W.has_edge(e.u,e.v):continue
        a,b=A[k];assert a+b<=len(p)
        for d in range(1,a+1):amap[k,0,d]=p[d-1]
        for d in range(1,b+1):amap[k,1,d]=p[-d]
        mid=p[a:len(p)-b];assert len(mid)%r==0
        parts.extend(set(mid[i:i+r]) for i in range(0,len(mid),r))
    for v in V:amap[H(v)]=v
    for u,v,dat in W.edges(data=True):
        k=dat['k'];p=token(u,k);q=token(v,k)
        b,c=containing(u,p),containing(v,q)
        if F.has_edge(u,v):assert H(u) in b or H(v) in c
        M=lambda s,v:max((z[2] for z in s),default=0)
        assert m[k]+1+M(b-set(arm(p)),u)+M(c-set(arm(q)),v)<=D
        s=(b|c)-set(arm(p))-set(arm(q))
        parts.append(set(paths[k])|{amap[z] for z in s})
        bins[u].remove(b);bins[v].remove(c)
    for v in V:parts.extend({amap[z] for z in b} for b in bins[v])
    flat=[z for b in parts for z in b]
    assert sorted(flat)==sorted(G) and all(len(b)==r for b in parts)
    for b in parts:
        if D==r:
            if not nx.is_connected(G.subgraph(b)):
                adjacent=set().union(*(set(G[v]) for v in b))-b
                assert any(nx.is_connected(G.subgraph(b|{u})) for u in adjacent)
        else:
            for v in b:assert b<=set(nx.single_source_shortest_path_length(G,v,cutoff=D))
    return nwrap,ncycle,nswap,ndeep


def main():
    rng=random.Random(5112011024);total=[0,0,0,0];tested=0
    for z in range(150):
        n=rng.randrange(3,18);r=rng.randrange(3,37)
        if z%3==0:
            g=nx.Graph();g.add_nodes_from(range(n));i=1
            while i+1<n:
                k=min(rng.randrange(2,5),n-i);a=rng.randrange(i)
                nx.add_cycle(g,[a]+list(range(i,i+k)));i+=k
            if i<n:
                a,b=rng.sample(range(i),2);g.add_edges_from([(a,i),(i,b)])
        else:
            g=nx.cycle_graph(n)
            for u,v in combinations(range(n),2):
                if rng.random()<(.45 if z%3==1 else .13):g.add_edge(u,v)
        E={k:Edge(u,v,(rng.randrange(r-(r-2)//6-2,r) if rng.random()<.75 else rng.randrange(r))) for k,(u,v) in enumerate(g.edges())}
        e=E[0];E[0]=Edge(e.u,e.v,(-n-sum(x.t for k,x in E.items() if k))%r)
        A,P,R=solve(set(g),E,r)
        m={k:(e.t if e.t>=r-(r-2)//6-2 else r+e.t) for k,e in E.items()}
        counts=repair(set(g),E,m,A,P,R,r)
        total=[a+b for a,b in zip(total,counts)];tested+=1
    for n in range(7,10):
        g=nx.Graph();g.add_nodes_from(range(n))
        for d in (1,2,3):g.add_edges_from((v,(v+d)%n) for v in range(n))
        for r in range(3,21):
            E={k:Edge(u,v,0) for k,(u,v) in enumerate(g.edges())}
            I=incidences(E);A={k:[None,None] for k in E};P={};R={}
            for v in g:
                cyc=[p for p in I[v] if (E[p[0]].end(1-p[1])-v)%n in (1,n-1)]
                other=[p for p in I[v] if p not in cyc];assert len(cyc)==2 and len(other)==4
                for p,x in zip(cyc+other,[r-1,r-1,1,1,r-1,0]):A[p[0]][p[1]]=x
                P[v]=list(zip(cyc,other[:2]));R[v]=tuple(other[2:])
            E={k:Edge(e.u,e.v,sum(A[k])%r) for k,e in E.items()}
            m={k:(r-2 if (e.v-e.u)%n in (1,n-1) else r+e.t) for k,e in E.items()}
            counts=repair(set(g),E,m,A,P,R,r)
            assert counts[1]>=1
            total=[a+b for a,b in zip(total,counts)];tested+=1
    for z in range(150):
        n=rng.randrange(5,16);r=rng.randrange(8,38);slack=(r-2)//6
        g=nx.cycle_graph(n)
        for u,v in combinations(range(n),2):
            if rng.random()<.4:g.add_edge(u,v)
        E={k:Edge(u,v,0) for k,(u,v) in enumerate(g.edges())}
        I=incidences(E);A={k:[None,None] for k in E};P={};R={}
        for v in g:
            seq=list(I[v]);rng.shuffle(seq)
            size=2+(len(seq)%2);R[v]=tuple(seq[-size:]);seq=seq[:-size]
            P[v]=list(zip(seq[::2],seq[1::2]))
            for p,q in P[v]:
                d=rng.randrange(1,slack+2);A[p[0]][p[1]]=r-d;A[q[0]][q[1]]=d
            if size==2:vals=(r-1,0)
            else:
                d=rng.randrange(1,slack+2);vals=(r-d,r-d,2*d-1)
            for p,x in zip(R[v],vals):A[p[0]][p[1]]=x
        E={k:Edge(e.u,e.v,sum(A[k])%r) for k,e in E.items()}
        m={k:(e.t if e.t>=r-slack-2 and rng.random()<.9 else r+e.t) for k,e in E.items()}
        counts=repair(set(g),E,m,A,P,R,r)
        total=[a+b for a,b in zip(total,counts)];tested+=1
    print('full partitions',tested,'initial wraps',total[0],'cycle cancellations',total[1],'hub swaps',total[2],'deep swaps',total[3])

if __name__=='__main__':main()
