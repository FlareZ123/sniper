#!/usr/bin/env python3
"""Finite small-quartic-component charge census for k=8.
Analytic inequalities cover larger components, so only 12 orders are needed.
All graph generation and tail profiles exhaustive; WL only exact-iso bucket.
"""
from collections import defaultdict, Counter
from itertools import combinations,product
import networkx as nx
from cubic8_50 import longest

K=8

def gen():
    gs=[nx.empty_graph(1)]
    for n in range(1,13):
        yield gs
        if n==12:break
        buckets=defaultdict(list)
        for g in gs:
            # Adding a new neighbor to an existing path of order 7 is forbidden.
            L=longest(g)
            avail=[i for i in range(n) if g.degree(i)<4 and max(L[i])<7]
            for k in range(1,min(4,len(avail))+1):
                for ns in combinations(avail,k):
                    h=g.copy();h.add_node(n);h.add_edges_from((n,i) for i in ns)
                    if max(map(max,longest(h)))>=8:continue
                    key=nx.weisfeiler_lehman_graph_hash(h,iterations=4)
                    if not any(nx.is_isomorphic(h,b) for b in buckets[key]):buckets[key].append(h)
        gs=[g for b in buckets.values() for g in b]

def prefix(q,T,j):return max((q[i]+T[i][j] for i in range(len(q)) if T[i][j]),default=0)
def hh(g,Z,q,interior):
    return all(g.has_edge(u,v) or prefix(q,Z[v],u)>=7 or prefix(q,Z[u],v)>=7 for u,v in combinations(interior,2))

def main():
    counts=[];exceptions=[];closed_exceptions=[];total_profiles=0;total_survivors=0;closed_strong=[];closed_weak=[]
    for n,gs in enumerate(gen(),1):
        local=Counter()
        for g in gs:
            E=g.number_of_edges();deg=[g.degree(i) for i in range(n)]
            T=longest(g);Z=[longest(g,i) for i in range(n)];ell=[max(row) for row in T]
            # In a closed component no cheap root can attach at a leaf. More
            # generally its insertion to every other local maximum requires
            # a six-prefix to its attachment avoiding that maximum.
            q0=[7-ell[i] if deg[i]<4 else 0 for i in range(n)]
            if hh(g,Z,q0,range(n)):
                strong=all(prefix(q0,T,i)>=7 for i in range(n))
                cap=0
                for i in range(n):
                    cheap=6 if 4<=ell[i]<=5 and all(prefix(q0,Z[j],i)>=6 for j in range(n) if j!=i) else 0
                    direct=5 if 5<=ell[i]<=6 else 0
                    cap+=(4-deg[i])*max(cheap,direct)
                (closed_strong if strong else closed_weak).append((n,E,cap,sorted(g.edges())))
                local['closed_strong' if strong else 'closed_weak']+=1
                if cap>13*E:closed_exceptions.append((n,E,cap,sorted(g.edges())))
            if n>8:continue
            # Open profiles: exact relaxation, as in A10 seven sharp proof.
            choices=[range(8-ell[i]) if deg[i]<4 else (0,) for i in range(n)]
            for tau in product(*choices):
                if not any(tau):continue
                local['profiles']+=1
                bd=[t>0 for t in tau];f=[4-deg[i]-int(bd[i]) for i in range(n)]
                lam=[max(T[i][j]+tau[j] for j in range(n)) for i in range(n)]
                assert max(lam)<=7
                q=[7-lam[i] if f[i] else 0 for i in range(n)]
                interior=[i for i in range(n) if not bd[i]]
                if any(prefix(q,T,j)<7 for j in interior) or not hh(g,Z,q,interior):continue
                local['survivors']+=1
                cap=0
                for i in range(n):
                    cheap=(12 if bd[i] else 6) if 4<=lam[i]<=5 and prefix(q,T,i)>=6 else 0
                    direct=5 if 5<=lam[i]<=6 else 0
                    # Insertion of cheap root at i to any nonadjacent-in-full-graph
                    # quartic local maximum j requires six-prefix avoiding j.
                    if cheap and any(j!=i and prefix(q,Z[j],i)<6 for j in interior):cheap=0
                    cap+=f[i]*max(cheap,direct)
                budget=14*(E+sum(bd));gap=cap-budget
                if gap>0:exceptions.append((n,sorted(g.edges()),tau,f,lam,q,cap,budget,gap))
        counts.append([len(gs),dict(local)]);total_profiles+=local['profiles'];total_survivors+=local['survivors']
        print('order',n,'graphs',len(gs),dict(local),flush=True)
    print('counts',counts,flush=True)
    print('closed strong',len(closed_strong),closed_strong,flush=True)
    print('closed weak',len(closed_weak),'max gap',max((c-13*e for n,e,c,g in closed_weak),default=0),flush=True)
    print('closed exceptions',closed_exceptions,flush=True)
    print('profiles',total_profiles,'survivors',total_survivors,'open exceptions',len(exceptions),flush=True)
    for ex in exceptions:print('exception',ex,flush=True)
    assert [n for n,_ in counts]==[1,1,2,6,21,78,353,324,403,496,650,846]
    assert (total_profiles,total_survivors)==(222560,12741)
    assert len(closed_strong)==4 and len(closed_weak)==6 and not closed_exceptions
    assert exceptions==[(1,[],(4,),[3],[5],[2],15,14,1),(1,[],(5,),[3],[6],[1],15,14,1)]
if __name__=='__main__':main()
