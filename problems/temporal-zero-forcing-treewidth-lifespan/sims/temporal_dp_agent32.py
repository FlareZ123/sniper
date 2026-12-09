#!/usr/bin/env python3
"""Exact temporal zero forcing DP; standard library only.
Edges are (u,v,tuple_of_positive_times), 0<=u<v<n.
The elimination heuristic only supplies test decompositions; solve accepts
any valid rooted tree decomposition (bags, children, root).
"""
from itertools import combinations, product
from random import Random
import argparse


def decomposition(n, edges):
    adj = [set() for _ in range(n)]
    for u,v,ts in edges:
        adj[u].add(v); adj[v].add(u)
    remaining = set(range(n)); bags=[]; order=[]
    while remaining:
        v = min(remaining,key=lambda x:(len(adj[x]&remaining),x))
        nbr = sorted(adj[v]&remaining)
        bags.append(tuple(sorted([v]+nbr))); order.append(v)
        for a,b in combinations(nbr,2):
            adj[a].add(b); adj[b].add(a)
        remaining.remove(v)
    pos={v:i for i,v in enumerate(order)}
    children=[[] for _ in range(n+1)]
    for i,v in enumerate(order):
        parent=min((pos[w] for w in bags[i] if w!=v),default=n)
        children[parent].append(i)
    return bags+[()],children,n


def validate_decomp(n,edges,bags,children,root):
    m=len(bags); assert len(children)==m and 0<=root<m
    parents=[-1]*m
    for u,ch in enumerate(children):
        for v in ch:
            assert 0<=v<m and v!=root and parents[v]<0
            parents[v]=u
    assert all(v==root or parents[v]>=0 for v in range(m))
    seen=set()
    def walk(v):
        assert v not in seen; seen.add(v)
        for w in children[v]: walk(w)
    walk(root); assert len(seen)==m
    for bag in bags:
        assert tuple(sorted(set(bag)))==tuple(bag)
        assert all(0<=v<n for v in bag)
    for v in range(n):
        occ={i for i,bag in enumerate(bags) if v in bag}
        assert occ and sum(parents[i] in occ for i in occ)==len(occ)-1
    assert all(any(u in bag and v in bag for bag in bags) for u,v,_ in edges)


def solve(n,edges,weights=None,decomp=None):
    if weights is None: weights=[1]*n
    assert len(weights)==n and all(w>=0 for w in weights)
    assert len({(u,v) for u,v,_ in edges})==len(edges)
    times=[set() for _ in range(n)]
    for u,v,ts in edges:
        assert 0<=u<v<n and ts and all(t>0 for t in ts)
        assert len(set(ts))==len(ts)
        times[u].update(ts);times[v].update(ts)
    times=[tuple(sorted(ts)) for ts in times]
    idx=[{t:i for i,t in enumerate(ts)} for ts in times]
    initial=[[(t,False,(0,)*len(ts)) for t in (0,)+ts] for ts in times]
    if decomp is None: decomp=decomposition(n,edges)
    bags,children,root=decomp; validate_decomp(n,edges,bags,children,root)
    at=[[] for _ in bags]
    for e in edges:
        u,v,_=e;at[next(i for i,bag in enumerate(bags) if u in bag and v in bag)].append(e)
    # State: assigned time, incoming witness flag, vector 0/1/2/F=3.
    # Value: cost and bitmask of forgotten seeds.
    def put(tab,key,val):
        if key not in tab or val<tab[key]: tab[key]=val
    def forget(tab,bag,v):
        i=bag.index(v);out={}
        for key,(cost,mask) in tab.items():
            a,incoming,_=key[i]
            if a and not incoming: continue
            if not a: cost+=weights[v];mask|=1<<v
            put(out,key[:i]+key[i+1:],(cost,mask))
        return out,bag[:i]+bag[i+1:]
    def introduce(tab,bag,v):
        i=sum(w<v for w in bag);out={}
        for key,val in tab.items():
            for st in initial[v]:put(out,key[:i]+(st,)+key[i:],val)
        return out,bag[:i]+(v,)+bag[i:]
    def convert(tab,old,new):
        for v in tuple(old):
            if v not in new:tab,old=forget(tab,old,v)
        for v in new:
            if v not in old:tab,old=introduce(tab,old,v)
        assert old==new
        return tab
    def merge(a,b):
        if a[0]!=b[0]:return None
        vals=[]
        for x,y in zip(a[2],b[2]):
            if x==3 or y==3:
                if (x==3 and y!=0) or (y==3 and x!=0):return None
                vals.append(3)
            else:vals.append(min(2,x+y))
        return a[0],a[1] or b[1],tuple(vals)
    def join(left,right):
        groups={}
        for k,v in right.items():groups.setdefault(tuple(x[0] for x in k),[]).append((k,v))
        out={}
        for key,(cost,mask) in left.items():
            for other,(oc,om) in groups.get(tuple(x[0] for x in key),()):
                new=tuple(merge(a,b) for a,b in zip(key,other))
                if None not in new:
                    assert not (mask&om);put(out,new,(cost+oc,mask|om))
        return out
    def edge(tab,bag,e):
        u,v,ts=e;i,j=bag.index(u),bag.index(v);out={}
        for key,val in tab.items():
            a,ia,sa=key[i];b,ib,sb=key[j]
            if a==b:put(out,key,val);continue
            if a>b:src,si,ti,early,late,inc_s,vec_s,vec_t=v,j,i,b,a,ib,sb,sa
            else:src,si,ti,early,late,inc_s,vec_s,vec_t=u,i,j,a,b,ia,sa,sb
            arr=list(vec_s);ok=True
            for t in ts:
                if early<t<=late:
                    p=idx[src][t]
                    if arr[p]==3:ok=False;break
                    arr[p]=min(2,arr[p]+1)
            if not ok:continue
            new=list(key);new[si]=(early,inc_s,tuple(arr));put(out,tuple(new),val)
            if late in ts and arr[idx[src][late]]==1:
                arr[idx[src][late]]=3;new[si]=(early,inc_s,tuple(arr));new[ti]=(late,True,vec_t)
                put(out,tuple(new),val)
        return out
    def visit(i):
        bag=tuple(bags[i]);tab={(): (0,0)};old=()
        for v in bag:tab,old=introduce(tab,old,v)
        for ch in children[i]:tab=join(tab,convert(visit(ch),tuple(bags[ch]),bag))
        for e in at[i]:tab=edge(tab,bag,e)
        return tab
    return convert(visit(root),tuple(bags[root]),())[()]


