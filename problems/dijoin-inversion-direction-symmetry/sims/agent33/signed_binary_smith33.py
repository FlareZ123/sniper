"""Exact local Smith exponents at t=0 for signed-order perturbation pencil.

Vertices indexed in base order b1,a1,...,bn,an; perm lists target order.
A None exponent means a zero invariant factor, not a unit factor.
"""
def cycle_weights(N, perm, mask):
    assert N % 2 == 0 and N >= 2 and sorted(perm) == list(range(N))
    edges = []
    incident = [[] for _ in range(N)]
    def endpoint(i, side):
        return (i if side else (i-1)%N, (i%2)+int(i==N-1 and side==1))
    for k,i in enumerate(perm):
        j=perm[(k+1)%N]
        v,A=endpoint(i,1^((mask>>i)&1))
        w,B=endpoint(j,(mask>>j)&1)
        B+=int(k==N-1)
        eid=len(edges)
        edges.append((v,w,A,B))
        incident[v].append((eid,0)); incident[w].append((eid,1))
    assert all(len(inc)==2 for inc in incident)
    used=set(); cycles=[]
    for start in range(N):
        if all(e in used for e,s in incident[start]): continue
        v=start; weights=[]
        while True:
            cand=[(e,s) for e,s in incident[v] if e not in used]
            if not cand:
                assert v==start; break
            e,s=cand[0]; used.add(e)
            v0,v1,A,B=edges[e]
            if s: v=v0; weights.append((B,A))
            else: v=v1; weights.append((A,B))
        cycles.append(tuple(weights))
    assert len(used)==N
    return tuple(cycles)

def cyclic_matching_costs(weights):
    """Minimum cost of r nonadjacent edges of cyclic edge sequence, r=0..s."""
    m=len(weights); assert m%2==0 and m>=2
    costs=[None]*(m//2+1)
    for first in (0,1):
        dp={(first,first):first*weights[0]}
        for i,w in enumerate(weights[1:],1):
            nxt={}
            for (prev,r),c in dp.items():
                for take in (0,1):
                    if take and (prev or (i==m-1 and first)):continue
                    k=(take,r+take); z=c+take*w
                    if k not in nxt or z<nxt[k]:nxt[k]=z
            dp=nxt
        for (_,r),c in dp.items():
            if costs[r] is None or c<costs[r]:costs[r]=c
    assert all(c is not None for c in costs)
    return tuple(costs)

def cycle_smith(cycle):
    weights=[w for pair in cycle for w in pair]
    costs=cyclic_matching_costs(weights)
    a=sum(p[0] for p in cycle); b=sum(p[1] for p in cycle)
    assert costs[-1]==min(a,b)
    vals=tuple(costs[i]-costs[i-1] for i in range(1,len(costs)))
    if a==b: vals=vals[:-1]+(None,)
    finite=[v for v in vals if v is not None]
    assert finite==sorted(finite) and all(v>=0 for v in finite)
    return vals

def smith_profile(N, perm, mask):
    vals=[v for c in cycle_weights(N,perm,mask) for v in cycle_smith(c) if v!=0]
    return tuple(sorted(vals,key=lambda v: N+10 if v is None else v))

def weyr(profile, s):
    return sum(v is None or v>=s for v in profile)

def truncated_nullity(profile,m):
    return sum(m if v is None else min(m,v) for v in profile)
