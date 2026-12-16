"""Literal necessary-label eligibility, independently of cycle formulas."""
from collections import Counter
from test_inactive117 import matchings
from test_marked_inactive117 import data
from odd_eligible117 import eligible_oo_distribution,moment,eligible_distribution,typed_moment
from marked_inactive117 import distribution
from test_special_inactive117 import is_special

def eligible(N,B,mark):
    edges=[[] for _ in range(2*N)]
    forced=[(0,1),(1,1)]
    def edge(u,v,parity):
        edges[u].append((v,parity));edges[v].append((u,parity))
    for i in range(N):edge(2*i,2*i+1,int(i!=0))
    for j,(u,v) in enumerate(B):
        edge(u,v,int(j==mark))
        if j!=mark and u%2!=v%2:forced.extend(((u,0),(v,0)))
    values={}
    def force(u,value):
        todo=[(u,value)]
        while todo:
            v,w=todo.pop()
            if v in values:
                if values[v]!=w:return False
                continue
            values[v]=w
            todo.extend((x,w^p) for x,p in edges[v])
        return True
    for u,v in forced:
        if not force(u,v):return False
    for u in range(2*N):
        if u not in values and not force(u,0):return False
    return True

if __name__=='__main__':
    total=successful=0
    for N in range(1,7):
        counts=Counter()
        for B in matchings(list(range(2*N))):
            for mark in range(N):
                total+=1
                l,o,cat,C,q,J,kind=data(N,B,mark)
                if ((o==2 and cat=='oo') or (o==0 and cat=='se')) and eligible(N,B,mark):
                    counts[l,cat,C,q,J,kind]+=1
                    if is_special(N,B,mark):counts[l,cat,C,q,J,'special']+=1
        for l in range(1,N+1):
            for C in range(N+1):
                for cat,o in (('se',0),('oo',2)):
                    for q in range(3):
                        for kind in ('same','cross','special'):
                            ds=eligible_distribution(N,l,cat,C,q,kind,N)
                            assert ds==tuple(counts[l,cat,C,q,j,kind] for j in range(len(ds))),(N,l,cat,C,q,kind,ds,counts)
                            assert sum(counts[ll,ca,cc,qq,j,ki] for ll,ca,cc,qq,j,ki in counts if (ll,ca,cc,qq,ki)==(l,cat,C,q,kind))==sum(ds)
                            base=distribution(N,l,o,cat,C,q,kind,N)
                            assert all(v<=base[j] for j,v in enumerate(ds))
        eligible_count=sum(v for key,v in counts.items() if key[-1]!='special')
        successful+=eligible_count
        print('N',N,'eligible marked matchings',eligible_count,'eligible special',sum(v for key,v in counts.items() if key[-1]=='special'),'PASS',flush=True)
    print('TOTAL_LITERAL_MARKED_MATCHINGS',total,'ELIGIBLE',successful)
