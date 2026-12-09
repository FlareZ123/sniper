#!/usr/bin/env python3
"""Check orthogonal labels in cyclic restrictions with pair-union circuits."""
from collections import Counter
from itertools import combinations
import networkx as nx
from psd_localize_agent21 import bits, components, data, from_graph, anti, span, shortest_detour, star_forest_subdivisions

def check(g, counts, examples):
    adj=from_graph(g); result=data(adj)
    if result is None: return
    cl,r,cyc=result; full=(1<<len(adj))-1; d=r[full]
    counts['positive_bases']+=1
    circuits={A for A in cyc if A and r[A]==A.bit_count()-1}
    for A in cyc:
        if not A or len(list(components(A,adj)))!=1:continue
        parts=list({cl[(full^A)|(1<<p)]&A for p in bits(A)})
        if len(parts)<3:continue
        if not all((p|q) in circuits for p,q in combinations(parts,2)):continue
        # All pair unions circuits imply these are exactly the circuits of A.
        assert all(any(C==p|q for p,q in combinations(parts,2)) for C in circuits if C&A==C)
        counts['rank1_cosimplified_restrictions']+=1
        R=anti(A,adj);Hs=[anti(A^p,adj) for p in parts]
        a=r[A]
        assert r[R]==d-a and a==1+sum(p.bit_count()-1 for p in parts)
        Y=[]
        for p,H in zip(parts,Hs):
            assert r[H]==d-a+p.bit_count()-1
            B=R;ys=0
            for i in bits(H^R):
                if r[B|1<<i]>r[B]: B|=1<<i;ys|=1<<i
            Y.append(ys)
        union=R
        for y in Y:union|=y
        L=span(union,r)
        assert r[L]==d-1
        for p,y in zip(parts,Y):
            other=R
            for q,z in zip(parts,Y):
                if p!=q:other|=z
            assert span(other,r)==anti(p,adj)
        for i,p in enumerate(parts):
            if p.bit_count()!=2:continue
            u,v=bits(p)
            if not adj[u]>>v&1 or not shortest_detour(u,v,A,adj):continue
            counts['target_pair_witnesses']+=1
            y0=Y[i];assert y0.bit_count()==1 and not (y0&A) and adj[u]&adj[v]&y0==y0
            if any(shortest_detour(u,v,p|q,adj) for q in parts if q!=p):
                counts['inside_circuit_detours']+=1;continue
            counts['need_external_circuit']+=1
            global_detours=[C for C in circuits if C&p==p and shortest_detour(u,v,C,adj)]
            all_small=all(q.bit_count()<=2 for q in parts)
            both_outside=not(p&L)
            both_touch_pair=any(q.bit_count()==2 and (q&adj[u]) and (q&adj[v]) for q in parts if q!=p)
            assert (p&~L)!=0
            if all_small or both_outside or both_touch_pair:
                assert global_detours
                counts['label_theorem_external_detours']+=1
                examples.setdefault('external_detour',(nx.to_graph6_bytes(g,header=False).decode().strip(),u,v,list(bits(A)),[list(bits(q)) for q in parts],list(bits(global_detours[0]))))
            else: counts['residual_cases']+=1
            if not global_detours:examples.setdefault('counterexample',(nx.to_graph6_bytes(g,header=False).decode().strip(),u,v,list(bits(A))))

def main():
    for tag,graphs in [('atlas',(g for g in nx.graph_atlas_g() if len(g)>=3 and nx.is_biconnected(g))),('stars',star_forest_subdivisions())]:
        counts=Counter();examples={}
        for g in graphs:check(g,counts,examples)
        print(tag,dict(counts),examples,flush=True)
    g=nx.Graph([(0,5),(0,9),(1,3),(1,5),(1,6),(1,8),(1,11),(2,3),(2,4),(2,5),(2,6),(2,8),(3,4),(3,6),(3,10),(4,5),(4,6),(4,11),(5,7),(6,9),(7,10)])
    counts=Counter();examples={};check(g,counts,examples);print('rank7',dict(counts),examples)
if __name__=='__main__':main()
