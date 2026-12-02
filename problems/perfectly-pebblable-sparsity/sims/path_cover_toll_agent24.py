"""Exact small-graph checks for the path-cover multi-root parity obstruction."""
from functools import lru_cache
import networkx as nx

def parameters(g):
    n=len(g); edges=[sum(1<<v for v in g[u]) for u in range(n)]
    ends=[0]*(1<<n)
    for mask in range(1,1<<n):
        if mask.bit_count()==1: ends[mask]=mask; continue
        for v in range(n):
            b=1<<v
            if mask&b and ends[mask^b]&edges[v]: ends[mask]|=b
    pc=[0]*(1<<n); cc=[0]*(1<<n)
    for mask in range(1,1<<n):
        if ends[mask]:pc[mask]=1
        else:
            bit=mask&-mask; best=mask.bit_count(); sub=mask
            while sub:
                if sub&bit and ends[sub]:best=min(best,1+pc[mask^sub])
                sub=(sub-1)&mask
            pc[mask]=best
        seen=mask&-mask
        while True:
            nxt=seen
            for u in range(n):
                if seen>>u&1:nxt|=edges[u]&mask
            if nxt==seen:break
            seen=nxt
        cc[mask]=1+cc[mask^seen]
    return pc,cc,edges

def odd_alloc(total,k):
    if k==1:
        if total>=3 and total%2:yield (total,)
        return
    for v in range(3,total-3*(k-1)+1,2):
        for tail in odd_alloc(total-v,k-1):yield (v,)+tail

def main():
    atlas=[g for g in nx.graph_atlas_g() if len(g)>0]
    stronger=0; ratio_min=100; examples=[]; checked=0; graphs=0; states=0; cutoff=14
    for g in atlas:
        n=len(g); pc,cc,edges=parameters(g)
        P=max(mask.bit_count()+2*pc[mask] for mask in range(1<<n))
        F=max(mask.bit_count()+2*cc[mask] for mask in range(1<<n))
        if P>F:
            stronger+=1
            if len(examples)<3:examples.append((n,list(g.edges()),P,F))
        ratio_min=min(ratio_min,(3*P+g.number_of_edges())/n)
        if n>6 or n<2 or not nx.is_connected(g):continue
        graphs+=1
        @lru_cache(None)
        def stackable(c):
            if sum(x>0 for x in c)<=1:return True
            for u,x in enumerate(c):
                if x>=2:
                    for v in g[u]:
                        d=list(c);d[u]-=2;d[v]+=1
                        if stackable(tuple(d)):return True
            return False
        for rm in range(1,1<<n):
            roots=[u for u in range(n) if rm>>u&1]
            if any(edges[u]&rm for u in roots):continue
            dist=[min(nx.shortest_path_length(g,u,r) for r in roots) for u in range(n)]
            for j in range(2, max(dist+[2])+1):
                far=sum(1<<u for u in range(n) if dist[u]>=j)
                sm=far
                while True:
                    if len(roots)+sm.bit_count()>=2:
                        M=(1<<(j-1))*pc[sm]+3*len(roots)
                        if M+sm.bit_count()<=cutoff:
                            for alloc in odd_alloc(M,len(roots)):
                                c=[int(sm>>u&1) for u in range(n)]
                                for u,a in zip(roots,alloc):c[u]=a
                                assert not stackable(tuple(c)),(list(g.edges()),rm,sm,j,c)
                                checked+=1
                    if sm==0:break
                    sm=(sm-1)&far
        states+=stackable.cache_info().currsize
    print('atlas',len(atlas),'strict optimized P>F',stronger,'min (3P+e)/n',ratio_min,'examples',examples)
    print('connected graphs',graphs,'literal witness checks',checked,'memo states',states,'mass cap',cutoff,'PASS')
if __name__=='__main__':main()
