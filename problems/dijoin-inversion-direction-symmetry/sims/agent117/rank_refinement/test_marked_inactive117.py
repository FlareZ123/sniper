"""Literal exact marked/inactive/cross/color component census."""
from collections import Counter
from test_inactive117 import matchings
from marked_inactive117 import distribution,moment
from math import comb

def data(N,B,mark):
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
    a=find(0);u,v=B[mark];b=find(u//2)
    pa,pb=sizes[a]%2,sizes[b]%2
    cat=('so' if pa else 'se') if a==b else ('oo' if pa and pb else 'ee' if not pa and not pb else 'eo')
    q=len({a,b}-active)
    return len(sizes),sum(s%2 for s in sizes.values()),cat,sum(x%2!=y%2 for x,y in B),q,len(sizes)-len(active),('cross' if u%2!=v%2 else 'same')

if __name__=='__main__':
    total=0
    for N in range(1,7):
        counts=Counter(data(N,B,mark) for B in matchings(list(range(2*N))) for mark in range(N))
        keys={key[:5]+key[6:] for key in counts}
        for l,o,cat,C,q,kind in keys:
            ds=distribution(N,l,o,cat,C,q,kind,N)
            assert tuple(counts[l,o,cat,C,q,j,kind] for j in range(len(ds)))==ds,(N,l,o,cat,C,q,kind,ds)
            for j in range(l-o+1):
                literal=sum(count*comb(J,j) for (ll,oo,ca,CC,qq,J,ki),count in counts.items() if (ll,oo,ca,CC,qq,ki)==(l,o,cat,C,q,kind) and J>=j)
                assert literal==moment(N,l,o,cat,C,q,j,kind,N)
        for l in range(1,N+1):
            for o in range(l+1):
                for cat in ('se','so','ee','oo','eo'):
                    for C in range(N+1):
                        for q in range(3):
                            for kind in ('same','cross'):
                                observed=sum(v for (ll,oo,ca,CC,qq,J,ki),v in counts.items() if (ll,oo,ca,CC,qq,ki)==(l,o,cat,C,q,kind))
                                assert moment(N,l,o,cat,C,q,0,kind,N)==observed
        total+=sum(counts.values())
        print('N',N,'marked matchings',sum(counts.values()),'PASS',flush=True)
    print('TOTAL_LITERAL_MARKED_MATCHINGS',total)
