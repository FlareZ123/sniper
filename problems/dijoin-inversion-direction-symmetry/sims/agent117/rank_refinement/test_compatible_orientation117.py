"""Literal signed component parity and exact compatible-orientation census."""
from collections import Counter
from test_inactive117 import matchings
from test_marked_inactive117 import data
from test_special_inactive117 import is_special
from compatible_orientation117 import low_a1_distribution
from odd_eligible117 import eligible_distribution

def prefix_labels(N,B,mark):
    edges=[[] for _ in range(2*N)]
    def edge(u,v,p):
        edges[u].append((v,p));edges[v].append((u,p))
    for i in range(N):edge(2*i,2*i+1,int(i!=0))
    for j,(u,v) in enumerate(B):edge(u,v,int(j==mark))
    values={}
    def force(u,value):
        todo=[(u,value)]
        while todo:
            v,w=todo.pop()
            if v in values:
                assert values[v]==w
                continue
            values[v]=w;todo.extend((x,w^p) for x,p in edges[v])
    force(0,1)
    for u in range(2*N):
        if u not in values:force(u,0)
    return values

def favored(N,B,mark):
    values=prefix_labels(N,B,mark)
    return sum(values[u] for j,(u,v) in enumerate(B) if j!=mark and u%2!=v%2)%2==0

def maximal_radical(N,B,mark):
    values=prefix_labels(N,B,mark)
    parent=list(range(N))
    def find(i):
        while parent[i]!=i:
            parent[i]=parent[parent[i]];i=parent[i]
        return i
    for u,v in B:
        x,y=find(u//2),find(v//2)
        if x!=y:parent[x]=y
    b=find(B[mark][0]//2);parities=Counter()
    for u in range(0,2*N,2):parities[find(u//2)]^=values[u]
    return all(v==0 for c,v in parities.items() if c!=b)

if __name__=='__main__':
    total=successful=0
    for N in range(1,7):
        counts=Counter()
        for B in matchings(list(range(2*N))):
            for mark in range(N):
                total+=1
                l,o,cat,C,q,J,kind=data(N,B,mark)
                if kind!='cross' or not ((o==0 and cat=='se') or (o==2 and cat=='oo')):continue
                assert q==0
                if favored(N,B,mark):
                    counts[l,cat,C,J,'cross']+=1
                    if is_special(N,B,mark):counts[l,cat,C,J,'special']+=1
        for l in range(1,N+1):
            for C in range(N+1):
                for cat in ('se','oo'):
                    for kind in ('cross','special'):
                        ds=low_a1_distribution(N,l,cat,C,kind,N)
                        assert ds==tuple(counts[l,cat,C,j,kind] for j in range(len(ds))),(N,l,cat,C,kind,ds,counts)
                        assert sum(counts[ll,ca,cc,j,ki] for ll,ca,cc,j,ki in counts if (ll,ca,cc,ki)==(l,cat,C,kind))==sum(ds)
                        eligible=eligible_distribution(N,l,cat,C,0,kind,N)
                        assert all(v<=ds[j] for j,v in enumerate(eligible))
        successes=sum(v for key,v in counts.items() if key[-1]=='cross')
        successful+=successes
        print('N',N,'favored-low marked matchings',successes,'PASS',flush=True)
    print('TOTAL_LITERAL_MARKED_MATCHINGS',total,'FAVORED_LOW',successful)
