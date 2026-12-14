"""Independent literal census of inactive/cross/odd matching components."""
from collections import Counter
from math import comb
from test_inactive117 import matchings
from inactive_cross117 import moment,distribution,unmarked_tables,pack

def data(N,B):
    parent=list(range(N))
    def find(i):
        while parent[i]!=i:
            parent[i]=parent[parent[i]];i=parent[i]
        return i
    for u,v in B:
        x,y=find(u//2),find(v//2)
        if x!=y:parent[x]=y
    sizes=Counter(find(i) for i in range(N))
    active={find(u//2) for u,v in B if u%2!=v%2}
    return len(sizes),sum(s%2 for s in sizes.values()),sum(u%2!=v%2 for u,v in B),len(sizes)-len(active)

if __name__=='__main__':
    total=0
    for N in range(7):
        counts=Counter(data(N,B) for B in matchings(list(range(2*N))))
        triples=Counter()
        for (l,o,C,J),v in counts.items():triples[l,o,C]+=v
        table=unmarked_tables(N,N)[N]
        assert {pack(*k):v for k,v in triples.items()}==table
        for l,o,C in triples:
            ds=distribution(N,l,o,C,N)
            assert tuple(counts[l,o,C,j] for j in range(len(ds)))==ds
            for j in range(l-o+1):
                literal=sum(count*comb(J,j) for (ll,oo,CC,J),count in counts.items() if (ll,oo,CC)==(l,o,C) and J>=j)
                assert literal==moment(N,l,o,C,j,N),(N,l,o,C,j,literal,moment(N,l,o,C,j,N))
        total+=sum(counts.values())
        print('N',N,'matchings',sum(counts.values()),'conditional bins',len(triples),'PASS',flush=True)
    print('TOTAL_LITERAL_MATCHINGS',total)
