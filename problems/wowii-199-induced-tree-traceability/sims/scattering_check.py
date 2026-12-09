"""Exhaustive atlas check, plus seeded random graphs. No computation is needed by the proof."""
import networkx as nx
from random import Random

def components(a,s):
    out=[]
    while s:
        q=c=s&-s
        while q:
            b=q&-q;q^=b
            ns=a[b.bit_length()-1]&s&~c;c|=ns;q|=ns
        out.append(c);s^=c
    return out

def data(g):
    n=len(g); a=[sum(1<<j for j in g[i]) for i in range(n)]; full=(1<<n)-1
    k=n-1;t=1
    for s in range(1,full+1):
        c=components(a,s)
        if len(c)>1:k=min(k,n-s.bit_count())
        elif s.bit_count()>t and sum((a[i]&s).bit_count() for i in range(n) if s>>i&1)==2*(s.bit_count()-1):t=s.bit_count()
    return a,k,t

def check(g):
    n=len(g);a,k,t=data(g)
    if t>k+2:return None
    cuts=0; tight=0
    for s in range(1,(1<<n)-1):
        parts=components(a,((1<<n)-1)^s)
        c=len(parts)
        if c<2:continue
        cuts+=1
        inc=[{j for j,p in enumerate(parts) if a[i]&p} for i in range(n) if s>>i&1]
        assert max(map(len,inc))<=k+1
        high=[x for x in inc if len(x)==k+1]
        assert all(x&y for i,x in enumerate(high) for y in high[i+1:]),(g.edges(),s,k,t,high)
        assert c<=s.bit_count()+1,(g.edges(),s,k,t)
        if c==s.bit_count()+1:
            tight+=1
            assert k<=len(high)<=2*k-1
    return cuts,tight

def main():
    rng=Random(291992026);counts={}
    groups={'atlas':(g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g)), 'random':(nx.gnp_random_graph(n,p,seed=rng.randrange(1<<32)) for n in range(8,13) for p in (0.25,0.4,0.55,0.7,0.85) for _ in range(40))}
    for key,gs in groups.items():
        count=[0,0,0,0]
        for g in gs:
            if not nx.is_connected(g):continue
            count[0]+=1
            result=check(g)
            if result is not None:
                count[1]+=1;count[2]+=result[0];count[3]+=result[1]
        counts[key]=count
    print('columns: connected graphs, qualifying graphs, separating cuts, equality cuts')
    print('PASS',counts)
if __name__=='__main__':main()
