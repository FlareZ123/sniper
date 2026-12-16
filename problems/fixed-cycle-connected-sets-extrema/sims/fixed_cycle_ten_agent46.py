#!/usr/bin/env python3
"""Exact d=10 block-kernel and template certificate. See accompanying proof."""
import itertools as it
import networkx as nx
from collections import defaultdict
from fixed_cycle_nine_agent46 import count,root_count,edge_slopes


def partitions(total,length,lo=0):
    if length==0:
        if total==0:yield ()
        return
    for a in range(lo,total//length+1):
        for p in partitions(total-a,length-1,a):yield (a,)+p


def kernels(degrees):
    k=len(degrees);cap=list(degrees);out=[]
    def row(i):
        if i==k:
            assert all(x==0 for x in cap);yield tuple(out);return
        if cap[i]>sum(cap[i+1:]):return
        old=cap[i]
        def fill(j,left):
            if j==k:
                if left==0:
                    cap[i]=0;tot=sum(cap[i+1:])
                    if tot%2==0 and max(cap[i+1:],default=0)<=tot//2:yield from row(i+1)
                    cap[i]=old
                return
            mn=max(0,left-sum(cap[j+1:]))
            for x in range(mn,min(left,cap[j])+1):
                cap[j]-=x
                if x:out.append((i,j,x))
                yield from fill(j+1,left-x)
                if x:out.pop()
                cap[j]+=x
        yield from fill(i+1,old)
    yield from row(0)


def cycles(k,edges):
    adj=[{} for _ in range(k)];total=0
    for u,v,m in edges:
        adj[u][v]=adj[v][u]=m;total+=m*(m-1)//2
    for s in range(k):
        def dfs(path,mask,w):
            nonlocal total
            for v,m in adj[path[-1]].items():
                if v==s and len(path)>=3 and path[1]<path[-1]:total+=w*m
                elif v>s and not(mask>>v&1):dfs(path+[v],mask|(1<<v),w*m)
        dfs([s],1<<s,1)
    return total


def reduced_kernels(d,rank):
    out=[];tested=0
    for k in range(2,2*rank-1):
        for excess in partitions(2*rank-2-k,k):
            for edges in kernels(tuple(3+x for x in excess)):
                tested+=1;g=nx.MultiGraph();g.add_nodes_from(range(k))
                for u,v,m in edges:
                    for _ in range(m):g.add_edge(u,v)
                if k>=3 and not nx.is_biconnected(nx.Graph(g)):continue
                if cycles(k,edges)!=d:continue
                if any(nx.is_isomorphic(g,h) for h in out):continue
                out.append(g)
    print('rank',rank,'tested',tested,'cycle',d,'unmarked kernels',len(out))
    return out


def marked_kernels(gs):
    out=[]
    def keep(g):
        if not any(nx.is_isomorphic(g,h) for h in out):out.append(g)
    for g in gs:
        keep(g)
        for v in g:
            h=g.copy();h.add_edge(v,len(g));keep(h)
        for u,v,k in g.edges(keys=True):
            h=g.copy();h.remove_edge(u,v,k);w=len(g);h.add_edges_from(((u,w),(w,v),(w,w+1)));keep(h)
    return out


def expand(g):
    h=nx.Graph();h.add_nodes_from(g);segments=[]
    for u,v,k in sorted(g.edges(keys=True)):
        if not h.has_edge(u,v):h.add_edge(u,v);segments.append((u,v))
        else:
            w=len(h);h.add_edges_from(((u,w),(w,v)));segments.append((u,w))
    return h,segments


def subdiv(g,e):
    h=g.copy();u,v=e;w=len(h);h.remove_edge(u,v);h.add_edges_from(((u,w),(w,v)));return h


def single_block():
    gs=reduced_kernels(10,4);ms=marked_kernels(gs);rows=[]
    for k in ms:
        g,es=expand(k);n=len(g);N,_=count(g);p=N-n*(n+1)//2
        diffs=[]
        for e in es:
            N1,_=count(subdiv(g,e));L=N1-N-(n+1);diffs.append(L)
        row=(n,p,min(diffs),nx.to_graph6_bytes(g,header=False).decode().strip(),g,es,diffs)
        rows.append(row)
    print('single cyclic block kernels',len(ms),'smallest order',min(x[0] for x in rows))
    for row in sorted(rows,key=lambda x:(x[0],x[1])):
        print('ROW',row[:4],row[6])
    targets={6:25,7:39}; wins={n:[] for n in targets}
    for n,p,L,code,g,es,diffs in rows:
        assert L>7
        for order,target in targets.items():
            if order>=n:
                val=p+L*(order-n);assert val>=target
                if val==target:
                    assert n==order;wins[order].append(code)
        order=max(8,n);assert p+L*(order-n)>7*order-7
    assert wins=={6:['E^d_'],7:['F^cJ?']},wins
    print('PASS single-block lower envelopes',wins)
    return rows


def two_block():
    K=nx.complete_graph(4);D=K.copy();D.remove_edge(0,1);out=[]
    for u,v,join in it.product(K,D,(0,1)):
        for leaf in [None]+[w for w in range(8) if w not in (u,4+v)]:
            g=nx.disjoint_union(K,D)
            if leaf is not None:g.add_edge(leaf,8)
            if join:g.add_edge(u,4+v)
            else:g=nx.contracted_nodes(g,u,4+v,self_loops=False)
            g=nx.convert_node_labels_to_integers(g,ordering='sorted');n=len(g)
            N,_=count(g);p=N-n*(n+1)//2;ss=edge_slopes(g)
            assert p>=7*n-7
            assert all(a>=7 for _,a in ss)
            if p==7*n-7:out.append((g,tuple(e for e,a in ss if a==7)))
    unique=[];marked=[]
    for g,es in out:
        if not any(nx.is_isomorphic(g,h) for h in unique):unique.append(g)
        for e in es:
            h=g.copy();nx.set_edge_attributes(h,False,'mark');h.edges[e]['mark']=True
            if not any(nx.is_isomorphic(h,z,edge_match=lambda a,b:a['mark']==b['mark']) for z,_ in marked):marked.append((h,e))
    print('two blocks raw equality',len(out))
    for g in unique:print('BASE',len(g),nx.to_graph6_bytes(g,header=False).decode().strip())
    for g,e in marked:print('EXTEND',len(g),nx.to_graph6_bytes(g,header=False).decode().strip(),e)

if __name__=='__main__':single_block();two_block()
