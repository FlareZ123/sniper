#!/usr/bin/env python3
"""Exact check of interval-capacity transport greedy/prefix-cost formula."""
import heapq, random
import networkx as nx

def rank(ranges, caps, dest):
    q=[];at=0;total=0
    for k in sorted(dest):
        while at<len(ranges) and ranges[at][0]<=k:
            _,hi,w=ranges[at];heapq.heappush(q,(hi,w));at+=1
        while q and q[0][0]<k:heapq.heappop(q)
        cap=caps[k]
        while cap and q:
            hi,w=heapq.heappop(q)
            if hi<k:continue
            v=min(cap,w);cap-=v;total+=v;w-=v
            if w:heapq.heappush(q,(hi,w))
    return total

def flowgraph(ranges,caps,dest,cost=None):
    G=nx.DiGraph();G.add_nodes_from(('s','t'))
    for i,(lo,hi,w) in enumerate(ranges):
        G.add_edge('s',('i',i),capacity=w,weight=0)
        for k in dest:
            if lo<=k<=hi:G.add_edge(('i',i),('k',k),capacity=w,weight=0)
    for k in dest:G.add_edge(('k',k),'t',capacity=caps[k],weight=0 if cost is None else cost[k])
    return G

if __name__=='__main__':
    rng=random.Random(6311);tests=feas=infeas=0
    for _ in range(500):
        d=rng.randrange(2,9);caps=[rng.randrange(0,8) for i in range(d)];cost=[rng.randrange(-9,10) for i in range(d)]
        ranges=[]
        for j in range(rng.randrange(1,11)):
            lo=rng.randrange(d);hi=rng.randrange(lo,d);ranges.append((lo,hi,rng.randrange(1,7)))
        ranges.sort();mass=sum(w for _,_,w in ranges)
        prev=bound=0;dest=[]
        for k in sorted(range(d),key=lambda j:cost[j]):
            dest.append(k);r=rank(ranges,caps,dest);assert r==nx.maximum_flow_value(flowgraph(ranges,caps,dest),'s','t');tests+=1
            bound+=(r-prev)*cost[k];prev=r
        if prev<mass:infeas+=1;continue
        G=flowgraph(ranges,caps,dest,cost);G.nodes['s']['demand']=-mass;G.nodes['t']['demand']=mass
        val,F=nx.network_simplex(G);assert val==bound,(ranges,caps,cost,val,bound);feas+=1
    print('prefix flow comparisons',tests,'feasible min-cost comparisons',feas,'infeasible instances',infeas)
