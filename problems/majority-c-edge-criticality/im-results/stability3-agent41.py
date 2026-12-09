"""Independent exact regression for the local even-cycle theorem and decorated bouquets.

Requires networkx. Every edge subset is enumerated inside each original block;
the atlas also uses a separate whole-graph crossing-cut enumerator.
"""
from functools import lru_cache
from itertools import combinations, product
from collections import Counter
import networkx as nx

NEG = -10**8
COST = ((0,0,1),(0,1,1),(0,0,0),(0,1,2)) # F1,T,F2,B

def prediction(word):
    n=len(word)
    return ((n==4 and set(word)=={0}) or
            (n==3 and word.count(0)==2 and word.count(1)==1) or
            (2 in word and set(word)<={1,2}))

def abstract():
    count=0
    for n in range(3,8):
        masks=range(1,1<<n)
        ds=[tuple((m>>i&1)+(m>>((i-1)%n)&1) for i in range(n)) for m in masks]
        tests=[((1<<i)|(1<<j), next((v for v in range(n) if
                    ((1<<i)|(1<<j))>>v&1 and ((1<<i)|(1<<j))>>((v-1)%n)&1), -1))
               for i in range(n) for j in range(i,n)]
        for word in product(range(4),repeat=n):
            sc=[m.bit_count()-sum(COST[c][d] for c,d in zip(word,x)) for m,x in zip(masks,ds)]
            old=max(0,max(sc)-1)
            actual=all(max(s for m,s in zip(masks,sc) if m&D==D)-1+
                       (COST[word[v]][2]-COST[word[v]][1] if v>=0 else 0)==old
                       for D,v in tests)
            assert actual==prediction(word),(word,actual)
            count+=1
    return count

class CutDP:
    def __init__(self,G):
        self.G=G;self.edges=list(G.edges());self.eid={frozenset(e):i for i,e in enumerate(self.edges)}
        self.deg=dict(G.degree());self.inc={v:[] for v in G}; self.B=[]
        for b in nx.biconnected_component_edges(G):
            b=[(u,v,self.eid[frozenset((u,v))]) for u,v in b]; vs=set(v for u,w,i in b for v in (u,w)); j=len(self.B)
            self.B.append((b,vs,sum(1<<i for u,v,i in b)))
            for v in vs:self.inc[v].append(j)
        self.roots=[min(c) for c in nx.connected_components(G)]
    @lru_cache(None)
    def vmask(self,v,p):
        return sum(self.bmask(b,v) for b in self.inc[v] if b!=p)
    @lru_cache(None)
    def bmask(self,b,r):
        es,vs,bits=self.B[b];return bits+sum(self.vmask(v,b) for v in vs if v!=r)
    @lru_cache(None)
    def vertex(self,v,p,D,dparent,override=None):
        cap=(self.deg[v]-dparent-sum(1 for u,w in self.G.edges(v) if D>>self.eid[frozenset((u,w))]&1))//2
        if override is not None: cap=override
        vals=[0]+[NEG]*cap
        for b in self.inc[v]:
            if b==p: continue
            prof=self.block(b,v,D&self.bmask(b,v)); nxt=[NEG]*(cap+1)
            for i,x in enumerate(vals):
                for j,y in enumerate(prof):
                    if i+j<=cap:nxt[i+j]=max(nxt[i+j],x+y)
            vals=nxt
        return tuple(max(vals[:cap-t+1]) if t<=cap else NEG for t in range(3))
    @lru_cache(None)
    def block(self,b,r,D):
        es,vs,bits=self.B[b];res=[NEG]*3
        dp={v:sum(1 for u,w,i in es if v in (u,w) and D>>i&1) for v in vs}
        A={v:self.vertex(v,b,D&self.vmask(v,b),dp[v]) for v in vs if v!=r}
        live=[(u,v,i) for u,v,i in es if not D>>i&1]; fixed=len(es)-len(live)
        for m in range(1<<len(live)):
            deg=Counter(v for j,(u,w,i) in enumerate(live) if m>>j&1 for v in (u,w))
            if any(A[v][deg[v]]==NEG for v in A):continue
            s=fixed+m.bit_count();val=sum(A[v][deg[v]] for v in A)+(s if len(es)==1 else max(0,s-1))
            res[deg[r]]=max(res[deg[r]],val)
        return tuple(res)
    def M(self,D=0):
        return sum(1+self.vertex(v,-1,D&self.vmask(v,-1),0)[0] for v in self.roots)
    def values(self,budget=2):
        m=len(self.edges);return {h:{self.M(sum(1<<i for i in D)) for D in combinations(range(m),h)} for h in range(budget+1)}
    def clear(self):
        self.vertex.cache_clear();self.block.cache_clear();self.vmask.cache_clear();self.bmask.cache_clear()

