from collections import defaultdict
from math import comb
from functools import lru_cache

# Independent partial matching enumeration, pairwise statistics, not rank weights.
def matchings(points, singles):
    if not points:
        if singles==0: yield (), ()
        return
    a,*tail=points
    if singles:
        for arcs,ss in matchings(tail,singles-1): yield arcs,(a,)+ss
    for j,b in enumerate(tail):
        for arcs,ss in matchings(tail[:j]+tail[j+1:],singles): yield ((a,b),)+arcs,ss

def stats(arcs,ss):
    C=N=D=0
    for i,(a,b) in enumerate(arcs):
        for c,d in arcs[i+1:]:
            if b<c: D+=1
            elif b<d: C+=1
            else: N+=1
        for u in ss:
            if u<a: N+=1
            elif u<b: C+=1
            else: D+=1
    return C,N,D

def path_polynomial(n,k):
    U,D=n-1,n-k
    @lru_cache(None)
    def go(u,d):
        if u==U and d==D: return {(0,0,0):1}
        p=defaultdict(int)
        if u<U:
            for (c,e,a),v in go(u+1,d).items(): p[c,e,a+d]+=v
        if d<D and u>d:
            for (c,e,a),v in go(u,d+1).items():
                for j in range(u-d): p[c+j,e+u-d-1-j,a]+=v
        return dict(p)
    return go(0,0)

if __name__ == "__main__":
    cols=terms=objects=0
    for n in range(1,11):
        for k in range(1,n+1):
            p=path_polynomial(n,k)
            T=comb(n-1,2)-comb(k-1,2)
            expected={(c,T-d-c,d) for d in range(T+1) for c in range(T-d+1)}
            assert set(p)==expected
            for d in range(T+1):
                row=[p[c,T-d-c,d] for c in range(T-d+1)]
                assert row==row[::-1]
                assert all(row[i]<=row[i+1] for i in range(len(row)//2))
            if n<=7:
                direct=defaultdict(int)
                for arcs,ss in matchings(list(range(2*n-k-1)),k-1):
                    direct[stats(arcs,ss)]+=1
                    objects+=1
                assert direct==p
            cols+=1; terms+=len(p)
    print('columns:',cols,'support points:',terms,'direct matchings:',objects)
