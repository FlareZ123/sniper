#!/usr/bin/env python3
"""Independent literal-labeling diagnostic for A42's even suppressed-core theorem.

Uses only exhaustive core cycle-space incidence assignments and the literal
residue/loop model, NOT the signed pinned-factor cut test of the manuscript.
The candidate phase patterns are the proof's local segment and star recipes.
Finite samples are diagnostics, not the proof of the unbounded theorem.
"""
from collections import defaultdict, Counter
from dataclasses import dataclass
from itertools import combinations, product, islice
import random


@dataclass
class Path:
    vs: tuple
    signs: tuple
    passive: int  # -1 means all genuine; else indexed edge position


@dataclass
class Instance:
    h: int
    paths: list
    c: list
    N: list
    F: list

    def __post_init__(self):
        n = len(self.c)
        self.d = [0] * n
        self.genuine = []
        self.adj = [[] for _ in range(self.h)]
        self.s = 0
        self.E = 0
        genuine_set = set()
        passive_vertices = set()
        for e, path in enumerate(self.paths):
            v, w = path.vs[0], path.vs[-1]
            self.adj[v].append(e)
            self.adj[w].append(e)
            assert len(path.signs) == len(path.vs) - 1
            for i, (a, b) in enumerate(zip(path.vs, path.vs[1:])):
                self.d[a] += 1
                self.d[b] += 1
                self.E += 1
                self.s ^= path.signs[i]
                if i == path.passive:
                    assert a not in passive_vertices and b not in passive_vertices
                    passive_vertices.update((a, b))
                else:
                    assert path.signs[i] == 0 and self.c[a] != self.c[b]
                    key = tuple(sorted((a, b)))
                    assert key not in genuine_set
                    genuine_set.add(key)
                    self.genuine.append((a, b))
        assert n % 2 == 0 and all(d % 2 == 0 for d in self.d)
        assert all(d >= 4 for d in self.d[:self.h]) and all(d == 2 for d in self.d[self.h:])
        assert (self.E + sum(self.c) + self.s + sum(self.F)) % 2 == 1
        assert connected(n, self.genuine)
        support = [(p.vs[0], p.vs[-1]) for p in self.paths]
        assert all(connected(self.h, support, set(z)) for z in combinations(range(self.h), 2))
        self.B = [(d//2+N) % 2 for d, N in zip(self.d, self.N)]
        # A rooted spanning tree of the indexed multigraph.
        self.parent = [None] * self.h
        self.order = [0]
        self.parent[0] = (-1, -1)
        tree = set()
        for u in self.order:
            for i in self.adj[u]:
                p = self.paths[i]
                v = p.vs[-1] if p.vs[0] == u else p.vs[0]
                if self.parent[v] is None:
                    self.parent[v] = (u, i)
                    tree.add(i)
                    self.order.append(v)
        assert len(self.order) == self.h
        self.free = [i for i in range(len(self.paths)) if i not in tree]

    def core_bits(self, p, effective, cap=None):
        rhs = p[:self.h]
        for path, sigma in zip(self.paths, effective):
            rhs[path.vs[-1]] ^= sigma
        assert sum(rhs) % 2 == 0

        def complete(mask, rhs):
            rhs = rhs.copy()
            for e in self.free:
                if mask >> e & 1:
                    path = self.paths[e]
                    rhs[path.vs[0]] ^= 1
                    rhs[path.vs[-1]] ^= 1
            for v in reversed(self.order[1:]):
                u, e = self.parent[v]
                if rhs[v]:
                    mask ^= 1 << e
                    rhs[u] ^= 1
            assert rhs[0] == 0
            return mask

        base = complete(0, rhs)
        basis = [complete(1 << e, [0] * self.h) for e in self.free]
        if cap is not None and (1 << len(basis)) > cap:
            # Deterministic pseudorandom affine samples; success is a literal
            # witness. No failure claim is made from this bounded scan.
            rng=random.Random((base+1)*421215+sum(effective)*17+len(basis))
            yield base
            for _ in range(cap-1):
                mask=base
                for b in basis:
                    if rng.getrandbits(1):mask^=b
                yield mask
            return
        # Gray-order exhausts the affine space without repetition.
        mask = base
        yield mask
        for i in range(1, 1 << len(basis)):
            mask ^= basis[(i & -i).bit_length() - 1]
            yield mask

    def literal(self, mask, p, low, prescribed):
        r = [0] * len(self.c)
        for e, path in enumerate(self.paths):
            x = mask >> e & 1
            for j, (a, b) in enumerate(zip(path.vs, path.vs[1:])):
                y = x ^ path.signs[j]
                r[a] += x
                r[b] += y
                if j+1 < len(path.signs):
                    x = y ^ p[b]
        assert all((a & 1) == b for a, b in zip(r, p))
        R = [(d//2 + x + (1 if f else 2*n)) % 4 for d,x,f,n in zip(self.d,r,self.F,self.N)]
        assert [x & 1 for x in R] == low
        # All comparisons between distinct lows already hold. Within a defect
        # component, properness is equivalent to high xor inherited color constant.
        adj = defaultdict(list)
        for a,b in self.genuine:
            if low[a] == low[b]:
                adj[a].append(b)
                adj[b].append(a)
        seen = set()
        high = [x//2 for x in R]
        for u in set(adj) | set(prescribed):
            if u in seen:
                continue
            comp = [u]
            seen.add(u)
            z = None
            for v in comp:
                if not self.F[v] and v in prescribed and high[v] != prescribed[v]:
                    return None
                if not self.F[v] or v in prescribed:
                    val = (prescribed[v] if v in prescribed else high[v]) ^ self.c[v]
                    if z is not None and val != z:
                        return None
                    z = val
                for w in adj[v]:
                    if w not in seen:
                        seen.add(w)
                        comp.append(w)
            if z is None:
                z = 0
            for v in comp:
                high[v] = z ^ self.c[v]
        R2 = [lo+2*hi for lo,hi in zip(low,high)]
        for v in range(len(R)):
            assert (R2[v] == R[v]) if not self.F[v] else ((R2[v]-R[v])%4 in (0,2))
        assert all(R2[a] != R2[b] for a,b in self.genuine)
        assert all(R2[v]//2 == hi for v,hi in prescribed.items())
        return R2

    def solve_phase(self, flips, eta, prescribed=None, cap=None):
        assert len(flips) % 2 == 1
        low = [c ^ eta ^ (v in flips) for v,c in enumerate(self.c)]
        p = [lo ^ (d//2%2) ^ f for lo,d,f in zip(low,self.d,self.F)]
        assert sum(p) % 2 == self.s
        effective = [((sum(path.signs) + sum(p[v] for v in path.vs[1:-1])) % 2) for path in self.paths]
        for mask in self.core_bits(p, effective, cap):
            R = self.literal(mask, p, low, prescribed or {})
            if R is not None:
                return R
        return None

    def recipes(self):
        # Odd passive sides and odd genuine prefixes/suffixes (including full odd paths).
        for path in self.paths:
            interior = path.vs[1:-1]
            m = len(interior)
            if path.passive >= 0:
                for part in (interior[:path.passive], interior[path.passive:]):
                    if len(part) % 2:
                        for eta in (0,1):
                            yield 'passive-segment', set(part), eta, {}
            else:
                for j in range(1,m+1,2):
                    for part, boundary in ((interior[:j], j), (interior[m-j:], m-j)):
                        if 0 < boundary < m:
                            a,b=interior[boundary-1:boundary+1]
                            if not (self.F[a] or self.F[b] or self.N[a]!=self.N[b]):
                                continue
                        for eta in (0,1):
                            yield ('odd-path' if j==m else 'odd-transition'), set(part), eta, {}
        # Singleton-hub stars, including special-center pattern on odd paths.
        for v in sorted(range(self.h), key=lambda v: len(self.adj[v])):
            for hi in (self.B[v], 1-self.B[v]):
                flips = {v}
                valid = True
                for e in self.adj[v]:
                    path = self.paths[e]
                    forward = path.vs[0] == v
                    interior = path.vs[1:-1] if forward else path.vs[1:-1][::-1]
                    m = len(interior)
                    if path.passive >= 0:
                        k = path.passive if forward else m-path.passive
                        if k % 2:
                            valid = False
                            break
                        flips.update(interior[:k])
                    elif m % 2:
                        # Special bundles: all interior phases zero. Literal solver
                        # checks whether both center comparisons can be satisfied.
                        continue
                    elif m:
                        cut = next((i for i in range(2,m,2)
                                    if self.F[interior[i-1]] or self.F[interior[i]]
                                    or self.N[interior[i-1]] != self.N[interior[i]]), None)
                        if cut is not None:
                            flips.update(interior[:cut])
                        elif self.F[interior[0]] or self.N[interior[0]] == hi:
                            pass
                        else:
                            flips.update(interior)
                if valid:
                    yield 'hub-star', flips, 1^self.c[v], {v:hi}

    def solve(self):
        # Fast bounded scan first; if it misses, exhaust every recipe's affine
        # space. A success is always an independently checked literal witness.
        recipes = list(self.recipes())
        for cap in (128,None):
            seen = set()
            for kind, flips, eta, pin in recipes:
                key = (tuple(sorted(flips)),eta,tuple(pin.items()))
                if key in seen:
                    continue
                seen.add(key)
                if self.solve_phase(flips,eta,pin,cap) is not None:
                    return kind
        return None


def connected(n, edges, deleted=frozenset()):
    remaining = set(range(n)) - set(deleted)
    if not remaining:
        return True
    adj = defaultdict(list)
    for a,b in edges:
        if a in remaining and b in remaining:
            adj[a].append(b)
            adj[b].append(a)
    q = [next(iter(remaining))]
    seen = set(q)
    for v in q:
        for w in adj[v]:
            if w not in seen:
                q.append(w)
                seen.add(w)
    return seen == remaining


def spanning_tree(n, edges):
    seen = {0}
    chosen = []
    while len(seen) < n:
        for i,(a,b) in enumerate(edges):
            if (a in seen) != (b in seen):
                seen.update((a,b))
                chosen.append(i)
                break
        else:
            raise AssertionError('not connected')
    return chosen


def random_core(rng):
    h = rng.randrange(4,9)
    # Wheel support: 3-vertex-connected. Add arbitrary simple support edges.
    edges = [(0,i) for i in range(1,h)] + [(i,1+i%(h-1)) for i in range(1,h)]
    edges = sorted({tuple(sorted(e)) for e in edges})
    for a,b in combinations(range(h),2):
        if (a,b) not in edges and rng.random() < .18:
            edges.append((a,b))
    # Fix odd degrees by tree-edge duplication, then introduce further multiplicity.
    tree = spanning_tree(h,edges)
    d = [0]*h
    for a,b in edges:
        d[a]+=1; d[b]+=1
    seen = {0}
    orient = []
    for i in tree:
        a,b = edges[i]
        if b in seen: a,b=b,a
        assert a in seen and b not in seen
        seen.add(b)
        orient.append((a,b))
    for a,b in reversed(orient):
        if d[b]%2:
            edges.append(tuple(sorted((a,b))))
            d[a]+=1;d[b]+=1
    if rng.random()<.5:
        e = rng.choice(edges)
        edges.extend((e,e))
    return h,edges,set(tree)


def make_instance(rng, mode):
    if mode=='square':
        h=4; edges=[(0,1),(1,2),(2,3),(0,3),(0,2),(0,2),(1,3),(1,3)]
        c=[0,1,0,1]; active=set(range(len(edges)))
    elif mode.startswith('even'):
        k=int(mode[4:]);h=2*k
        edges=[(a,b) for a in range(k) for b in range(k,h)]
        if k%2: edges.extend((a,a+k) for a in range(k))
        if rng.random()<.7:
            e=rng.choice(edges);edges.extend((e,e))
        c=[0]*k+[1]*k
        active=set(spanning_tree(h,edges))
    elif mode=='special':
        h=8; edges=[(i,(i+1)%8) for i in range(8)]
        for i in range(4): edges.extend(((i,i+4),(i,i+4)))
        c=[i%2 for i in range(8)]
        active=set(range(len(edges)))
        # One ordinary edge can absorb without disconnecting the genuine graph.
        active.remove(rng.randrange(8))
    else:
        h,edges,active=random_core(rng)
        c=[rng.randrange(2) for _ in range(h)]
    paths=[]; used_direct=set(); used_passive=set(); loopN={}; loopF={}
    for e,(a,b) in enumerate(edges):
        # Always keep a spanning tree genuine. Other paths may contain a passive edge.
        want_passive=e not in active and rng.random()<.8
        if mode=='special' and e not in active: want_passive=True
        if want_passive:
            choices=[(m,k) for m in range(6) for k in range(m+1)
                     if (k!=0 or a not in used_passive) and (k!=m or b not in used_passive)]
            if mode=='special' or mode.startswith('even'): choices=[(m,k) for m,k in choices if k%2==0 and (m-k)%2==0]
            m,k=rng.choice(choices)
            if k==0:used_passive.add(a)
            if k==m:used_passive.add(b)
            passive=k
        else:
            parity=1^(c[a]^c[b])
            choices=list(range(parity,6,2))
            if tuple(sorted((a,b))) in used_direct: choices=[m for m in choices if m]
            if mode in ('square','special'):
                # Near-special configurations; ordinary paths are direct, doubled
                # diagonal/antipodal paths homogeneous with congruent odd lengths.
                if parity: choices=[1,5]
                else: choices=[0]
            m=rng.choice(choices)
            if not m: used_direct.add(tuple(sorted((a,b))))
            passive=-1
        vs=[a]
        uniformN=rng.randrange(2)
        for j in range(1,m+1):
            vs.append(len(c))
            c.append((c[a]^(j%2)) if passive<0 or j<=passive else (c[b]^((m+1-j)%2)))
            if mode in ('square','special') and passive<0 and m%2:
                loopN[vs[-1]]=1
                loopF[vs[-1]]=0
            if mode.startswith('even'):
                loopN[vs[-1]]=uniformN
                loopF[vs[-1]]=0
        vs.append(b)
        signs=[0]*(m+1)
        if passive>=0: signs[passive]=rng.randrange(2)
        paths.append(Path(tuple(vs),tuple(signs),passive))
    if len(c)%2: return None
    N=[loopN.get(i,rng.randrange(2)) for i in range(len(c))]
    F=[loopF.get(i,int(rng.random()<.2)) for i in range(len(c))]
    if mode in ('square','special'):
        N[:h]=[0]*h;F[:h]=[0]*h
        # In a fully special square, compatibility fails. Perturb a loop to
        # create a genuine instance rather than accidentally test a noninstance.
    E=sum(len(p.signs) for p in paths); S=sum(sum(p.signs) for p in paths)
    if mode.startswith('even'):
        F=[0]*len(c)
        if (E+sum(c)+S)%2!=1:return None
    elif (E+sum(c)+S+sum(F))%2!=1:
        i=rng.randrange(len(c));F[i]^=1
    return Instance(h,paths,c,N,F)


def check_local_arithmetic():
    count=0
    g=lambda d:d-2*(d//4)
    for h in range(5,101):
        for k in range(h//2+1):
            for d0 in (h*k,h+(h-2)*k):
                for d in range(max(4,d0+(d0%2)),max(4,d0+(d0%2))+20,2):
                    assert g(d)-4*k>=-2
                    if d0==h+(h-2)*k:
                        assert g(d)-4-4*k+(2*k if h<=9 else 0)>=-2
                    count+=1
    for r in range(3,101):
        for u in range(r+1):
            assert max(u,r-u)>=2
            if r>=4: assert max(2+u,1+r-u)>=4
            count+=1
    for x,N in product(range(2),repeat=2):
        R=(2+3-2*x+2*N)%4
        assert R%2==1 and R//2==x^N
        assert R!=(1+2*x+2*(1-N))%4
        count+=1
    return count


def main():
    rng=random.Random(421215)
    counts=Counter()
    tested=0
    for mode,goal in [('random',400),('square',100),('special',100),('even3',100),('even4',100),('even5',40),('even6',20)]:
        done=0
        while done<goal:
            I=make_instance(rng,mode)
            if I is None:continue
            result=I.solve()
            if result is None:
                raise AssertionError((mode,'no recipe witness',I.h,I.paths,I.c,I.N,I.F))
            counts[(mode,result)]+=1
            tested+=1;done+=1
            if tested%100==0:print('checked',tested,flush=True)
    print('arithmetic checks:',check_local_arithmetic())
    print('literal compatible instances:',tested)
    for k,v in sorted(counts.items()):print(k,v)
    print('PASS: independent core-cycle-space / literal residue witnesses')

if __name__=='__main__':main()
