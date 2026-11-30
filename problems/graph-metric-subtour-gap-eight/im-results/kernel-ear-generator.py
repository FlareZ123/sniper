"""Generate all loopless biconnected kernels by adding a last ear.
Usage: python kernel-ear-generator.py 6
Creates augment-rank3.json,...,augment-rank6.json in the current directory.
"""
from itertools import combinations_with_replacement
from collections import defaultdict,Counter
import networkx as nx
import json,sys,time

def support(k,E):
    G=nx.Graph(); G.add_nodes_from(range(k))
    for e,n in Counter(E).items(): G.add_edge(*e,m=n)
    return G

def augment(k,E):
    m=len(E)
    # Sites are existing vertices or interiors of indexed edges.
    for a,b in combinations_with_replacement(range(k+m),2):
        if a==b and a<k: continue
        new=[]; e1=a-k; e2=b-k; nn=k
        if a>=k: av=nn; nn+=1
        else: av=a
        if b>=k: bv=nn; nn+=1
        else: bv=b
        for i,(u,v) in enumerate(E):
            if i==e1==e2: new.extend([(u,av),(av,bv),(bv,v)])
            elif i==e1: new.extend([(u,av),(av,v)])
            elif i==e2: new.extend([(u,bv),(bv,v)])
            else: new.append((u,v))
        new.append((av,bv))
        yield nn,sorted(tuple(sorted(e)) for e in new)

def next_kernels(ks):
    buckets=defaultdict(list); out=[]; raw=0
    for k,E in ks:
        for nn,new in augment(k,E):
            raw+=1; G=support(nn,new)
            key=nx.weisfeiler_lehman_graph_hash(G,edge_attr='m',iterations=4)
            group=buckets[key]
            if any(nx.is_isomorphic(G,H,edge_match=lambda a,b:a['m']==b['m']) for H in group): continue
            group.append(G); out.append((nn,new))
    return sorted(out,key=lambda p:(p[0],p[1])),raw

def generate(R):
    ks=[(2,[(0,1)]*3)]
    for r in range(3,R+1):
        t=time.time(); ks,raw=next_kernels(ks)
        print('r',r,'kernels',len(ks),'by k',Counter(k for k,E in ks),'raw',raw,'seconds',time.time()-t,flush=True)
        json.dump(ks,open('augment-rank%d.json'%r,'w'))
    return ks

if __name__=='__main__': generate(int(sys.argv[1]))
