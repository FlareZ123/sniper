"""Literal matching-component census independently checks exact moments."""
from collections import Counter
from math import comb
from inactive117 import moment,distribution,tail

def matchings(xs):
    if not xs:
        yield []
        return
    x=xs[0]
    for i in range(1,len(xs)):
        y=xs[i]
        for tail in matchings(xs[1:i]+xs[i+1:]):yield [(x,y)]+tail

def data(N,B):
    parent=list(range(N))
    def find(i):
        while parent[i]!=i:
            parent[i]=parent[parent[i]];i=parent[i]
        return i
    for u,v in B:
        x,y=find(u//2),find(v//2)
        if x!=y:parent[x]=y
    components={find(i) for i in range(N)}
    active={find(u//2) for u,v in B if u%2!=v%2}
    return len(components),len(components-active)

if __name__=='__main__':
    total=0
    for N in range(7):
        counts=Counter(data(N,B) for B in matchings(list(range(2*N))))
        total+=sum(counts.values())
        for l in range(N+1):
            ds=distribution(N,l)
            assert tuple(counts[l,j] for j in range(len(ds)))==ds,(N,l,counts,ds)
            for j in range(l+1):
                literal=sum(count*comb(J,j) for (ll,J),count in counts.items() if ll==l and J>=j)
                assert literal==moment(N,l,j),(N,l,j,literal,moment(N,l,j))
                assert tail(N,l,j)==sum(count for (ll,J),count in counts.items() if ll==l and J>=j)
        print('N',N,'matchings',sum(counts.values()),'PASS',flush=True)
    print('TOTAL_LITERAL_MATCHINGS',total)