def simulate(n,edges,mask):
    bytime={}
    for u,v,ts in edges:
        for t in ts:bytime.setdefault(t,[]).append((u,v))
    full=(1<<n)-1
    for t,es in sorted(bytime.items()):
        nbr=[0]*n
        for u,v in es:nbr[u]|=1<<v;nbr[v]|=1<<u
        add=0
        for u in range(n):
            if mask>>u&1:
                white=nbr[u]&(full^mask)
                if white and white&(white-1)==0:add|=white
        mask|=add
    return mask==full


def brute(n,edges,weights):
    return min((sum(weights[v] for v in range(n) if m>>v&1),m)
               for m in range(1<<n) if simulate(n,edges,m))


def check(n,edges,weights=None,decomp=None):
    if weights is None:weights=[1]*n
    expected=brute(n,edges,weights);result=solve(n,edges,weights,decomp)
    assert result[0]==expected[0],(n,edges,weights,expected,result)
    assert simulate(n,edges,result[1])
    assert result[0]==sum(weights[v] for v in range(n) if result[1]>>v&1)


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--random',type=int,default=300)
    args=parser.parse_args();count=0
    for n,T in [(0,2),(1,2),(2,2),(3,2),(4,2),(5,1)]:
        pairs=list(combinations(range(n),2))
        for masks in product(range(1<<T),repeat=len(pairs)):
            edges=[(u,v,tuple(t+1 for t in range(T) if m>>t&1)) for (u,v),m in zip(pairs,masks) if m]
            check(n,edges);count+=1
    print('exhaustive',count,flush=True)
    rng=Random(320261202);randoms=0
    for q in range(args.random):
        n=rng.randrange(2,10);T=rng.randrange(1,5);pairs=set()
        for v in range(1,n):
            a=rng.randrange(v);pairs.add((a,v))
            neighbors=[u for u in range(v) if tuple(sorted((u,a))) in pairs]
            if neighbors and rng.random()<.6:pairs.add((rng.choice(neighbors),v))
        if q%5==0:pairs={e for e in pairs if rng.random()<.75}
        edges=[]
        for u,v in sorted(pairs):
            ts=tuple((j+1)*1000003 if q%2 else j+1 for j in range(T) if rng.random()<.55)
            if ts:edges.append((u,v,ts))
        weights=[rng.randrange(0,7) for _ in range(n)]
        check(n,edges,weights);randoms+=1
    for masks in product(range(1,4),repeat=4):
        edges=[(0,v,tuple(t+1 for t in range(2) if m>>t&1)) for v,m in enumerate(masks,1)]
        bags=[(0,),(0,1),(0,2),(0,3),(0,4)]
        check(5,edges,[4,1,2,3,5],(bags,[[1,2,3,4],[],[],[],[]],0));randoms+=1
    print('weighted random and explicit joins',randoms,flush=True)

if __name__=='__main__':main()
