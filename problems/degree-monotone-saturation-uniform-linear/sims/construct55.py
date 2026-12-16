"""Explicit CLZ saturation families, with all-nonedge path witness checks.
Python 3 standard library only. Tests verify constructed paths, not search for them.
"""
from itertools import combinations
from collections import Counter


def ceildiv(a, b):
    return -(-a // b)


def partition_length(total, lo, hi):
    if not total:
        return []
    p = ceildiv(total, hi)
    assert p * lo <= total <= p * hi, (total, lo, hi)
    parts = [lo] * p
    rem = total - p * lo
    for i in range(p):
        x = min(rem, hi - lo)
        parts[i] += x
        rem -= x
    assert rem == 0
    return parts


def add_edge(adj, a, b):
    assert a != b
    adj[a].add(b)
    adj[b].add(a)


def graph_cycles(parts, power, high_count, high_clique):
    N = sum(parts)
    adj = [set() for _ in range(N + high_count)]
    cycles = []
    i = 0
    for size in parts:
        assert size >= 2 * power + 1
        C = list(range(i, i + size))
        cycles.append(C)
        for a in range(size):
            for b in range(1, power + 1):
                add_edge(adj, C[a], C[(a+b) % size])
        i += size
    cliques = [list(range(j, j+high_clique)) for j in range(N, N+high_count, high_clique)]
    for C in cliques:
        for a, b in combinations(C, 2):
            add_edge(adj, a, b)
    return adj, cycles, cliques


def build_two(k, c, s):
    """c=1,2. H=cs high vertices, each with 5-c low neighbors."""
    L = k-c-1
    H = c*s
    q = 5-c
    F = max(2, ceildiv(2*H, L))
    R = q*H-F*L
    assert R >= 0
    # For L=3 only multiples of 3 arise; for L=4 even R works via 3/4.
    if L == 3:
        assert R % 3 == 0
        extra = [3]*(R//3)
    elif L == 4:
        # R is a sum of 3 and 4 (nonnegative, not 1,2,5).
        b = next(b for b in range(R//4+1) if (R-4*b)%3 == 0)
        extra = [4]*b + [3]*((R-4*b)//3)
    else:
        extra = partition_length(R, 3, L)
    adj, cycles, cliques = graph_cycles([L]*F+extra, 1, H, c)
    N = q*H
    for i in range(N):
        add_edge(adj, i, N+i%H)
    return adj, cycles, cliques, L


def build_robust(k, n, D):
    """D odd >=9, k>=6(D+1)+2, n >= (1+2/D)k+D."""
    assert D >= 9 and D%2 and k >= 6*(D+1)+2 and D*n >= (D+2)*k+D*D
    L = k-2
    s = ceildiv(n, D+2)
    H = 2*s
    N = n-H
    m = (D+2)*s-n
    F, R = divmod(N, L)
    assert F >= 1
    if 0 < R < D-2:
        F -= 1
        R += L
    assert F >= 1
    parts = [L]*F+partition_length(R,D-2,L)
    adj, cycles, cliques = graph_cycles(parts,(D-3)//2,H,1)
    low_slots = [2]*N
    for j in range(m):
        a,b = 6*j,6*j+3
        assert b<L and b in adj[a]
        adj[a].remove(b)
        adj[b].remove(a)
        low_slots[a] += 1
        low_slots[b] += 1
    i=0
    for a,d in enumerate(low_slots):
        for _ in range(d):
            add_edge(adj,a,N+i%H)
            i += 1
    assert i==D*H
    return adj,cycles,cliques,L


def end_at(C, z, excluded):
    """In retained cyclic order, the last vertex is z."""
    i=C.index(z)
    return [x for x in C[i+1:]+C[:i+1] if x not in excluded]


def check_path(adj,p,u,v,k):
    assert len(p)>=k and len(p)==len(set(p)), (p,u,v,k)
    assert all(b in adj[a] or {a,b}=={u,v} for a,b in zip(p,p[1:])), (p,u,v)
    d=[len(adj[x])+int(x in (u,v)) for x in p]
    assert d==sorted(d), (p,d,u,v)


def verify_two(data,k):
    """May receive heterogeneous c-blocks in a single disjoint graph."""
    adj=[]; cyc=[]; clq=[]; full=[]; cmap={}; hmap={}; wmap={}; off=0
    for a,Cs,Hs,L in data:
        adj += [{off+x for x in row} for row in a]
        for C in Cs:
            CC=[off+x for x in C];cyc.append(CC)
            if len(C)==L:full.append(CC)
            for x in CC:cmap[x]=CC
        for H in Hs:
            HH=[off+x for x in H];clq.append(HH)
            for x in HH:hmap[x]=HH
        off+=len(a)
    low=set(cmap);high=set(hmap)
    assert low|high==set(range(len(adj))) and not low&high
    for x in low:
        assert len(adj[x])==3 and len(adj[x]&high)==1
        wmap[x]=next(iter(adj[x]&high))
        assert len(cmap[x])+len(hmap[wmap[x]])<=k-1
    for z in high:
        assert len(adj[z])==4
        assert len({tuple(cmap[x]) for x in adj[z]&low if len(cmap[x])+len(hmap[z])==k-1})>=2
    assert all((v in adj[u])==(u in adj[v]) for u,v in combinations(range(len(adj)),2))
    def prefix(z,excluded):
        for x in sorted(adj[z]&low):
            C=cmap[x]
            if len(C)+len(hmap[z])==k-1 and not set(C)&excluded:
                return end_at(C,x,set())
        return None
    def through(H,z,w):
        if z==w:
            assert len(H)==1
            return [z]
        return [z]+[x for x in H if x not in (z,w)]+[w]
    total=0
    for u,v in combinations(range(len(adj)),2):
        if v in adj[u]:continue
        total+=1
        if u in low and v in low:
            w=wmap[u];H=hmap[w]
            zs=H if len(H)==1 else [z for z in H if z!=w]
            p=None
            for z in zs:
                pref=prefix(z,{u,v})
                if pref is not None:
                    p=pref+through(H,z,w)+[u,v];break
            if p is None:
                # Both affected low cycles are distinct and full. In a mixed
                # block union, orient toward the no-smaller high clique.
                if len(hmap[wmap[u]])>len(hmap[wmap[v]]):u,v=v,u
                C=cmap[u];H=hmap[wmap[v]];j=C.index(u)
                assert C!=cmap[v] and len(C)+len(hmap[wmap[u]])==k-1
                p=C[j+1:]+C[:j]+[u,v]+[wmap[v]]+[z for z in H if z!=wmap[v]]
        elif u in high and v in high:
            H=hmap[u];z=next((x for x in H if x!=u),u)
            p=prefix(z,set())+through(H,z,u)+[v]
        else:
            if u in high:u,v=v,u
            w=wmap[u];H=[x for x in hmap[w] if x!=v]
            z=next((x for x in H if x!=w),w)
            p=prefix(z,{u})+through(H,z,w)+[u,v]
        check_path(adj,p,u,v,k)
    return total


def verify_robust(data,k,D):
    adj,cycles,cliques,L=data
    N=sum(map(len,cycles));low=set(range(N));high=set(range(N,len(adj)))
    cmap={x:C for C in cycles for x in C}
    for x in low:
        assert len(adj[x])==D-1 and len(adj[x]&high)>=2
        assert len(cmap[x])<=L
    for a in high:
        assert len(adj[a])==D and not adj[a]&high
        assert sum(len(cmap[x])==L for x in adj[a])>=3
    def pref(a,ex):
        x=next(x for x in sorted(adj[a]) if x not in ex and len(cmap[x])==L)
        return end_at(cmap[x],x,ex)
    total=0
    for u,v in combinations(range(len(adj)),2):
        if v in adj[u]:continue
        total+=1
        if u in low and v in low:
            a=min(adj[u]&high);b=min((adj[v]&high)-{a})
            p=pref(a,{u,v})+[a,u,v,b]
        elif u in high and v in high:
            p=pref(u,set())+[u,v]
        else:
            if u in high:u,v=v,u
            a=min(adj[u]&high)
            p=pref(a,{u})+[a,u,v]
        check_path(adj,p,u,v,k)
    return total


def old_a145_blocks(k):
    """Independently implement the frozen A145 choices."""
    L=k-2
    out=[]
    for a in range(L//3+1):
        H=L+a; N=4*H
        adj,Cs,Hs=graph_cycles([L]*4+[4]*a,1,H,1)
        for j in range(4):
            excluded=set(range(j*a,(j+1)*a))
            for x,z in zip(Cs[j],(i for i in range(H) if i not in excluded)):
                add_edge(adj,x,N+z)
        for x,z in zip(range(4*L,N),range(4*a)):
            add_edge(adj,x,N+z)
        out.append((adj,Cs,Hs,L))
    for c in (2,3):
        L=k-c-1
        if L<3:continue
        q=5-c;N=c*q*L;H=c*L
        adj,Cs,Hs=graph_cycles([L]*(c*q),1,H,c)
        for j in range(c):
            for a in range(q):
                for i,x in enumerate(Cs[j*q+a]):
                    add_edge(adj,x,N+c*i+j)
        out.append((adj,Cs,Hs,L))
    return out


def main():
    cnt=Counter()
    for k in range(6,11):
        blocks=old_a145_blocks(k)
        for b in blocks:cnt['A145 individual']+=verify_two([b],k)
        for c1,c2 in combinations(blocks,2):cnt['A145 cross']+=verify_two([c1,c2],k)
        for c in (1,2):
            lo=ceildiv(k,2) if c==1 else ceildiv(k-1,3)
            for s in range(lo,lo+3):
                b=build_two(k,c,s)
                cnt['two-cycle']+=verify_two([b],k)
        b1=build_two(k,1,ceildiv(k,2));b2=build_two(k,2,ceildiv(k-1,3))
        cnt['two-cycle mixed']+=verify_two([b1,b2],k)
    # Boundary and filler cases; all nonedges in each selected graph.
    for D in (9,11,15):
        for k in (6*(D+1)+2,):
            start=ceildiv((D+2)*k+D*D,D)
            for n in list(range(start,start+3))+[2*k,3*k]:
                data=build_robust(k,n,D)
                cnt['robust']+=verify_robust(data,k,D)
    print(dict(cnt))

if __name__=='__main__':main()
