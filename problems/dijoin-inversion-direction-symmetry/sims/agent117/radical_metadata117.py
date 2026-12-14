"""Exact low radical-rank refinement of incompatible oo matching metadata.

Records are (a,r,s,clo,chi,num,J,q).  The intervals0,1,>=2 partition the
original orientation/common-kernel cells before Hamiltonian feasibility.
All other component categories retain exact_metadata117 unchanged.
"""
from functools import lru_cache as cache
from exact_metadata117 import records as old_records
from marked_inactive117 import distribution,special_distribution
from radical_rank117 import rank_distribution
from tight import rank_even_kernel

def get(xs,j):return xs[j] if j<len(xs) else 0

@cache(None)
def records(N,l,o,cat,C,cross,d,max_l=32):
    if cat!='oo' or o<4:
        return tuple((a,r,s,0,None,num,j,q) for a,r,s,num,j,q in old_records(N,l,o,cat,C,cross,d,max_l))
    if d!=N-l+2:return ()
    a0=N//2-C//2;r=N-d-rank_even_kernel(o,cat)
    kind='cross' if cross else 'same'
    totals=distribution(N,l,o,cat,C,0,kind,max_l)
    if not totals:return ()
    out=[]
    def emit(a,s,total,n0,n1,j):
        tail=total-n0-n1
        assert min(total,n0,n1,tail)>=0,(N,l,o,C,cross,d,j,a,s,total,n0,n1)
        for clo,chi,num in ((0,0,n0),(1,1,n1),(2,None,tail)):
            if num:out.append((a,r,s,clo,chi,num,j,0))
    if cross:
        specials=special_distribution(N,l,o,cat,C,0,max_l)
        low=[rank_distribution(N,l,o,C,c,'cross',max_l,False) for c in (0,1)]
        high=[rank_distribution(N,l,o,C,c,'cross',max_l,True) for c in (0,1)]
        special=[rank_distribution(N,l,o,C,c,'special',max_l,True) for c in (0,1)]
        for j,T in enumerate(totals):
            if not T:continue
            S=get(specials,j)
            emit(a0,j,T,get(low[0],j),get(low[1],j),j)
            emit(a0+1,j,T-S,get(high[0],j)-get(special[0],j),get(high[1],j)-get(special[1],j),j)
            emit(a0+1,j+1,S,get(special[0],j),get(special[1],j),j)
    else:
        rank=[rank_distribution(N,l,o,C,c,'same',max_l,None) for c in (0,1)]
        for j,T in enumerate(totals):
            if T:emit(a0,j,2*T,get(rank[0],j),get(rank[1],j),j)
    assert sum(row[5] for row in out)==2*sum(totals)
    return tuple(out)
