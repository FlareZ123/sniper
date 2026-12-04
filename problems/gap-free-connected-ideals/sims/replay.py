"""Independent face enumeration and modular boundary ranks for the gap-free theorem."""
from itertools import combinations
import networkx as nx

def rank(columns,p):
    pivots={}
    for col in columns:
        c={i:a%p for i,a in col.items() if a%p}
        while c:
            j=max(c)
            if j not in pivots:
                inv=pow(c[j],-1,p);pivots[j]={i:a*inv%p for i,a in c.items()};break
            m=c[j]
            for i,a in pivots[j].items():
                b=(c.get(i,0)-m*a)%p
                if b:c[i]=b
                else:c.pop(i,None)
    return len(pivots)

def hom(g,r,p):
    vs=list(g); n=len(vs);ix={v:i for i,v in enumerate(vs)}
    adj=[sum(1<<ix[w] for w in g[v]) for v in vs]
    faces=[[] for _ in range(n+1)];faces[0]=[0]
    for s in range(1,1<<n):
        rem=s;ok=True
        while rem:
            c=rem&-rem;front=c
            while front:
                v=front&-front;front-=v
                a=adj[v.bit_length()-1]&s&~c
                c|=a;front|=a
                if c.bit_count()>r:ok=False;break
            if not ok:break
            rem&=~c
        if ok:faces[s.bit_count()].append(s)
    ranks=[0]*(n+2)
    for k in range(1,n+1):
        pos={s:i for i,s in enumerate(faces[k-1])}
        ranks[k]=rank(({pos[s^(1<<j)]: (-1)**i for i,j in enumerate(j for j in range(n) if s>>j&1)} for s in faces[k]),p)
    return {k-1:len(faces[k])-ranks[k]-ranks[k+1] for k in range(1,n+1) if len(faces[k])!=ranks[k]+ranks[k+1]}

def gapfree(g):
    return not any(sorted(dict(g.subgraph(s).degree()).values())==[1,1,1,1] for s in combinations(g,4))

def ico():
    h=nx.Graph();h.add_nodes_from(range(12))
    for i in range(5):
        h.add_edges_from([(i,(i+1)%5),(5+i,5+(i+1)%5),(i,5+i),(i,5+(i+1)%5),(10,i),(11,5+i)])
    return nx.complement(h)

def main():
    count=0;graphcount=0
    for g in nx.graph_atlas_g():
        if not gapfree(g):continue
        graphcount+=1
        for p in (2,3):
            h1=hom(g,1,p)
            for r in range(2,len(g)+1):
                h=hom(g,r,p)
                assert {i:b for i,b in h.items() if i>=r}=={i:b for i,b in h1.items() if i>=r},(g,p,r,h,h1)
                count+=1
    g=ico();assert gapfree(g);assert nx.is_isomorphic(nx.complement(g),nx.icosahedral_graph())
    for p in (2,3,5,7):
        h1=hom(g,1,p);h2=hom(g,2,p)
        assert h1=={2:1},h1
        assert {i:b for i,b in h2.items() if i>=2}=={2:1},h2
        print('ico',p,h1,h2)
    print('PASS',graphcount,'gap-free atlas graphs;',count,'homology comparisons')
if __name__=='__main__':main()
