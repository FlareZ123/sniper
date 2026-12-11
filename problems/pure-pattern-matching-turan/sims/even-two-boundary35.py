"""Exact finite certificate for the all-even-k n=2k+2 X,N theorem.
No external packages. Analytic affine transport in the associated proof.
"""
from functools import lru_cache
from itertools import combinations

P = [(1,2,1,4,2),(1,1,1,1,2),(0,1,0,1,1),(1,4,1,4,2),
     (1,0,3,2,2),(0,3,2,3,3),(1,0,1,0,2),(1,0,1,1,2),
     (1,0,1,3,2),(1,0,2,3,3),(0,0,1,3,1),(1,1,1,4,2),
     (1,3,1,3,2),(1,3,1,4,2),(0,1,1,3,2),(0,1,0,3,3),
     (0,2,-1,3,1),(0,1,1,2,-1),(1,0,1,4,0),(1,1,0,4,1),
     (0,3,0,4,1),(0,1,0,1,2),(0,2,-1,3,3),(1,0,2,4,2)]

def patterns(r):
    if r == 2:
        return [(q,a,b) for a,b in combinations(range(1,11),2) for q in (0,1)]
    return [(q,a*r+b,c*r+d) for q,a,b,c,d in P]

def signatures(r, pats):
    n,k=4*r+2,2*r
    signatures={}
    for i,(q,h,j) in enumerate(pats):
        assert 1<=h<j<=n and q in (0,1)
        u=[x for x in range(1,n+1) if x not in (h,j)]
        assert len(u)==2*k
        for a in range(k):
            e=(u[a],u[k+a] if q==0 else u[2*k-1-a])
            signatures[e]=signatures.get(e,0)|(1<<i)
    return sorted(set(signatures.values()))

def impossible(sigs,m,budget):
    rows=[[s for s in sigs if s>>i&1] for i in range(m)]
    @lru_cache(None)
    def no(U,d):
        if U==0: return False
        if d==0: return True
        i=min((i for i in range(m) if U>>i&1),key=lambda i:len(rows[i]))
        return all(no(U&~s,d-1) for s in rows[i])
    answer=no((1<<m)-1,budget)
    return answer,no.cache_info().currsize

if __name__=="__main__":
    for r in range(2,13):
        pats=patterns(r); sigs=signatures(r,pats)
        ok,nodes=impossible(sigs,len(pats),7)
        assert ok, (r,"unexpected seven-edge transversal")
        print(r,len(sigs),nodes,"PASS")
