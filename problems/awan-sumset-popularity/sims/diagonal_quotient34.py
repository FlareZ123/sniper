"""Exact diagnostics for the diagonal-quotient and high-multiplicity lemmas.
Uses area_moments34.py and support_span99.py. Synthetic masks retain all
singletons and both joins at each endpoint of an active internal diagonal.
They need not be realizable by a height cutoff. No finite test proves the theorem.
"""
from area_moments34 import *
from ear_transfer34 import canonical
import sys

def forms(F,z):
    L=fan_order(F)
    singles={canonical(p):coeff(F,(p,),z) for p in L}
    triangles=[]; joins=[]
    for p,q in combinations(L,2):
        r=add(p,q)
        if abs(det(p,q))==1 and r in F:
            triangles.append(frozenset(map(canonical,(p,q,r))))
            joins.append([coeff(F,(p,r),z),coeff(F,(q,r),z)])
    assert len(triangles)==len(F)-2
    edges=[]; graph=[[] for _ in triangles]
    for i,j in combinations(range(len(triangles)),2):
        I=triangles[i]&triangles[j]
        if len(I)==2:
            p,q=I
            edges.append((i,j,I,tuple(a+b for a,b in zip(singles[p],singles[q]))))
            graph[i].append(j);graph[j].append(i)
    assert len(edges)==len(F)-3
    return singles,triangles,joins,edges,graph

def test_mask(singles,triangles,joins,edges,active,J,stats,tag):
    pos=list(singles.values()); dg=[edges[t][3] for t in active]
    neg=[joins[i][j] for i,j in J]
    for t in active:
        i,j,_,_=edges[t]
        assert all((u,v) in J for u in (i,j) for v in (0,1))
    d=rank([v[2:] for v in dg+pos+neg])-rank([v[2:] for v in dg])
    assert d>=2,(triangles,edges,active,J,d)
    stats[tag]+=1
    stats['min_quotient']=min(stats.get('min_quotient',d),d)
    if len(active)>=2:
        A=[edges[t][2] for t in active]
        if set.intersection(*(set(e) for e in A)):
            stats['star_masks']+=1
        elif all(a&b for a,b in combinations(A,2)):
            assert len(A)==3 and len(set.union(*(set(e) for e in A)))==3
            stats['triangle_masks']+=1
        else:stats['disjoint_edge_masks']+=1

def check(z,F,h,rng,stats):
    S,T,J,E,G=forms(F,z); Z=sum((list(x) for x in z),[])
    active=[t for t,e in enumerate(E) if dot(e[3],Z)<=h]
    neg={(i,j) for i in range(len(T)) for j in (0,1) if dot(J[i][j],Z)<=h}
    test_mask(S,T,J,E,active,neg,stats,'actual_masks')
    candidates=[list(range(len(E))),[i for i in range(len(E)) if rng.randrange(2)]]
    for i,t in enumerate(T):
        if len(G[i])==3:
            candidates.append([a for a,e in enumerate(E) if i in e[:2]])
    for active in candidates:
        neg={(i,j) for i in range(len(T)) for j in (0,1) if rng.randrange(2)}
        for a in active:
            i,j,_,_=E[a]
            neg.update((u,v) for u in (i,j) for v in (0,1))
        test_mask(S,T,J,E,active,neg,stats,'synthetic_masks')

def main():
    n=int(sys.argv[1]) if len(sys.argv)>1 else 1000
    rng=Random(341213)
    for k in (5,6,7,8):
        stats=Counter()
        for _ in range(500000):
            h=rng.randrange(20,300);s=sample(k,h,rng)
            if s is None:continue
            z,P=s;F=minimum_fan(P,0)
            if len(F)<3:continue
            check(z,F,h,rng,stats)
            stats['max_fan']=max(stats['max_fan'],len(F))
            if stats['actual_masks']>=n:break
        assert stats['actual_masks']==n
        print(k,dict(stats),flush=True)
if __name__=='__main__':main()
