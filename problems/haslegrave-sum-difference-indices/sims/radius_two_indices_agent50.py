#!/usr/bin/env python3
"""Exact diagnostics of the analytic radius-two tree index theorem."""
from collections import deque
from itertools import combinations_with_replacement
import json, random

def divceil(a,b): return -((-a)//b)

def indices(leaves):
    a=sorted(leaves,reverse=True);b=len(a)
    if not b:return (0,0)
    w=sorted((x-(i%2) for i,x in enumerate(a)),reverse=True)
    k=divceil(b,2);prefix=0
    for u,x in enumerate(w,1):
        prefix+=x
        k=max(k,divceil(2*prefix+u*(u+1),4*u))
    return max(b,a[0]+1),k

def perfect_matchings(items):
    if not items:yield ();return
    a=items[0]
    for i in range(1,len(items)):
        q=items[i]
        for rest in perfect_matchings(items[1:i]+items[i+1:]):
            yield ((a,q),)+rest

def maximum_matchings(b):
    if b%2==0:yield from perfect_matchings(tuple(range(b)))
    else:
        for singleton in range(b):
            yield from perfect_matchings(tuple(i for i in range(b) if i!=singleton))

def subset_threshold(leaves,M):
    b=len(leaves);k=divceil(b,2)
    for U in range(1,1<<b):
        u=U.bit_count()
        demand=sum(leaves[i] for i in range(b) if U>>i&1)
        pairs=sum(bool(U>>i&1) and bool(U>>j&1) for i,j in M)
        k=max(k,divceil(2*(demand-pairs)+u*(u+1),4*u))
    return k

class Dinic:
    def __init__(self,n):self.adj=[[] for _ in range(n)]
    def edge(self,u,v,c):
        e=[v,c,None];f=[u,0,e];e[2]=f
        self.adj[u].append(e);self.adj[v].append(f)
        return e
    def flow(self,s,t):
        ans=0;n=len(self.adj)
        while True:
            level=[-1]*n;level[s]=0;q=deque([s])
            while q:
                u=q.popleft()
                for v,c,_ in self.adj[u]:
                    if c and level[v]<0:level[v]=level[u]+1;q.append(v)
            if level[t]<0:return ans
            it=[0]*n
            def send(u,f):
                if u==t:return f
                while it[u]<len(self.adj[u]):
                    e=self.adj[u][it[u]];v,c,rev=e
                    if c and level[v]==level[u]+1:
                        z=send(v,min(f,c))
                        if z:e[1]-=z;rev[1]+=z;return z
                    it[u]+=1
                return 0
            while True:
                z=send(s,10**18)
                if not z:break
                ans+=z

def check_construct(leaves):
    a=sorted(leaves,reverse=True);b=len(a)
    s,k=indices(a)
    if not b:return
    dirs=[]
    for j in range(k):
        for sign in (1,-1):
            v=[0]*k;v[j]=sign;dirs.append(tuple(v))
    children=dirs[:b]
    options=[]
    for x in children:
        opts={tuple(p+q for p,q in zip(x,d)) for d in dirs}
        opts.discard((0,)*k)
        options.append(opts)
    targets=sorted(set().union(*options));target_ids={x:i for i,x in enumerate(targets)}
    source=b+len(targets);sink=source+1;net=Dinic(sink+1)
    handles=[]
    for i,demand in enumerate(a):
        net.edge(source,i,demand)
        handles.append([(z,net.edge(i,b+target_ids[z],1)) for z in sorted(options[i])])
    for j in range(len(targets)):net.edge(b+j,sink,1)
    assert net.flow(source,sink)==sum(a)
    assigned=[[z for z,e in opts if e[1]==0] for opts in handles]
    assert [len(x) for x in assigned]==a
    enc=lambda z:sum(v*5**i for i,v in enumerate(z))
    vals=[0]+[enc(z) for z in children]+[enc(z) for row in assigned for z in row]
    assert len(set(vals))==len(vals)
    difs={abs(enc(z)) for z in children}
    for child,row in zip(children,assigned):
        for leaf in row:difs.add(abs(enc(leaf)-enc(child)))
    assert len(difs)==k
    # Separate direct sum labeling with affine independent palette.
    vroot=1
    schildren=[3**(i+1)-1 for i in range(b)]
    sleaves=[];spalette=set(vroot+x for x in schildren)
    for i,demand in enumerate(a):
        row=[]
        for j in range(s):
            if i==j:continue
            row.append(3**(j+1)-3**(i+1)+1)
            if len(row)==demand:break
        if demand==0:row=[]
        assert len(row)==demand
        sleaves.extend(row)
        spalette.update(schildren[i]+x for x in row)
    sv=[vroot]+schildren+sleaves
    assert len(sv)==len(set(sv)) and len(spalette)==s
    return {'branches':b,'leaves':sum(a),'order':1+b+sum(a),'sum':s,'difference':k}

def partitions_exact(total,parts,cap):
    if parts==0:
        if total==0:yield ()
        return
    if total<0 or total>parts*cap:return
    for top in range(min(total,cap),-1,-1):
        for rest in partitions_exact(total-top,parts-1,top):yield (top,)+rest

def main():
    profiles=0;matching_count=0;constructions=[]
    for b in range(1,8):
        matchings=list(maximum_matchings(b))
        for z in combinations_with_replacement(range(5),b):
            leaves=tuple(reversed(z));want=indices(leaves)[1]
            got=min(subset_threshold(leaves,M) for M in matchings)
            assert got==want,(leaves,want,got)
            profiles+=1;matching_count+=len(matchings)
    rng=random.Random(501204)
    for _ in range(100):
        b=rng.randrange(1,15)
        leaves=[rng.randrange(0,20) for _ in range(b)]
        constructions.append(check_construct(leaves))
    for g in range(1,31):
        leaves=[4*g-1]*(4*g-2)+[2*g]
        assert indices(leaves)==(4*g,3*g)
        assert 1+len(leaves)+sum(leaves)==16*g*g-6*g+2
        if g<=8:constructions.append(check_construct(leaves))
    min_order={};pair_minima={};small_profiles=0
    for n in range(2,22):
        for b in range(1,n):
            for leaves in partitions_exact(n-1-b,b,n-1):
                s,k=indices(leaves);gap=k-divceil(s,2)
                pair_minima.setdefault((s,k),n)
                expected=(s+1 if k==divceil(s,2) else 2*k*(2*s-1)-2*s*s+2)
                assert k<=((3*s+1)//4) and n>=expected
                if gap>0:min_order.setdefault(gap,{'order':n,'leaves':list(leaves),'sum':s,'difference':k})
                assert gap<=0 or n>=16*gap*gap-6*gap+2
                small_profiles+=1
    assert min_order[1]['order']==12
    for (s,k),n in pair_minima.items():
        expected=(s+1 if k==divceil(s,2) else 2*k*(2*s-1)-2*s*s+2)
        assert n==expected
    fixed_pairs=0
    for s in range(1,61):
        for k in range(divceil(s,2)+1,(3*s+1)//4+1):
            q=2*k-s-1;b=2*q+1
            leaves=[s-1]*(b-1)+[s-1-q]
            assert indices(leaves)==(s,k)
            assert 1+b+sum(leaves)==2*k*(2*s-1)-2*s*s+2
            fixed_pairs+=1
    print(json.dumps({'status':'PASS','demand_profiles_all_matchings':profiles,'matching_profiles':matching_count,'constructed_labelings':len(constructions),'small_rooted_tree_profiles':small_profiles,'small_minima':min_order,'pruned_families_checked':30,'fixed_index_pairs_checked':fixed_pairs,'small_pair_minima_checked':len(pair_minima),'construction_samples':constructions[:5]},indent=2))

if __name__=='__main__':main()
