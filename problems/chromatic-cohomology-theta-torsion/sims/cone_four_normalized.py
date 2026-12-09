#!/usr/bin/env python3
"""Exact normalized h0 residual presentation, independent of the literal checker.
Tests whether additional 2-primary lattice relations survive in T=Q3/(triangles).
The theorem proves all normalized residuals are integral; the algorithm checks
possible equality J_eff=J, not an assumed identity.
"""
from collections import defaultdict, Counter, deque
from itertools import product, combinations
import argparse, random, time
import networkx as nx
from cone_four_general import snf, add


def plus(*args):
    z={}
    for scale,d in args:
        for k,v in d.items():add(z,k,scale*v)
    return z

class Reduction:
    def __init__(self,G):
        self.G=nx.convert_node_labels_to_integers(G); self.n=n=len(G)
        self.edges=[(1<<u,1<<v) for u,v in G.edges()]
        self.comp={};self.norm={};self.good=defaultdict(list);self.bad=defaultdict(list)
        self.J=defaultdict(list);self.K=defaultdict(list)
        for S in range(1<<n):
            v=[i for i in range(n) if S>>i&1]
            comps=[]
            for C in nx.connected_components(G.subgraph(v)):
                root=min(C);mask=sum(1<<i for i in C)
                sub=G.subgraph(C)
                col=nx.bipartite.color(sub) if nx.is_bipartite(sub) else None
                neg=sum(1<<i for i in C if col is not None and col[i]!=col[root])
                comps.append((mask,1<<root,neg,col is not None))
            self.comp[S]=comps
            for bits in range(1<<len(comps)):
                U=sum(r for i,(m,r,neg,bip) in enumerate(comps) if bits>>i&1)
                if any(not bip and U&m for m,r,neg,bip in comps):continue
                d=S.bit_count()+U.bit_count()
                if all(bip for m,r,neg,bip in comps):self.good[d].append((S,U))
                else:self.bad[d].append((S,U))
        self.build_j();self.build_k()

    def canonical(self,S,U,good_only=False):
        key=(S,U,good_only)
        if key in self.norm:return self.norm[key]
        V=0;sign=1;good=True
        for m,r,neg,bip in self.comp[S]:
            t=U&m
            if t.bit_count()>1 or (t and not bip) or (good_only and not bip):
                self.norm[key]={};return {}
            if not bip:good=False
            if t:
                V|=r
                if t&neg:sign=-sign
        ans={(S,V):sign};self.norm[key]=ans;return ans
    def top(self,S,U):return {('t',s,u):v for (s,u),v in self.canonical(S,U,True).items()}
    def mid(self,S,U):return {('b',s,u):v for (s,u),v in self.canonical(S,U).items()}

    def build_j(self):
        for x,y in self.edges:
            other=((1<<self.n)-1)^(x|y)
            S=other
            while True:
                U=S
                while True:
                    d=S.bit_count()+U.bit_count()+2
                    rel=plus((1,self.top(S|x,U|x)),(1,self.top(S|y,U|y)),(1,self.top(S|x|y,U)))
                    if rel:self.J[d].append(rel)
                    if U==0:break
                    U=(U-1)&S
                if S==0:break
                S=(S-1)&other

    def build_k(self):
        for S in range(1<<self.n):
            edges=[(x,y) for x,y in self.edges if S&x and S&y]
            groups=defaultdict(list)
            U=S
            while True:
                groups[tuple((U&m).bit_count() for m,r,neg,bip in self.comp[S])].append(U)
                if U==0:break
                U=(U-1)&S
            for counts,states in groups.items():
                d=S.bit_count()+sum(counts)
                adj=defaultdict(list);pairs=[];coll=[]
                for U in states:
                    for x,y in edges:
                        if U&x and U&y:
                            V=U^(x|y)
                            C=plus((1,self.top(S^x,V)),(1,self.top(S^y,V)))
                            coll.append((U,self.mid(S,V),C))
                        elif bool(U&x)!=bool(U&y):
                            V=U^(x|y)
                            E=self.top(S^(x|y),U&~(x|y))
                            adj[U].append((V,E))
                            if U<V:pairs.append((U,V,E))
                root=coll[0][0] if coll else states[0]
                eps={root:1};P={root:{}};todo=[root]
                for U in todo:
                    for V,E in adj[U]:
                        if V not in eps:
                            eps[V]=-eps[U];P[V]=plus((1,E),(-1,P[U]));todo.append(V)
                assert len(eps)==len(states)
                moves=[(eps[U]+eps[V],plus((1,P[U]),(1,P[V]),(-1,E))) for U,V,E in pairs]
                if coll:
                    _,b0,C0=coll[0]
                    for c,L in moves:
                        K=plus((c//2,b0),(c,C0),(1,L))
                        if K:self.K[d-3].append(K)
                    for U,b,C in coll:
                        L=plus((eps[U],b0),(-1,b));assert all(v%2==0 for v in L.values())
                        K=plus((1,{k:v//2 for k,v in L.items()}),(eps[U],C0),(1,P[U]),(-1,C))
                        if K:self.K[d-3].append(K)
                else:
                    odd=next(((c,L) for c,L in moves if c),None)
                    for c,L in moves:
                        if odd:L=plus((1,L),(-c//odd[0],odd[1]))
                        else:assert c==0
                        if L:self.K[d-3].append(L)

    def compare(self):
        records=[];two=0
        for d in sorted(set(self.good)|set(self.J)|set(self.K)):
            keys=[('t',s,u) for s,u in self.good[d]]
            midkeys=[('b',s,u) for s,u in self.bad[d+1]]
            T=self.J[d];K=list(self.K[d])
            allkeys=set(keys+midkeys)
            assert all(set(c)<=allkeys for c in K),(self.G.edges,d,'unexpected variable')
            # Exact unit elimination of the bad h2 coordinates, preserving top.
            for k in midkeys:
                i=next((i for i,c in enumerate(K) if abs(c.get(k,0))==1),None)
                assert i is not None,(self.G.edges,d,k,'missing bad-mid pivot')
                P=K.pop(i);sg=P[k]
                K=[plus((1,c),(-sg*c.get(k,0),P)) if k in c else c for c in K]
                K=[c for c in K if c]
            idx={k:i for i,k in enumerate(keys)}
            def mats(L):return [{idx[k]:v for k,v in c.items()} for c in L]
            a=snf(len(keys),mats(T));b=snf(len(keys),mats(T+K))
            if any(v%2==0 for v in a[1]):two+=1
            assert a[0]==b[0],(self.G.edges,d,'rational discrepancy',a,b)
            if a!=b:records.append((d,a,b,K))
        return two,records

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--atlas',type=int,default=5);ap.add_argument('--cycles',type=int,default=9);ap.add_argument('--seeded',type=int,default=0);ap.add_argument('--n',type=int,default=7);args=ap.parse_args()
    t0=time.monotonic();cases=[]
    for G in nx.graph_atlas_g():
        if len(G)<=args.atlas:cases.append(('atlas',G))
    for n in range(3,args.cycles+1):cases.append(('cycle',nx.cycle_graph(n)))
    rng=random.Random(78)
    for i in range(args.seeded):cases.append(('seeded',nx.gnp_random_graph(args.n,.15+.7*rng.random(),seed=rng.randrange(2**32))))
    tot=Counter()
    for i,(tag,G) in enumerate(cases):
        two,diff=Reduction(G).compare();tot[tag]+=1;tot['2torsion grades']+=two
        if diff:
            tot['different']+=1;print('NEW K',tag,len(G),nx.to_graph6_bytes(G,header=False).decode().strip(),[(d,a,b) for d,a,b,K in diff],flush=True)
        if tag=='cycle' or i%50==0:print('checked',i+1,tag,len(G),'seconds',round(time.monotonic()-t0,2),flush=True)
    print('PASS',dict(tot),'elapsed',round(time.monotonic()-t0,2),flush=True)
if __name__=='__main__':main()
