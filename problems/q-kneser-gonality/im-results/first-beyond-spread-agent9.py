"""Exact proof mu_3>=5: all normalized six-cliques and four additions.
Run python3 first-beyond-spread-agent9.py.
"""
from itertools import combinations

def subspaces(n,k):
    for piv in combinations(range(n),k):
        free=[(i,j) for i,p in enumerate(piv)
              for j in range(p+1,n) if j not in piv]
        for x in range(1<<len(free)):
            rows=[1<<p for p in piv]
            for i,(r,j) in enumerate(free):
                if (x>>i)&1: rows[r]|=1<<j
            span=[0]
            for row in rows:
                span += [v^row for v in span]
            yield sum(1<<v for v in span if v)

A=list(subspaces(6,3))
assert len(A)==len(set(A))==1395
U=sum(1<<x for x in range(1,8))
V=sum(1<<x for x in range(8,64,8))
I=sum(1<<(x|(x<<3)) for x in range(1,8))
u,v,i=A.index(U),A.index(V),A.index(I)
adj=[sum(1<<j for j,y in enumerate(A) if not x&y) for x in A]
cand=adj[u]&adj[v]&adj[i]
assert cand.bit_count()==48

def cliques(mask,l):
    if l==0:
        yield ()
        return
    while mask.bit_count()>=l:
        bit=mask&-mask
        j=bit.bit_length()-1
        mask^=bit
        for tail in cliques(mask&adj[j],l-1):
            yield (j,)+tail

bases=[(u,v,i)+cl for cl in cliques(cand,3)]
assert len(bases)==160

def additional(base,size,budget):
    cm=sum(1<<j for j in base)
    xs=[(j,len(base)-(adj[j]&cm).bit_count())
        for j in range(len(A)) if not cm>>j&1]
    xs=sorted(((j,c) for j,c in xs if c<=budget),key=lambda p:(p[1],p[0]))
    def recur(start,chosen,left,budget):
        if left==0:
            return chosen
        for h in range(start,len(xs)):
            j,c=xs[h]
            if c>budget:
                break
            extra=sum(not (adj[j]>>v&1) for v in chosen)
            if c+extra<=budget:
                ans=recur(h+1,chosen+(j,),left-1,budget-c-extra)
                if ans is not None:
                    return ans
        return None
    return recur(0,(),size,budget)

for base in bases:
    assert all(not A[x]&A[y] for x,y in combinations(base,2))
    assert additional(base,4,4) is None
print("160 normalized 6-cliques; no 10-set with <=4 intersecting pairs.")
witness=(0,1394,273,94,187,229,335,426,500,2)
assert len(set(witness))==10
bad=[(x,y) for x,y in combinations(witness,2) if A[x]&A[y]]
assert len(bad)==5
print("10-set witness, intersecting pairs:",bad)
