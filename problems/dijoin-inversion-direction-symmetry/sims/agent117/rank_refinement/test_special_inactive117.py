"""Literal test of the single-cross, distinct odd B-mark component census."""
from collections import Counter
from test_inactive117 import matchings
from test_marked_inactive117 import data
from marked_inactive117 import special_distribution,moment,distribution

def is_special(N,B,mark):
    parent=list(range(N))
    def find(i):
        while parent[i]!=i:
            parent[i]=parent[parent[i]];i=parent[i]
        return i
    for u,v in B:
        x,y=find(u//2),find(v//2)
        if x!=y:parent[x]=y
    u,v=B[mark]
    if u%2==v%2:return False
    a,b=find(0),find(u//2)
    if a==b:return False
    return sum(find(x//2)==b and x%2!=y%2 for x,y in B)==1

if __name__=='__main__':
    total=0;special=0
    for N in range(1,7):
        counts=Counter()
        for B in matchings(list(range(2*N))):
            for mark in range(N):
                total+=1
                if is_special(N,B,mark):
                    l,o,cat,C,q,J,kind=data(N,B,mark)
                    assert kind=='cross' and cat in ('eo','oo')
                    counts[l,o,cat,C,q,J]+=1
        for l in range(1,N+1):
            for o in range(l+1):
                for cat in ('se','so','ee','oo','eo'):
                    for C in range(N+1):
                        for q in range(3):
                            observed=sum(v for (ll,oo,ca,CC,qq,J),v in counts.items() if (ll,oo,ca,CC,qq)==(l,o,cat,C,q))
                            assert moment(N,l,o,cat,C,q,0,'special',N)==observed,(N,l,o,cat,C,q,observed)
                            ds=special_distribution(N,l,o,cat,C,q,N)
                            assert ds==tuple(counts[l,o,cat,C,q,j] for j in range(len(ds)))
                            cross=distribution(N,l,o,cat,C,q,'cross',N)
                            assert all(v<=cross[j] for j,v in enumerate(ds))
        special+=sum(counts.values())
        print('N',N,'special marked matchings',sum(counts.values()),'PASS',flush=True)
    print('TOTAL_LITERAL_MARKED_MATCHINGS',total,'SPECIAL',special)
