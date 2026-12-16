import random,itertools,networkx as nx

def calc(d,k,comp,groups,R):
    owner={v:c for c,g in enumerate(groups) for v in g}
    graph=nx.Graph();graph.add_nodes_from(range(k))
    o=0
    for i,c in enumerate(comp):
        s=set(owner[v] for v in c);graph.add_edges_from(itertools.combinations(s,2))
        if len(c)%2:o+=1
        else:
            graph.add_node(k+i);graph.add_edges_from((k+i,x) for x in s)
    Q=o-k+2*len(nx.max_weight_matching(graph,maxcardinality=True))
    sub=graph.copy();sub.remove_nodes_from(R)
    QR=o-k+2*len(nx.max_weight_matching(sub,maxcardinality=True))
    b=sum(max(0,(len(c)-1)//d) for c in comp)
    assert Q+QR>=2*(k-b-len(R)//d),(d,k,comp,groups,R,Q,QR,b)
    assert QR>=k-len(R)-b
    return Q,QR,b

def main():
    rng=random.Random(571296)
    n=0
    for d in range(2,9):
      for k in range(2,13):
        for trial in range(300):
            v=list(range(d*k));rng.shuffle(v);groups=[v[i:i+d] for i in range(0,len(v),d)]
            R=rng.sample(range(k),rng.randint(1,k));ports=[groups[c][0] for c in R];free=[x for x in v if x not in ports];rng.shuffle(free)
            comp=[[x] for x in ports];maxp=d if trial%3 else 3*d
            while free:
                z=rng.randint(1,min(maxp,len(free)));comp.append(free[:z]);free=free[z:]
            inc=nx.Graph();inc.add_nodes_from(range(k));owner={v:c for c,g in enumerate(groups) for v in g}
            for i,c in enumerate(comp):inc.add_edges_from((owner[x],k+i) for x in c)
            if not nx.is_connected(inc):continue
            Q,QR,b=calc(d,k,comp,groups,R);n+=1
            if k<=6 and trial%15==0:
                odd=sum((len(c)%2)<<j for j,c in enumerate(comp));loc={v:i for i,g in enumerate(comp) for v in g}
                def brute(gs):
                    best=0
                    for x in itertools.product(*gs):
                        m=odd
                        for y in x:m^=1<<loc[y]
                        best=max(best,m.bit_count())
                    return best
                assert Q==brute(groups)
                assert QR==brute([[g[0]] if i in R else g for i,g in enumerate(groups)])
    print('PASS connected instances',n)
if __name__=='__main__':main()