def direct(G,edges,D):
    live=[e for i,e in enumerate(edges) if not D>>i&1];cap=dict.fromkeys(G,0)
    for u,v in live:cap[u]+=1;cap[v]+=1
    cap={v:k//2 for v,k in cap.items()}; best=0
    for m in range(1<<len(live)):
        deg=Counter(v for i,(u,w) in enumerate(live) if m>>i&1 for v in (u,w))
        if any(deg[v]>cap[v] for v in deg):continue
        H=nx.Graph();H.add_nodes_from(G);H.add_edges_from(e for i,e in enumerate(live) if not m>>i&1)
        best=max(best,nx.number_connected_components(H))
    return best

def atlas():
    graphs=checks=cycles=0
    for G in nx.graph_atlas_g():
        if any(len(b)>1 and (len(set(v for e in b for v in e))!=len(b) or any(x!=2 for x in Counter(v for e in b for v in e).values())) for b in nx.biconnected_component_edges(G)):continue
        dp=CutDP(G);m=len(dp.edges); old=dp.M();values={}
        for h in range(3):
            for D in combinations(range(m),h):
                mask=sum(1<<i for i in D);values[mask]=direct(G,dp.edges,mask);assert values[mask]==dp.M(mask);checks+=1
        for b,(es,vs,bits) in enumerate(dp.B):
            if len(es)<3 or any(dp.deg[v]%2 for v in vs):continue
            H=nx.Graph();H.add_edges_from((u,v) for u,v,i in es);order=[min(vs)];prev=None
            while len(order)<len(vs):
                w=next(w for w in H[order[-1]] if w!=prev and w not in order);prev=order[-1];order.append(w)
            word=[]
            for v in order:
                z=dp.vertex(v,b,0,0);c1=z[0]-z[1];c2=z[0]-z[2] if z[2]!=NEG else c1+1
                word.append(COST.index((0,c1,c2)))
            ok=all(values[sum(1<<i for i in D)]==old for h in (1,2) for D in combinations([i for u,v,i in es],h))
            assert ok==prediction(word),(list(G.edges()),word,ok);cycles+=1
        graphs+=1;dp.clear()
    return graphs,checks,cycles

def decorated(lengths,arities):
    G=nx.Graph();G.add_node(0);n=1;hub=0
    for L in lengths:
        vs=list(range(n,n+L-1));n+=L-1;nx.add_cycle(G,[0]+vs)
        for v in vs:
            a=arities[hub%len(arities)];hub+=1
            for _ in range(2*a+1):nx.add_cycle(G,[v,n,n+1]);n+=2
    return G

def families():
    count=checks=0
    for lengths,arities in [([3],[1]),([3,4],[1]),([3,3,3],[1]),([3]*4,[1]),([4]*4,[1]),([3,4,5,6],[1]),([5]*4,[1]),([3]*4,[1,2]),([3]*5,[1]),([7,3,3,3],[1,2])]:
        G=decorated(lengths,arities);dp=CutDP(G);p=len(lengths);m=len(dp.edges);old=dp.M();expected=1 if p==1 else 2 if p<=3 else 3
        vals=dp.values();actual=next((h for h in (1,2) if vals[h]!={old}),3)
        assert expected==actual,(lengths,arities,old,vals)
        leaf=next(es for es,vs,bits in dp.B if len(es)==3 and 0 not in vs and sum(G.degree(v)==2 for v in vs)==2)
        assert dp.M(sum(1<<i for u,v,i in leaf))>=old+1
        checks+=1+m+m*(m-1)//2+1;count+=1
        print('family',lengths,arities,'n,m',len(G),m,'M',old,'es',actual,flush=True);dp.clear()
    return count,checks

if __name__=='__main__':
    print('abstract words:',abstract(),flush=True)
    print('atlas graphs, direct deletion comparisons, even cycles:',atlas(),flush=True)
    print('families, exact deletion checks:',families(),flush=True)
