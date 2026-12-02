#!/usr/bin/env python3
"""Independent exact regression for unit-closed cactus/port separation.

Small-instance oracle: all original shores, handles and disjoint tight dominoes.
Candidate: enumerate quotient mincuts, reconstruct strong-split tree, canonical
sector DP, with exhaustive perfect-matching parity oracle (not the polynomial
Lovasz oracle used by the theorem). All arithmetic is integer/bitset.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product, combinations
import random


def brute(n, F, M):
    E = F + M
    full = (1 << n) - 1
    fmask = (1 << len(F)) - 1
    mmask = ((1 << len(E)) - 1) ^ fmask
    inc = [0] * n
    for i, (u, v) in enumerate(E):
        inc[u] |= 1 << i
        inc[v] |= 1 << i
    cuts = [0] * (full + 1)
    weights = [0] * (full + 1)
    tight = []
    for s in range(1, full):
        b = s & -s
        cuts[s] = cuts[s ^ b] ^ inc[b.bit_length() - 1]
        w = (cuts[s] & fmask).bit_count() + 2 * (cuts[s] & mmask).bit_count()
        weights[s] = w
        if w < 4:
            return None  # not SEP
        if w == 4:
            tight.append(s)
    tightset = set(tight)
    byedge = [[] for _ in E]
    for i, a in enumerate(tight):
        for b in tight[i+1:]:
            if a & b or (a | b) not in tightset:
                continue
            t, e = a | b, cuts[a] & cuts[b]
            for j in range(len(E)):
                if e >> j & 1:
                    byedge[j].append((t, e, a, b))
    for h in range(2, full, 2):
        if weights[h] < 6 or weights[h] % 4 != 2:
            continue
        @lru_cache(None)
        def cover(rem, used):
            if not rem:
                return True
            i = (rem & -rem).bit_length() - 1
            for t, e, a, b in byedge[i]:
                if not (t & used) and (h & t) in (a, b) and e & rem == e:
                    if cover(rem ^ e, used | t):
                        return True
            return False
        if cover(cuts[h], 0):
            return True
    return False


def quotient(n, F, M):
    adj = [[] for _ in range(n)]
    for u, v in M:
        adj[u].append(v); adj[v].append(u)
    comp = [-1] * n; paths = []
    for i in range(n):
        if comp[i] >= 0:
            continue
        k = len(paths); todo = [i]; comp[i] = k; vs = []
        while todo:
            u = todo.pop(); vs.append(u)
            for v in adj[u]:
                if comp[v] < 0:
                    comp[v] = k; todo.append(v)
        ends = [u for u in vs if len(adj[u]) == 1]
        if len(vs) == 1:
            assert not adj[i]
            paths.append((i,))  # degree-four isolated unit component
        elif len(ends) == 2:
            paths.append(tuple(ends))
        else:
            assert len(vs) == n and not F
            return None
    Q = [(comp[u], comp[v]) for u, v in F]
    assert all(u != v for u, v in Q)
    deg = Counter(u for e in Q for u in e)
    assert all(deg[u] == 4 for u in range(len(paths)))
    return paths, Q, comp


def strong_tree(q, Q):
    full = (1 << q) - 1
    # Enumerate mincut shores not containing fixed label 0. For regression only;
    # the polynomial alternative enumerates 4 removed edges, not 2^q shores.
    cuts = [s for s in range(2, full, 2)
            if sum(((s >> u) ^ (s >> v)) & 1 for u, v in Q) == 4]
    def compatible(s, t):
        return not (s & t) or (s & t) in (s, t)
    strong = [s for s in cuts if all(compatible(s,t) for t in cuts)]
    assert full ^ 1 in strong and all(1 << i in strong for i in range(1,q))
    # Each node is represented by its label mask on the side away from leaf 0.
    # Leaf 0 is mask 1, all others are strong shores.
    D = {s: [] for s in strong + [1]}
    for s in strong:
        if s == full ^ 1:
            p = 1
        else:
            p = min((t for t in strong if s != t and s & t == s), key=int.bit_count)
        D[s].append(p); D[p].append(s)
    def sectors(v):
        out = {}
        for u in D[v]:
            if v == 1:
                out[u] = full ^ 1
            elif u == 1:
                out[u] = 1
            elif u & v == u:
                out[u] = u
            else:
                out[u] = full ^ v
        return out
    polygons = {}
    for v, adj in D.items():
        if len(adj) == 1:
            assert v.bit_count() == 1
            continue
        assert len(adj) >= 3
        sec = sectors(v)
        assert sum(sec.values()) == full and sum(s.bit_count() for s in sec.values()) == q
        loc = {i:u for u,s in sec.items() for i in range(q) if s >> i & 1}
        E = defaultdict(list)
        for i,(a,b) in enumerate(Q):
            if loc[a] != loc[b]:
                E[frozenset((loc[a],loc[b]))].append(i)
        nei = {u:[] for u in adj}
        for e, es in E.items():
            a,b = e
            if len(es) == 2:
                nei[a].append(b); nei[b].append(a)
        if all(len(ns)==2 for ns in nei.values()) and all(len(es)==2 for es in E.values()):
            first = min(adj); order=[first]; prev=None
            while True:
                nxt = next(x for x in nei[order[-1]] if x != prev)
                if nxt == first:
                    break
                assert nxt not in order
                prev=order[-1]; order.append(nxt)
            assert len(order)==len(adj)
            polygons[v]=order
        else:
            assert len(adj)>3
    # Audit exact representation of every mincut, not only chosen teeth.
    rep=set(strong)
    for v, order in polygons.items():
        sec=sectors(v); d=len(order)
        for i in range(d):
            s=0
            for length in range(1,d):
                s |= sec[order[(i+length-1)%d]]
                rep.add(full^s if s&1 else s)
    assert rep==set(cuts), (Q,rep,set(cuts))
    return D, polygons


def parity_matching(active, edges, force=(), forbid=()):
    """Exhaustive small oracle returning possible parity of perfect matchings."""
    ed = {tuple(sorted(e)):w for e,w in edges.items() if tuple(sorted(e)) not in forbid}
    rem = set(active); p=0
    for a,b in force:
        e=tuple(sorted((a,b)))
        if a not in rem or b not in rem or e not in ed:
            return set()
        rem.remove(a); rem.remove(b); p ^= ed[e]
    adj = defaultdict(list)
    for (a,b),w in ed.items():
        if a in rem and b in rem:
            adj[a].append((b,w)); adj[b].append((a,w))
    @lru_cache(None)
    def go(s):
        if not s: return frozenset((0,))
        a=min(s,key=lambda u:sum(v in s for v,w in adj[u]))
        out=set()
        for b,w in adj[a]:
            if b in s:
                out.update(w^z for z in go(s-{a,b}))
                if len(out)==2: break
        return frozenset(out)
    return {p^z for z in go(frozenset(rem))}


def solve(n,F,M,stats):
    qt=quotient(n,F,M)
    if qt is None: return False
    paths,Q,comp=qt; q=len(paths)
    D,polygons=strong_tree(q,Q)
    full=(1<<q)-1
    def boundary(s):
        return tuple(i for i,(u,v) in enumerate(Q) if ((s>>u)^(s>>v))&1)
    def tab_leaf(i):
        es=boundary(1<<i); tab=set()
        for bits in product(range(2),repeat=len(paths[i])):
            colors=dict(zip(paths[i],bits)); pat=0
            for j,e in enumerate(es):
                a,b=F[e]; u=a if comp[a]==i else b
                pat|=colors[u]<<j
            tab.add((pat,bits[0]^bits[-1]))
        return tab
    class Early(Exception):pass
    def trial(root):
        # Return label masks and local tables by rooted postorder.
        def go(v,p):
            ch=[u for u in D[v] if u!=p]
            if not ch:
                i=v.bit_length()-1
                return 1<<i,tab_leaf(i)
            sub={u:go(u,v) for u in ch}
            if len(D[v])==1: # root label leaf
                i=v.bit_length()-1; S,t=sub[ch[0]]
                return full,{(0,a^b) for h,a in tab_leaf(i) for j,b in t if h==j}
            S=0
            for s,t in sub.values(): S|=s
            assert S==full if p is None else S!=full
            pe=boundary(S); assert len(pe) in (0,4)
            tab={u:t for u,(s,t) in sub.items()}; port={u:boundary(s) for u,(s,t) in sub.items()}
            owner={i:u for u,(s,t) in sub.items() for i in range(q) if s>>i&1}
            E=defaultdict(list); parent_ports={}
            for e,(a,b) in enumerate(Q):
                u,w=owner.get(a),owner.get(b)
                if u==w: continue
                if u is None or w is None:
                    x=w if u is None else u
                    parent_ports[e]=(x,port[x].index(e))
                else:
                    E[frozenset((u,w))].append(e)
            def bit(u,pat,e):return pat>>port[u].index(e)&1
            if v in polygons:
                stats['polygon']+=1
                order=polygons[v][:]
                if p is not None:
                    j=order.index(p);order=order[j+1:]+order[:j]
                opts={u:[(h,b,0) for h,b in tab[u]]+[(h,0,r) for h in (0,15) for r in (1,2)] for u in order}
                def ext(u,o):
                    return sum(bit(u,o[0],e)<<j for j,e in enumerate(pe) if parent_ports[e][0]==u)
                def compat(u,o,w,z):
                    # o role 2 requests next; z role 1 requests previous
                    pair=(o[2]==2 and z[2]==1)
                    if (o[2]==2)!=(z[2]==1):return None
                    if pair:
                        if o[0]^z[0]!=15:return None
                        return 1
                    if any(bit(u,o[0],e)!=bit(w,z[0],e) for e in E[frozenset((u,w))]):return None
                    return 0
                out=set(); first=order[0]
                for f in opts[first]:
                    if p is not None and f[2]==1:continue
                    states={(f,ext(first,f),f[1])}
                    for u,w in zip(order,order[1:]):
                        ns=set()
                        for o,h,b in states:
                            for z in opts[w]:
                                g=compat(u,o,w,z)
                                if g is not None:ns.add((z,h|ext(w,z),b^z[1]^g))
                        states=ns
                    for o,h,b in states:
                        if p is not None:
                            if o[2]!=2:out.add((h,b))
                        else:
                            g=compat(order[-1],o,first,f)
                            if g is not None:out.add((0,b^g))
            else:
                stats['ordinary']+=1
                bad=[u for u in ch if not any(h.bit_count()==2 for h,b in tab[u])]
                good=[u for u in ch if u not in bad]
                stats['frozen']+=len(bad)
                out=set()
                for h in range(1<<len(pe)):
                    if h.bit_count()%2:continue
                    for bvals in product(range(2),repeat=len(bad)):
                        bv=dict(zip(bad,bvals)); fixed={}; fail=False
                        # Every port of frozen/parent sector carries a fixed bit.
                        for e,(u,j) in parent_ports.items():
                            z=h>>pe.index(e)&1
                            if u in bv:
                                if bv[u]!=z:fail=True;break
                            else:fixed[(u,j)]=z
                        if fail:continue
                        edges={}; external={}; active={(u,j) for u in good for j in range(4)}
                        for pair,es in E.items():
                            u,w=tuple(pair)
                            for e in es:
                                a=(u,port[u].index(e));b=(w,port[w].index(e))
                                if u in bv and w in bv:
                                    if bv[u]!=bv[w]:fail=True;break
                                elif u in bv:fixed[b]=bv[u]
                                elif w in bv:fixed[a]=bv[w]
                                else:
                                    edges[tuple(sorted((a,b)))]=0;external[a]=b;external[b]=a
                            if fail:break
                        if fail:continue
                        flexible=[]
                        for u in good:
                            for j,k in combinations(range(4),2):
                                mask=(1<<j)|(1<<k);ps={b for a,b in tab[u] if a==mask}
                                if ps:
                                    edges[((u,j),(u,k))]=min(ps)
                                    if len(ps)==2:flexible.append((u,mask))
                        active-={a for a,z in fixed.items() if z==0}
                        poss=parity_matching(active,edges)
                        if len(poss)==1:
                            for u,mask in flexible:
                                force=set();forbid=set();ok=True
                                for j in range(4):
                                    a=(u,j);z=mask>>j&1
                                    if a in fixed:
                                        if z!=fixed[a]:ok=False;break
                                    else:
                                        e=tuple(sorted((a,external[a])))
                                        (forbid if z else force).add(e)
                                if ok and parity_matching(active,edges,force,forbid):
                                    poss={0,1};stats['flexible']+=1;break
                        out.update((h,b) for b in poss)
                # Independently enumerate local child choices when small enough.
                size=1
                for u in ch:size*=len(tab[u])
                if size<=50000:
                    direct=set()
                    for tt in product(*(tab[u] for u in ch)):
                        sel=dict(zip(ch,tt))
                        if any(bit(u,sel[u][0],e)!=bit(w,sel[w][0],e)
                               for pair,es in E.items() for u,w in [tuple(pair)] for e in es):continue
                        h=sum((sel[u][0]>>j&1)<<pe.index(e) for e,(u,j) in parent_ports.items())
                        direct.add((h,sum(b for a,b in tt)%2))
                    assert out==direct,(out,direct)
                    stats['matching-transfer-check']+=1
            if p is not None:
                assert all(h.bit_count()%2==0 for h,b in out)
                assert all((h^15,b) in out for h,b in out)
                assert (0,0) in out and (15,0) in out
                if not any(len(paths[i])==1 for i in range(q) if S>>i&1):
                    assert any(h.bit_count()==2 for h,b in out)
                if (0,1) in out or (15,1) in out:
                    stats['uniform-early']+=1;raise Early
            return S,out
        try:return (0,1) in go(root,None)[1]
        except Early:return True
    return any(trial(root) for root in [1]+[v for v in D if len(D[v])>1])


def matchings(v):
    if not v:yield [];return
    a=v[0]
    for i,b in enumerate(v[1:],1):
        for m in matchings(v[1:i]+v[i+1:]):yield [(a,b)]+m


def cycles(parts):
    F=[];start=0
    for p in parts:
        F.extend((start+i,start+(i+1)%p) for i in range(p));start+=p
    return F


def random_graph(n,k,rng):
    # k degree-four vertices, n-k cubic, fixed unit matching among cubic.
    M=[(i,i+1) for i in range(k,n,2)];bad={tuple(sorted(e)) for e in M}
    for _ in range(200):
        stub=[i for i in range(n) for _ in range(4 if i<k else 2)];rng.shuffle(stub)
        F=[tuple(sorted(e)) for e in zip(stub[::2],stub[1::2])]
        if len(set(F))!=len(F) or any(u==v or (u,v) in bad for u,v in F):continue
        return F,M
    return None


def main():
    rng=random.Random(231216);stats=Counter(); counts=Counter()
    def test(n,F,M,label):
        x=brute(n,F,M)
        if x is None:counts[label,'infeasible']+=1;return
        y=solve(n,F,M,stats)
        assert x==y,(label,n,F,M,x,y)
        counts[label,'yes' if x else 'no']+=1
    for parts in [(4,),(6,),(3,3),(8,),(3,5),(4,4),(10,),(3,7),(4,6),(5,5),(3,3,4)]:
        n=sum(parts);F=cycles(parts);fs={tuple(sorted(e)) for e in F}
        for M in matchings(list(range(n))):
            if any(tuple(sorted(e)) in fs for e in M):continue
            test(n,F,M,'cubic-exhaustive')
            if n<=8 and rng.random()<0.35:
                m=M[:];nn=n
                for _ in range(rng.randint(1,3)):
                    j=rng.randrange(len(m));u,v=m.pop(j);m.extend([(u,nn),(nn,v)]);nn+=1
                test(nn,F,m,'subdivision')
    for n in range(5,13):
        for k in range(n%2,n+1,2):
            if k==0:continue
            for _ in range(35):
                a=random_graph(n,k,rng)
                if a:test(n,*a,'degree4-mixed')
    # explicit mixed-degree examples via subdividing each matching edge of an 8-vertex yes instance
    F=cycles((8,));M=[(6,1),(4,0),(2,5),(7,3)]
    for mask in range(16):
        m=[];n=8
        for i,(u,v) in enumerate(M):
            if mask>>i&1:m.extend([(u,n),(n,v)]);n+=1
            else:m.append((u,v))
        test(n,F,m,'subdivision-explicit')
    for n in range(3,10):test(n,[],cycles((n,)),'integral-cycle')
    print('counts:',sorted(counts.items()))
    print('transfer stats:',sorted(stats.items()))
    print('PASS',sum(v for (k,t),v in counts.items() if t!='infeasible'),'feasible instances')




def direct(tabs, wires, fixed):
    out=set()
    for choices in product(*tabs):
        def bit(a): return (choices[a[0]][0]>>a[1])&1
        if all(bit(a)==bit(b) for a,b in wires) and all(bit(a)==z for a,z in fixed.items()):
            out.add(sum(p for h,p in choices)%2)
    return out


def match(tabs, wires, fixed, stats):
    frozen=[i for i,t in enumerate(tabs) if all(h in (0,15) for h,p in t)]
    good=[i for i in range(len(tabs)) if i not in frozen]
    result=set()
    for bits in product(range(2),repeat=len(frozen)):
        f=dict(fixed); vals=dict(zip(frozen,bits)); E={}; external={}; bad=False
        for i,z in vals.items():
            if any(a[0]==i and v!=z for a,v in f.items()):bad=True
            for j in range(4): f[i,j]=z
        if bad:continue
        for a,b in wires:
            if a[0] in vals and b[0] in vals:
                if vals[a[0]]!=vals[b[0]]:bad=True;break
            elif a[0] in vals:f[b]=vals[a[0]]
            elif b[0] in vals:f[a]=vals[b[0]]
            else:E[tuple(sorted((a,b)))]=0;external[a]=b;external[b]=a
        if bad:continue
        active={(i,j) for i in good for j in range(4) if f.get((i,j),1)}
        flexible=[]
        for i in good:
            for j,k in combinations(range(4),2):
                h=(1<<j)|(1<<k);ps={p for a,p in tabs[i] if a==h}
                if ps:
                    E[((i,j),(i,k))]=min(ps)
                    if len(ps)==2:flexible.append((i,h))
        poss=parity_matching(active,E)
        if len(poss)==1:
            for i,h in flexible:
                force=set();forbid=set();ok=True
                for j in range(4):
                    a=(i,j);z=h>>j&1
                    if a in f:
                        if z!=f[a]:ok=False;break
                    else:
                        e=tuple(sorted((a,external[a])))
                        (forbid if z else force).add(e)
                if ok and parity_matching(active,E,force,forbid):
                    poss={0,1};stats['flexible-upgrade']+=1;break
        if not poss:stats['impossible-frozen-assignment']+=1
        result.update(poss)
    return result


def synthetic():
    rng=random.Random(231217);stats=Counter()
    for t in range(5000):
        n=rng.randint(1,5);tabs=[]
        for i in range(n):
            tab={(0,0),(15,0)}
            for h in (3,5,6):
                ps=rng.choice([(),(),(0,),(1,),(0,1)])
                tab.update((a,p) for a in (h,h^15) for p in ps)
            if len(tab)==2:stats['frozen-gate']+=1
            tabs.append(sorted(tab))
        free=[(i,j) for i in range(n) for j in range(4)];rng.shuffle(free)
        wires=[]
        while len(free)>=2 and rng.random()<0.86:
            a=free[0]; cand=[b for b in free[1:] if a[0]!=b[0]]
            if not cand:break
            b=rng.choice(cand);free.remove(a);free.remove(b);wires.append((a,b))
        fixed={a:rng.randrange(2) for a in free}
        x=direct(tabs,wires,fixed);y=match(tabs,wires,fixed,stats)
        assert x==y,(tabs,wires,fixed,x,y)
        stats['cases']+=1;stats['answer-'+str(sorted(x))]+=1
    print('PASS', sorted(stats.items()))
    assert stats['flexible-upgrade']>0



if __name__=='__main__':
    main()
    synthetic()
