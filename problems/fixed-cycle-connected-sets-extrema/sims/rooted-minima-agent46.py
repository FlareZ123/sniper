"""Exact reduced-block DP for eventual fixed-simple-cycle connected-set minima.
Requires Python 3 and NetworkX. See rooted-reduction proof for exhaustiveness.
"""
import argparse
import itertools as it
import math
import time
from collections import defaultdict
from dataclasses import dataclass
import networkx as nx


def partitions(total, length, lo=0):
    if length==0:
        if total==0:
            yield ()
        return
    for a in range(lo,total//length+1):
        for p in partitions(total-a,length-1,a):
            yield (a,)+p


def kernels(degrees):
    """All upper-triangular nonnegative integer matrices of given row sums."""
    k=len(degrees)
    cap=list(degrees)
    out=[]
    def row(i):
        if i==k:
            assert all(x==0 for x in cap)
            yield tuple(out)
            return
        if cap[i]>sum(cap[i+1:]):
            return
        old=cap[i]
        def fill(j,left):
            if j==k:
                if left==0:
                    cap[i]=0
                    tot=sum(cap[i+1:])
                    if tot%2==0 and max(cap[i+1:],default=0)<=tot//2:
                        yield from row(i+1)
                    cap[i]=old
                return
            mn=max(0,left-sum(cap[j+1:]))
            for x in range(mn,min(left,cap[j])+1):
                cap[j]-=x
                if x: out.append((i,j,x))
                yield from fill(j+1,left-x)
                if x: out.pop()
                cap[j]+=x
        yield from fill(i+1,old)
    yield from row(0)


def cycle_count_kernel(k, edges, limit):
    """Two parallel edges form a cycle; longer cycles are weighted support cycles."""
    adj=[{} for _ in range(k)]
    total=0
    for u,v,m in edges:
        adj[u][v]=adj[v][u]=m
        total+=m*(m-1)//2
    for s in range(k):
        def dfs(path,mask,w):
            nonlocal total
            if total>limit:
                return
            for v,m in adj[path[-1]].items():
                if v==s and len(path)>=3 and path[1]<path[-1]:
                    total+=w*m
                elif v>s and not (mask>>v&1):
                    dfs(path+[v],mask|(1<<v),w*m)
        dfs([s],1<<s,1)
        if total>limit: return total
    return total


def expand(k,edges):
    g=nx.Graph();g.add_nodes_from(range(k))
    for u,v,m in edges:
        g.add_edge(u,v)
        for _ in range(m-1):
            w=len(g);g.add_edges_from(((u,w),(w,v)))
    return g


def reduced_blocks(D):
    out=defaultdict(list)
    out[1].append(nx.complete_graph(3))
    buckets=defaultdict(list)
    tested=accepted=0
    for c in range(2,(math.isqrt(8*D+1)-1)//2+1):
        before=tested,accepted
        for k in range(2,2*c-1):
            for excess in partitions(2*c-2-k,k):
                for edges in kernels(tuple(3+x for x in excess)):
                    tested+=1
                    if k>=3:
                        support=nx.Graph();support.add_nodes_from(range(k));support.add_edges_from((u,v) for u,v,_ in edges)
                        if not nx.is_biconnected(support): continue
                    d=cycle_count_kernel(k,edges,D)
                    if d>D: continue
                    assert d>=c*(c+1)//2
                    g=expand(k,edges)
                    assert nx.is_biconnected(g)
                    assert all(g.degree(v)>2 or g.has_edge(*g[v]) for v in g)
                    key=(d,len(g),nx.weisfeiler_lehman_graph_hash(g))
                    if any(nx.is_isomorphic(g,h) for h in buckets[key]): continue
                    buckets[key].append(g);out[d].append(g);accepted+=1
        print('rank',c,'tested',tested-before[0],'new blocks',accepted-before[1],flush=True)
    return out,tested,accepted+1


def conn_masks(g):
    n=len(g)
    a=[sum(1<<j for j in g[i]) for i in range(n)]
    out=[]
    for s in range(1,1<<n):
        reach=s&-s
        while True:
            q=reach;nr=reach
            while q:
                b=q&-q;q-=b;nr|=a[b.bit_length()-1]&s
            if nr==reach:break
            reach=nr
        if reach==s:out.append(s)
    return out


@dataclass(frozen=True)
class Profile:
    m:int
    h:int
    N:int
    tree:tuple
    @property
    def e(self):return self.h-self.m
    @property
    def q(self):return self.N-self.m*(self.m+1)//2-self.m*self.e


def root_reps(g):
    """One root per automorphism orbit, exact rooted isomorphism."""
    reps=[]
    for r in g:
        h=g.copy();nx.set_node_attributes(h,False,'root');h.nodes[r]['root']=True
        if not any(nx.is_isomorphic(h,z,node_match=lambda a,b:a['root']==b['root']) for _,z in reps):
            reps.append((r,h))
    return [r for r,_ in reps]


def rooted_profiles(D,blocks):
    items=[]
    for d,gs in sorted(blocks.items()):
        for g in gs:
            code=nx.to_graph6_bytes(g,header=False).decode().strip()
            masks=conn_masks(g)
            for r in root_reps(g):
                items.append((d,len(g),code,r,masks,[i for i in g if i!=r]))
    zero=Profile(1,1,1,('singleton',))
    front={0:[zero]};top={0:[zero]};all_counts={0:1}
    for d in range(1,D+1):
        profiles={};assigns=0
        for cost,n,code,root,masks,positions in items:
            if cost>d:break
            choices=[]
            def assign(i,left):
                nonlocal assigns
                if i==len(positions):
                    if left:return
                    assigns+=1
                    m=n;outside=0;ws=[1]*n;att=[]
                    for v,p in zip(positions,choices):
                        m+=p.m-1;outside+=p.N-p.h;ws[v]=p.h
                        if p.m>1:att.append((v,p.tree))
                    h=N=0
                    for mask in masks:
                        weight=1
                        for v,p in zip(positions,choices):
                            if p.h!=1 and mask>>v&1:weight*=p.h
                        N+=weight
                        if mask>>root&1:h+=weight
                    N+=outside
                    key=m,h
                    prev=profiles.get(key)
                    if prev is None or N<prev.N:
                        profiles[key]=Profile(m,h,N,(code,root,tuple(att)))
                    return
                if i==len(positions)-1:
                    budgets=[left]
                else:
                    budgets=range(left+1)
                for b in budgets:
                    for p in front[b]:
                        choices.append(p);assign(i+1,left-b);choices.pop()
            assign(0,d-cost)
        ps=sorted(profiles.values(),key=lambda p:(p.h,p.e,p.N))
        nondom=[];be=math.inf
        for p in ps:
            if p.e<be:nondom.append(p);be=p.e
        front[d]=nondom
        emin=min(p.e for p in ps)
        qmin=min(p.q for p in ps if p.e==emin)
        top[d]=[p for p in ps if p.e==emin and p.q==qmin]
        all_counts[d]=len(profiles)
        print('rooted',d,'assignments',assigns,'profiles',len(ps),'front',len(nondom),'e,q',emin,qmin,'winner profiles',[(p.m,p.h,p.N) for p in top[d]],flush=True)
    return top,front,all_counts


def reconstruct(t):
    if t==('singleton',):return nx.empty_graph(1),0
    code,r,att=t
    g=nx.from_graph6_bytes(code.encode())
    for v,ch in att:
        h,s=reconstruct(ch)
        new={s:v};idx=len(g)
        for w in h:
            if w!=s:new[w]=idx;idx+=1
        g.add_edges_from((new[a],new[b]) for a,b in h.edges)
    return g,r


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--D',type=int,default=14);args=ap.parse_args();D=args.D
    start=time.monotonic()
    blocks,tested,num=reduced_blocks(D)
    print('block cycle histogram:',[(d,len(gs)) for d,gs in sorted(blocks.items())], 'kernels tested',tested,'blocks',num,flush=True)
    top,front,_=rooted_profiles(D,blocks)
    print('d | a* | b* | optimal split(s) | representative rooted cores')
    for d in range(1,D+1):
        arr=[]
        for i in range(d//2+1):
            j=d-i
            for x,y in it.product(top[i],top[j]):
                arr.append((x.e+y.e,x.q+y.q+x.e*y.e,i,j,x,y))
        ab=min(z[:2] for z in arr)
        win=[z for z in arr if z[:2]==ab]
        reps=[]
        for _,_,i,j,x,y in win:
            gs=[]
            for p in (x,y):
                g,r=reconstruct(p.tree)
                if len(g)<=20:
                    msk=conn_masks(g)
                    assert (len(g),sum(s>>r&1 for s in msk),len(msk))==(p.m,p.h,p.N)
                gs.append((nx.to_graph6_bytes(g,header=False).decode().strip(),r))
            reps.append((i,j,gs))
        print(d,ab,sorted(set((z[2],z[3]) for z in win)),reps,flush=True)
    print('PASS elapsed seconds',round(time.monotonic()-start,3),flush=True)

if __name__=='__main__':main()
