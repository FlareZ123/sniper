"""Exact small-fragment terminal-crossing obstruction scan (NetworkX graph atlas).
Enumerates connected simple subcubic fragments on 2..7 vertices; only those
satisfying the necessary cubic 3-edge-cut condition and having >=4 ports.
Ports are stubs, so multiple ports can be incident to a vertex. For each
desired terminal mask U enumerate every internal-edge and active-port mask
with every component touching an active port and with zero parity mismatch
(target odd-degree set V\\U). Form the union of pairs of ports connected
within some such component. A disconnection partition with >=2 stubs on
each side would be a candidate obstruction to a zero-defect crossing.
"""
import networkx as nx
from collections import Counter

def cross_unions(G):
    n=len(G); es=list(G.edges()); ports=[v for v in range(n) for _ in range(3-G.degree(v))]
    p=len(ports); N=1<<p; ep=[0]*N
    for m in range(1,N):
        bit=m&-m; ep[m]=ep[m^bit]^(1<<ports[bit.bit_length()-1])
    stubmask=[sum(1<<j for j,v in enumerate(ports) if v==u) for u in range(n)]
    unions=[[0]*p for _ in range(1<<n)]
    for mask in range(1<<len(es)):
        parent=list(range(n)); parity=0
        def find(v):
            while parent[v]!=v: v=parent[v]
            return v
        for i,(u,v) in enumerate(es):
            if mask>>i&1:
                parent[find(u)]=find(v); parity^=(1<<u)|(1<<v)
        cm={}
        for v in range(n):
            r=find(v); cm[r]=cm.get(r,0)|stubmask[v]
        if not all(cm.values()): continue
        groups=list(cm.values())
        for x in range(1,N):
            active=[g&x for g in groups]
            if not all(active): continue
            U=((1<<n)-1)^(parity^ep[x])
            out=unions[U]
            for a in active:
                b=a
                while b:
                    j=b&-b; b^=j; out[j.bit_length()-1]|=a^j
    return ports,unions

def components(union):
    todo=(1<<len(union))-1; out=[]
    while todo:
        comp=todo&-todo; front=comp
        while front:
            b=front&-front; front^=b
            new=union[b.bit_length()-1]&~comp
            front|=new; comp|=new
        todo&=~comp; out.append(comp)
    return out

def main():
    hist=Counter(); tested=0; obstructions=[]
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or not nx.is_connected(G) or max(dict(G.degree()).values())>3: continue
        G=nx.convert_node_labels_to_integers(G)
        p=3*n-2*G.number_of_edges()
        if p<4: continue
        es=[(1<<a)|(1<<b) for a,b in G.edges()]
        if any(3*x.bit_count()-2*sum(e&x==e for e in es)<3 for x in range(1,1<<n)): continue
        hist[n,p]+=1
        ports,unions=cross_unions(G)
        for U,union in enumerate(unions):
            tested+=1
            cc=components(union)
            for m in range(1,1<<(len(cc)-1)):
                A=sum(cc[i] for i in range(len(cc)) if m>>i&1)
                B=((1<<p)-1)^A
                if min(A.bit_count(),B.bit_count())>=2:
                    obstructions.append((n,list(G.edges()),ports,U,A,B))
    print("eligible",sum(hist.values()),"terminal masks",tested,"hist",sorted(hist.items()))
    print("obstructions",obstructions)
    assert sum(hist.values())==74 and not obstructions

if __name__=="__main__": main()
