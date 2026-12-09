"""Literal synchronous reproduction of Agent8 staged schedule for r=3."""
from itertools import combinations

def schedule(k):
    if k==1:return [(0,),(1,),(2,)]
    if k==3:return [(0,5,8),(2,5,6),(0,5,7),(1,4,8),(1,3,6),(0,3,6),(1,4,5),(0,1,3),(0,1,2),(3,4,5)]
    if k<4:raise ValueError('k=2 handled by earlier theorem')
    def row(j,a,old,Q):
        apts={0} if a==0 else {2} if a==2 else {0,2} if a==3 else set()
        assert a!=3 or j==k-1
        tail={3*i+a for i in range(j+1,k)} if a!=3 else set()
        out=tuple(sorted(set(old)|{3*j+x for x in Q}|apts|tail))
        assert len(out)==k
        return out
    seq=[tuple(3*i for i in range(k)),tuple(3*i+1 for i in range(k))]
    seq += [row(1,0,(),(1,)),row(1,0,(),(2,)),row(1,0,(1,),())]
    for j in range(2,k-1):
        X=[1]+list(range(3,3*j));T=X[:j];S=X[j:2*j-2]
        seq += [row(j,0,S,(0,1)),row(j,2,T,()),row(j,0,T,())]
    j=k-1;X=[1]+list(range(3,3*j));S=X[:j-1];C=X[j-1:2*j]
    seq += [row(j,0,S,(1,)),row(j,2,S,(1,)),row(j,1,C,()),row(j,3,S,())]
    assert len(seq)==3*k
    return seq+[None,None]

def replay(k):
    n=3*k;universe=(1<<n)-1
    vertices={sum(1<<x for x in t) for t in combinations(range(n),k)}
    B=set();delta=set();counts=[];replacements=0
    for t,src in enumerate(schedule(k),1):
        # Newly legal witness pairs include a vertex first burned last round.
        spread={universe^v^w for v in delta for w in B if not v&w}
        p=sum(1<<x for x in src) if src is not None else -1
        if p in B or p in spread or p<0:
            unburned=vertices-B-spread
            if unburned:p=min(unburned)
            elif vertices-B:p=min(vertices-B)
            else:break
            replacements+=1
        delta=(spread|{p})-B;B|=delta
        assert B<=vertices
        counts.append(len(B))
    assert B==vertices,(k,len(B),len(vertices),counts)
    assert len(counts)<=3*k+2
    if k==3:assert len(counts)==10
    print('k',k,'rounds',len(counts),'vertices',len(B),'source replacements',replacements,'counts',counts)

if __name__=='__main__':
    import sys
    for k in list(map(int,sys.argv[1:])) or [1,3,4,5,6]:replay(k)
