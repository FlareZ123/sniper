"""Exact split-graph diagonal-count interval; standard library only."""
from itertools import combinations, combinations_with_replacement, product


def interval(h, q):
    """Return inclusive feasible endpoints, same parity, or None."""
    h = sorted(h, reverse=True)
    q = sorted(q, reverse=True)
    a, m = len(h), len(q)
    lo, hi = 0, min(a, sum(h)-sum(q))
    if min(h+q+[0]) < 0 or hi < 0:
        return None
    ph = [0]
    pq = [0]
    for x in h:
        ph.append(ph[-1]+x)
    for x in q:
        pq.append(pq[-1]+x)
    for k in range(a+1):
        bcap = sum(min(x,k) for x in q)
        for r in range(m+1):
            # Include k A vertices, r old B vertices, delta new diagonal vertex.
            base = ph[k]+pq[r]-bcap
            t = k+r
            cap0 = sum(min(x,t-1) for x in h[:k])+sum(min(x,t) for x in h[k:])
            cap1 = sum(min(x,t) for x in h[:k])+sum(min(x,t+1) for x in h[k:])
            need = base-cap0
            slack = cap1-base
            if need > k or slack < 0:
                return None
            lo = max(lo,need)
            hi = min(hi,k+slack)
    parity = (sum(h)-sum(q)) % 2
    lo += (parity-lo) % 2
    hi -= (hi-parity) % 2
    return (lo,hi) if lo <= hi else None


def exhaustive(a,m):
    cells = [(i,j) for i in range(a) for j in range(i,a+m)]
    observed = {}
    for bits in range(1<<len(cells)):
        h = [0]*(a+m)
        l = 0
        for k,(i,j) in enumerate(cells):
            if bits>>k&1:
                h[i]+=1
                if i!=j:
                    h[j]+=1
                else:
                    l+=1
        key=(tuple(sorted(h[:a])),tuple(sorted(h[a:])))
        observed.setdefault(key,set()).add(l)
    tested=0
    for h in combinations_with_replacement(range(a+m+1),a):
        for q in combinations_with_replacement(range(a+1),m):
            ans=interval(h,q)
            got=set(range(ans[0],ans[1]+1,2)) if ans else set()
            assert got==observed.get((h,q),set()),(a,m,h,q,got,observed.get((h,q)))
            tested+=1
    print('exhaustive',a,m,'tables',1<<len(cells),'sorted profiles',tested,'realizable',len(observed))


def coupled_intervals(H,G):
    """Return all feasible simultaneous diagonal-count vectors for all unions.
    Necessary only for simultaneous coloring, exact for every individual union.
    Complements need not be checked twice, since total diagonal count is a.
    """
    a,m=len(H),len(G)
    z=len(H[0])
    constraints={}
    for mask in range(1,1<<(z-1)):
        colors=[j for j in range(z) if mask>>j&1]
        h=[sum(row[j] for j in colors) for row in H]
        q=[sum(row[j] for j in colors) for row in G]
        v=interval(h,q)
        if v is None:
            return []
        constraints[mask]=v
    # Every singleton, including the last, also has a known interval.
    v=interval([row[-1] for row in H],[row[-1] for row in G])
    if v is None:
        return []
    constraints[1<<(z-1)]=v
    vals=[range(constraints[1<<j][0],constraints[1<<j][1]+1,2) for j in range(z)]
    ans=[]
    for l in product(*vals):
        if sum(l)!=a:
            continue
        if all(lo <= sum(l[j] for j in range(z) if mask>>j&1) <= hi for mask,(lo,hi) in constraints.items()):
            ans.append(l)
    return ans

if __name__=='__main__':
    for a,m in [(0,2),(1,2),(2,2),(3,2),(4,1),(4,2)]:
        exhaustive(a,m)
    H=[(0,1,3),(0,3,1),(2,0,2),(2,2,0)]
    print('A71 four-row example intervals',[interval([h[z] for h in H],[]) for z in range(3)])
    print('A71 four-row example coupled',coupled_intervals(H,[]))
