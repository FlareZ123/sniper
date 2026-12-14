#!/usr/bin/env python3
"""Necessary good cubic-block census, general k. Adapted from A130 seven130.py.
A good cubic local maximum has old (k-1)-prefix; no old k-path.
Paired stubs have old (k-2)-prefix from a distinct cubic, if an anomaly exists.
Rows are necessary, not sufficient, for saturation.
"""
from collections import defaultdict, Counter
from itertools import combinations, product
from pathlib import Path
import sys,json,networkx as nx

def longest(g, forbid=-1):
    n=len(g); adj=[list(g[i]) for i in range(n)]; L=[[0]*n for _ in range(n)]
    def dfs(s,v,mask,k):
        L[s][v]=max(L[s][v],k)
        for w in adj[v]:
            if w!=forbid and not mask>>w&1: dfs(s,w,mask|1<<w,k+1)
    for i in range(n):
        if i!=forbid: dfs(i,i,1<<i,1)
    return L

def gen(k):
    # max degree 3 tree diameter <=k-2; take center vertex or edge.
    d=k-2;r=d//2
    bound=1+3*(2**r-1) if d%2==0 else 2*(2**(r+1)-1)
    gs=[nx.empty_graph(1)]
    for n in range(1,bound+1):
        yield gs
        if n==bound:break
        buckets=defaultdict(list)
        for g in gs:
            avail=[i for i in range(n) if g.degree(i)<3]
            for t in range(1,min(3,len(avail))+1):
                for ns in combinations(avail,t):
                    h=g.copy();h.add_node(n);h.add_edges_from((n,i) for i in ns)
                    if max(map(max,longest(h)))>=k:continue
                    key=nx.weisfeiler_lehman_graph_hash(h,iterations=4)
                    if not any(nx.is_isomorphic(h,b) for b in buckets[key]):buckets[key].append(h)
        gs=[g for b in buckets.values() for g in b]

def stub_rows(g,k, paired_test=True):
    n=len(g); L=longest(g); La=[longest(g,i) for i in range(n)]; c=[3-g.degree(i) for i in range(n)]
    choices=[range(min(2,k-1-max(l))+1) if z else [0] for l,z in zip(L,c)]
    for w in product(*choices):
        M=[max(w[i]+L[i][j] for i in range(n)) for j in range(n)]
        b=[m<k-1 for m in M]
        if any(z==0 and bb for z,bb in zip(c,b)):continue
        if any(not (b[u] or b[v] or g.has_edge(u,v)
                    or max(w[i]+La[v][i][u] for i in range(n) if i!=v)==k-1
                    or max(w[i]+La[u][i][v] for i in range(n) if i!=u)==k-1)
               for u,v in combinations(range(n),2)):continue
        if paired_test and any(w[i]==2 and max((w[j]+L[j][i] for j in range(n) if j!=i),default=0)<k-2 for i in range(n)):continue
        opts=[[(t,s,z-t-s) for t in range(z+1) for s in range(z-t+1) if bool(t)==bb and ww==(2 if z-t-s else 1 if s else 0)] for z,bb,ww in zip(c,b,w)]
        for op in product(*opts):
            ts,ss,ps=zip(*op); yield (n,sum(ts),sum(ss),sum(ps),g.number_of_edges()),ts,ss,ps

def main():
    k=int(sys.argv[1]) if len(sys.argv)>1 else 8; out=Path(sys.argv[2]) if len(sys.argv)>2 else Path(f'cubic{k}.json')
    rec=[];counts=[]
    for n,gs in enumerate(gen(k),1):
        count=0
        for g in gs:
            # Without the paired-to-anomaly test, reject any all-interior good block.
            assert all(row[1] > 0 for row,ts,ss,ps in stub_rows(g,k,False)), (k,n,sorted(g.edges()))
            for row,ts,ss,ps in stub_rows(g,k):
                rec.append({'row':row,'edges':sorted(tuple(sorted(e)) for e in g.edges()),'ts':ts,'ss':ss,'ps':ps});count+=1
        counts.append([len(gs),count]);print(k,n,len(gs),count,flush=True)
    out.write_text(json.dumps({'k':k,'counts':counts,'blocks':rec},indent=1)+'\n')
    rows=sorted(set(tuple(x['row']) for x in rec))
    print('ROWS (h,t,s,p,e; gap vs 32/23 using degree-4 anomaly slots)')
    # n=h+t/4+s/2+p, edges=(3h+t+s+2p)/2
    if k==8:
        assert [x[0] for x in counts]==[1,1,2,6,10,29,64,53,43,47,42,43,36,35,26,22,13,10,5,3,1,1]
        assert [x[1] for x in counts]==[3,4,5,6,7,2]+[0]*16
        assert len(rows)==22
        for h,t,s,p,e in rows:
            assert h<=6 and s<=2 and 3*h==2*e+t+s+p
            f=5*h+7*t-9*s-18*p
            assert ((h,t,s,p,e)==(1,1,2,0,0) and f==-6) or ((h,t,s,p,e)==(2,2,2,0,1) and f==3*s) or f-3*s>=7
        for x in rec:
            if x['row']==(2,2,2,0,1):assert x['ts']==(1,1) and x['ss']==(1,1)
    for h,t,s,p,e in rows:
        gap=23*(3*h+t+s+2*p)-64*(h+t/4+s/2+p)
        print(h,t,s,p,e,gap,flush=True)
if __name__=='__main__':main()
