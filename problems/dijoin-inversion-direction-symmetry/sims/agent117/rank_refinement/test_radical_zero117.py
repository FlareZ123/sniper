"""Literal independent component-bit census for c_R=0 in oo classes."""
from collections import Counter
from test_inactive117 import matchings
from test_marked_inactive117 import data
from test_special_inactive117 import is_special
from radical_zero117 import zero_distribution
from marked_inactive117 import distribution

def bits(N,B,mark):
    parent=list(range(N))
    def find(i):
        while parent[i]!=i:parent[i]=parent[parent[i]];i=parent[i]
        return i
    for u,v in B:
        a,b=find(u//2),find(v//2)
        if a!=b:parent[a]=b
    comps={}
    for i in range(N):comps.setdefault(find(i),[]).extend((2*i,2*i+1))
    a=find(0);b=find(B[mark][0]//2);values={};base=0;beta=None
    for c,vertices in comps.items():
        if c not in (a,b) and (len(vertices)//2)%2:continue
        edges={u:[] for u in vertices}
        def edge(u,v,p):edges[u].append((v,p));edges[v].append((u,p))
        for u in vertices[::2]:edge(u,u+1,int(u!=0))
        for j,(u,v) in enumerate(B):
            if find(u//2)==c:edge(u,v,int(j==mark))
        if c==a:start=0;first=1
        elif c==b:
            u,v=B[mark];start=u if u%2==0 else v;first=0
        else:start=vertices[0];first=0
        todo=[(start,first)]
        while todo:
            u,w=todo.pop()
            if u in values:assert values[u]==w;continue
            values[u]=w;todo.extend((v,w^p) for v,p in edges[u])
        bit=sum(values[u] for u in vertices if u%2==0)%2
        if c==b:beta=bit
        else:base+=bit
    return base,beta

if __name__=='__main__':
    total=zero=0
    for N in range(1,7):
        counts=Counter()
        for B in matchings(list(range(2*N))):
            for mark in range(N):
                total+=1;l,o,cat,C,q,J,kind=data(N,B,mark)
                if cat!='oo':continue
                assert q==0
                base,beta=bits(N,B,mark)
                if base:continue
                counts[l,o,C,J,kind,None]+=1
                if kind=='cross':
                    counts[l,o,C,J,kind,beta==0]+=1
                    if is_special(N,B,mark):
                        assert beta==0
                        counts[l,o,C,J,'special',None]+=1
                        counts[l,o,C,J,'special',True]+=1
        for l in range(2,N+1):
            for o in range(2,l+1):
                for C in range(N+1):
                    for kind in ('same','cross','special'):
                        for a1 in ([None] if kind=='same' else [None,False,True]):
                            ds=zero_distribution(N,l,o,C,kind,N,a1)
                            assert ds==tuple(counts[l,o,C,j,kind,a1] for j in range(len(ds))),(N,l,o,C,kind,a1,ds,counts)
                            assert sum(v for (ll,oo,cc,j,ki,ff),v in counts.items() if (ll,oo,cc,ki,ff)==(l,o,C,kind,a1))==sum(ds)
                            original=distribution(N,l,o,'oo',C,0,kind,N)
                            assert all(v<=original[j] for j,v in enumerate(ds))
        successes=sum(v for key,v in counts.items() if key[-2]!='special' and key[-1] is None)
        zero+=successes
        print('N',N,'zero-oriented oo marked matchings',successes,'PASS',flush=True)
    print('TOTAL_LITERAL_MARKED_MATCHINGS',total,'ZERO_ORIENTATIONS',zero)
