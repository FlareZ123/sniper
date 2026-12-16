"""Deterministic finite checks accompanying Agent 31's cubic row splitting lemma.
The theorem is proved analytically; these tests exercise its cut and rank cases.
Uses only the Python standard library (NetworkX optional for larger cut checks).
"""
from itertools import combinations, product
from random import Random


def router(s):
    """Expanded K_s prism, with one port on each matching edge. s >= 3."""
    assert s >= 3
    edges = []
    k = s - 2
    # each core vertex is a path of k internal vertices with s free stubs
    def v(layer, i, j):
        return (layer * s + i) * k + j
    def stubs(layer, i):
        if k == 1:
            return [v(layer, i, 0)] * 3
        return [v(layer, i, 0)] * 2 + [v(layer, i, j) for j in range(1, k-1)] + [v(layer, i, k-1)] * 2
    ports = list(range(2*s*k, 2*s*k+s))
    at = {}
    for layer in range(2):
        for i in range(s):
            nbrs = [j for j in range(s) if j != i] + [-1]
            for j, a in zip(nbrs, stubs(layer, i)):
                at[layer, i, j] = a
            for j in range(k-1):
                edges.append((v(layer, i, j), v(layer, i, j+1)))
        for i,j in combinations(range(s),2):
            edges.append((at[layer,i,j], at[layer,j,i]))
    core = edges + [(at[0,i,-1],at[1,i,-1]) for i in range(s)]
    for i,p in enumerate(ports):
        edges.extend([(at[0,i,-1],p),(p,at[1,i,-1])])
    n = 2*s*k+s
    assert len({tuple(sorted(e)) for e in edges}) == len(edges)
    deg = [0]*n
    for a,b in edges:
        assert a != b
        deg[a] += 1; deg[b] += 1
    assert all(deg[v] == (2 if v in ports else 3) for v in range(n))
    return n, edges, ports, core


def comp_count(n, edges):
    p = list(range(n))
    def find(i):
        while p[i] != i:
            p[i] = p[p[i]]; i = p[i]
        return i
    for a,b in edges:
        p[find(a)] = find(b)
    return len({find(i) for i in range(n)})


def rank2(cols):
    basis = {}
    for x in cols:
        while x:
            i = x.bit_length()-1
            if i in basis: x ^= basis[i]
            else: basis[i]=x; break
    return len(basis)


def split_binary(cols, r, protect=()):
    """Columns are bitmasks; returns full-row-rank representation."""
    groups = []
    extern = [0]*len(cols)
    intern = []
    cursor = 0
    for i in range(r):
        ids = [j for j,c in enumerate(cols) if c>>i&1]
        if i in protect:
            for j in ids: extern[j] |= 1<<cursor
            cursor += 1
            continue
        n, edges, ports, _ = router(len(ids))
        for j,p in zip(ids, ports): extern[j] |= 1<<(cursor+p)
        ii = list(range(len(cols)+len(intern),len(cols)+len(intern)+len(edges)))
        for a,b in edges: intern.append((1<<(cursor+a)) | (1<<(cursor+b)))
        groups.append((ii, ids, n, edges, ports))
        cursor += n
    out = extern + intern
    assert rank2(out) == cursor
    assert len(set(out)) == len(out) and all(out)
    assert max(map(int.bit_count,out)) <= max(2,max(map(int.bit_count,cols)))
    deg = [sum(c>>j&1 for c in out) for j in range(cursor)]
    assert sum(x != 3 for x in deg) <= len(protect)
    return out, groups, cursor


def run():
    rng=Random(3112026)
    cuts=0; seps=0; corechecks=0
    for s in range(3,10):
        n,edges,ports,core=router(s)
        k=n-s
        for removed in [()] + [(i,) for i in range(k)] + list(combinations(range(k),2)):
            rest=[(a,b) for a,b in core if a not in removed and b not in removed]
            assert comp_count(k, rest)==1+len(removed)
            corechecks+=1
        # All ternary labels at s=3, and random multicolour labels otherwise.
        labels = product(range(3),repeat=n) if s==3 else (tuple(rng.randrange(5) for _ in range(n)) for _ in range(1500))
        for lab in labels:
            largest=max(sum(lab[p]==a for p in ports) for a in set(lab))
            assert sum(lab[a]!=lab[b] for a,b in edges) >= s-largest
            cuts+=1
        m=len(edges)
        masks=range(1,(1<<m)-1) if s==3 else [rng.randrange(1,(1<<m)-1) for _ in range(2000)]
        for mask in masks:
            X=[e for j,e in enumerate(edges) if mask>>j&1]
            Y=[e for j,e in enumerate(edges) if not(mask>>j&1)]
            lam=n+1-comp_count(n,X)-comp_count(n,Y)
            assert lam>=1
            if lam==1 and len(X)>=2:
                # The proof needs one isolated terminal on the Y side.
                assert any(all(p not in e for e in Y) for p in ports)
            seps+=1
    print('router core deletion checks:',corechecks,'plurality checks:',cuts,'partition checks:',seps)
    # Fano matroid, K4 incidence (with deleted root), and their partial splitting.
    oldcases=[(list(range(1,8)),3,()),(list(range(1,8)),3,(0,)),([1,2,4,3,5,6],3,()),([1,2,4,3,5,6],3,(2,))]
    count=0
    for old,r,prot in oldcases:
        cols,groups,rr=split_binary(old,r,prot)
        m=len(cols); m0=len(old)
        def test(X):
            nonlocal count
            if not X or len(X)==m: return
            Y=set(range(m))-X
            lam=rank2(cols[j] for j in X)+rank2(cols[j] for j in Y)-rr
            assert lam>=min(2,len(X),len(Y)),(old,prot,X,lam)
            count+=1
        for j in range(m): test({j})
        for ii,ids,n,edges,ports in groups:
            test(set(ii)); test(set(ii)|{ids[0]})
            for p in ports:
                pair={j for j,e in zip(ii,edges) if p in e}
                test(pair); test(set(ii)-pair); test(pair|{ids[0]})
        for _ in range(1000):
            test({j for j in range(m) if rng.getrandbits(1)})
        # adversarial: only 0 or 1 external columns on X
        for _ in range(2000):
            X={j for j in range(m0,m) if rng.randrange(3)==0}
            if rng.getrandbits(1): X.add(rng.randrange(m0))
            test(X)
    print('full-rank lifted partition checks:',count)

if __name__=='__main__': run()
