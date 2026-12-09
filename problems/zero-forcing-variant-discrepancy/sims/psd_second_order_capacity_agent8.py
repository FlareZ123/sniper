"""Exact sanity checks for second-order serial PSD capacity.
Run with --atlas for NetworkX graph atlas tests. No finite test is a proof premise.
"""
from functools import lru_cache
from itertools import combinations
import argparse

def word_bound(k,c):
    @lru_cache(None)
    def f(a,j):
        A=min(a,k-j)+1
        if a==k-2:z=A+2*(k-j)+1
        else:z=max(A+f(a+1,j),A+f(a+1,j+1))
        if j<a:z=max(z,min(a,k-j-2)+1+f(a,j+1))
        return z
    return k+f(c,0)

def reordered(k,c):
    a=k-2
    return max(k+(a*(a+1)-c*(c+1))//2+b*(k-1)-b*(b-1)//2
               +min(a,k-b)+1+2*(k-b)+1 for b in range(a+1))

def check_words():
    count=0
    for k in range(3,81):
        for c in range(k-1):
            v=word_bound(k,c)
            assert v==reordered(k,c)
            assert v<=k*k-k+9
            for a in range(c,k-2):
                for j in range(a):
                    AB=min(a,k-j)+min(a+1,k-j-2)
                    BA=min(a,k-j-2)+min(a,k-j-1)
                    assert AB>=BA
                    if a>=k-j-1:assert AB-BA >= (a>=k-j)
            count+=1
    print('abstract DP cases:',count,'PASS')

def comps(adj,white):
    while white:
        todo=white&-white; C=todo
        while todo:
            x=todo&-todo;todo-=x
            new=adj[x.bit_length()-1]&white&~C
            C|=new;todo|=new
        yield C
        white&=~C

def steps(adj,seed):
    n=len(adj);blue=seed;allm=(1<<n)-1;chronology=[]
    while blue!=allm:
        F=0;sources={}
        for C in comps(adj,allm^blue):
            for u,adj_u in enumerate(adj):
                if (blue>>u)&1:
                    W=adj_u&C
                    if W and not W&(W-1):
                        F|=W;sources[W.bit_length()-1]=u
        if not F:return None
        chronology.append((blue,F,sources));blue|=F
    return chronology

def check_pair(adj,slow,S,T):
    n=len(adj);k=S.bit_count();allm=(1<<n)-1
    component={};witness={}
    for C in comps(adj,allm^S):
        for v in range(n):
            if C>>v&1:
                component[v]=C
                witness[v]=next(u for u in range(n) if S>>u&1 and adj[u]&C==1<<v)
    c=(S&T).bit_count();a=c;used=set();j=0;exceptions=[];run=[]
    if c>=k-1:return 0
    for blue,F,sources in slow:
        assert F.bit_count()==1
        v=F.bit_length()-1;u=sources[v]
        if not (S>>u&1 or S>>v&1):
            run.append((u,v));continue
        r=len(run);assert r<=min(a,k-j)
        if r:
            C=component[run[0][1]]
            assert all(component[x]==component[y]==C for x,y in run)
            assert len({witness[x] for x,y in run})==r
            assert all((blue>>witness[x])&1 for x,y in run)
            assert all(witness[y] not in used for x,y in run)
        if S>>v&1:a+=1
        else:
            assert S>>u&1
            base=min(a,k-j-2)
            if r>base:
                assert r==base+1 and r==k-j-1
                rem=C&~blue
                assert rem.bit_count()==1 and not (rem>>v&1)
                x=rem.bit_length()-1;W=adj[x]&S&~blue
                assert W.bit_count()==1
                exceptions.append((x,W.bit_length()-1,a,j))
        if S>>u&1:
            assert u not in used
            used.add(u);j+=1
        run=[]
        if a==k-1:
            white=allm^(blue|F)
            occupied={component[v] for v in component if white>>v&1}
            assert len(occupied)<=2
            assert white.bit_count()<=2*(k-j)+1
            break
    if exceptions:
        assert len({x for x,s,a,j in exceptions})==len(exceptions)
        assert len(exceptions)<=k-exceptions[0][2]+1
    assert n<=k*k-k+13
    return len(exceptions)

def check_atlas():
    import networkx as nx
    graphs=pairs=exceptions=0
    for G in nx.graph_atlas_g():
        if not G:continue
        n=len(G);adj=[sum(1<<v for v in G[u]) for u in range(n)]
        for k in range(1,n):
            minseeds=[]
            for S in combinations(range(n),k):
                s=sum(1<<v for v in S);z=steps(adj,s)
                if z is not None:minseeds.append((s,z))
            if minseeds:break
        else:continue
        fast=[(s,z) for s,z in minseeds if len(z)==1]
        slow=[(s,z) for s,z in minseeds if len(z)==n-k]
        if not fast or not slow:continue
        graphs+=1
        for S,fs in fast:
            for T,ss in slow:
                if k>=3:exceptions+=check_pair(adj,ss,S,T)
                pairs+=1
    print('atlas graphs:',graphs,'fast/slow pairs:',pairs,'exceptional runs:',exceptions,'PASS')

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--atlas',action='store_true');args=parser.parse_args()
    check_words()
    if args.atlas:check_atlas()
