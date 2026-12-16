#!/usr/bin/env python3
"""Exact small quotient checks for star-port residual trace theorem (Agent24).

Weights are bundle sizes, and the internal star multiplicity is at least k.
The baseline exhausts all center/bundle deletions and cheap cut orientations.
The second test uses center and unit-bundle deletions after mandatory pair bundles.
No external dependencies other than optional networkx for the atlas.
"""
from itertools import combinations
from random import Random
import argparse, json, time


def subsets(n):
    return range(1 << n)


def bits(mask):
    while mask:
        x = mask & -mask
        yield x.bit_length() - 1
        mask ^= x


def subset_weights(weights):
    ws = [0] * (1 << len(weights))
    for i in range(1, len(ws)):
        j = i & -i
        ws[i] = ws[i ^ j] + weights[j.bit_length() - 1]
    return ws


class Model:
    def __init__(self, n, edges):
        self.n = n
        self.full = (1 << n)-1
        self.edges = edges
        self.m = len(edges)
        self.full_e = (1 << self.m)-1
        self.weights = [w for u,v,w in edges]
        self.wmask = subset_weights(self.weights)
        self.endpoints = [(1<<u)|(1<<v) for u,v,w in edges]
        self.cutmask = [sum(1<<j for j,(u,v,w) in enumerate(edges)
                            if ((s>>u) ^ (s>>v)) & 1)
                        for s in subsets(n)]
        self.cap = [self.wmask[b] for b in self.cutmask]
        self.delta = max(self.cap[1<<v] for v in range(n))
        self._neigh = {}
        self._support = {}

    def neighbors(self, emask):
        if emask not in self._neigh:
            a = [0]*self.n
            for j in bits(emask):
                u,v,w = self.edges[j]
                a[u] |= 1<<v
                a[v] |= 1<<u
            self._neigh[emask] = a
        return self._neigh[emask]

    def component_supports(self, emask, deleted_centers):
        """Complete multibag support list in the actual port graph after
        the indicated center deletions and destroyed matching bundles.
        Single-bag components are irrelevant below the bag gate.
        """
        key = (emask, deleted_centers)
        if key in self._support:
            return self._support[key]
        adj = self.neighbors(emask)
        rem = self.full ^ deleted_centers
        out = set()
        while rem:
            c = rem & -rem
            fringe = c
            rem ^= c
            while fringe:
                nn = 0
                for v in bits(fringe):
                    nn |= adj[v]
                fringe = nn & rem
                rem ^= fringe
                c |= fringe
            support = c
            for v in bits(c):
                support |= adj[v]
            if support.bit_count() >= 2:
                out.add(support)
        for j in bits(emask):
            e = self.endpoints[j]
            if e & deleted_centers == e:
                out.add(e)
        ans = tuple(out)
        self._support[key] = ans
        return ans

    def orientation_data(self, k, maxfree=14):
        # Record one representative per nontrivial cheap complementary pair.
        # Singleton shores necessarily forbidden when k > delta+1.
        assert k > self.delta+1
        fixed = []
        free = []
        for s in range(1, 1 << (self.n-1)):
            if self.cap[s] >= k:
                continue
            t = self.full ^ s
            if s.bit_count() == t.bit_count() == 1:
                return None  # impossible below bag gate (n=2)
            if s.bit_count() == 1:
                fixed.append(t)
            elif t.bit_count() == 1:
                fixed.append(s)
            else:
                free.append(s)
        q = len(free)
        if q > maxfree:
            return 'skip'
        size = 1 << q
        allmask = (1 << size)-1
        ones = []
        for j in range(q):
            run = 1 << j
            # orientation indices with bit j = 1 choose the representative.
            mask = ((1<<run)-1) << run
            while (mask.bit_length() < size):
                mask |= mask << mask.bit_length()
            ones.append(mask & allmask)
        eligible = [0] * (1<<self.n)
        for s in range(1, 1<<self.n):
            if any(not (s & t) for t in fixed):
                continue
            mask = allmask
            for j,t in enumerate(free):
                u = self.full ^ t
                if not s & u:
                    mask &= ones[j]
                elif not s & t:
                    mask &= allmask ^ ones[j]
            eligible[s] = mask
        return fixed,free,eligible,allmask

    def allowed(self, k, data, i):
        fixed,free,eligible,allmask = data
        return set(fixed+[t if (i>>j)&1 else self.full^t
                          for j,t in enumerate(free)]+[self.full])

    def exact(self,k,data):
        """Independent brute baseline: all deletions of full bundles and
        center subsets. Partial bundle losses leave the same possible
        connected multibag support, so cannot change existence of an egg.
        """
        fixed,free,eligible,allmask = data
        valid = allmask
        checked = 0
        for j in range(1<<self.m):
            cost = self.wmask[j]
            if cost >= k:
                continue
            e = self.full_e ^ j
            for d in subsets(self.n):
                if d.bit_count()+cost >= k:
                    continue
                support = self.component_supports(e,d)
                good = 0
                for s in support:
                    good |= eligible[s]
                valid &= good
                checked += 1
                if not valid:
                    return valid,checked
        return valid,checked

    def residual(self,k,data,i):
        """Second oracle: exact pair membership, then center-only deletion
        after destroying all mandatory pairs. No rank theorem used.
        """
        eligible = data[2]
        bit = 1<<i
        f = sum(1<<j for j,s in enumerate(self.endpoints) if eligible[s]&bit)
        b = self.wmask[f]
        if b >= k:
            return True,f,0
        g = k-b
        e = self.full_e ^ f
        units = sum(1<<j for j in bits(e) if self.weights[j] == 1)
        j = units
        while True:
            jc = j.bit_count()
            if jc < g:
                for d in subsets(self.n):
                    if d.bit_count()+jc >= g:
                        continue
                    if not any(eligible[s]&bit for s in self.component_supports(e^j,d)):
                        return False,f,g
            if j == 0: break
            j = (j-1)&units
        return True,f,g

    def trace(self,k,data,i,f,g,initial=0):
        """Construct the min-capacity trace tree; detect an actual hard
        corner before trying to build it. Returns (ok,marks,pairs,witness).
        """
        a = self.allowed(k,data,i)
        cap = [self.wmask[e & ~f] for e in self.cutmask]
        cheap = [s for s in subsets(self.n) if cap[s]<g]
        positives = [s for s in cheap if s in a]
        pairs = 0
        for s,t in combinations(positives,2):
            if (s^t)&initial == 0 and cap[s]==cap[t] and cap[s&t]<=cap[s]:
                pairs += 1
                if s&t not in a:
                    return False,0,pairs,(s,t,s&t,cap[s],cap[s&t])
        marked = {1<<v for v in bits(initial)}
        def split(ss):
            pos=[s for s in ss if s in a]
            neg=[s for s in ss if s not in a]
            if not pos or not neg:
                return
            alpha=min(cap[s] for s in pos)
            beta=min(cap[s] for s in neg)
            x=self.full
            y=0
            for s in pos:
                if cap[s]==alpha:
                    x &= s
            for s in neg:
                if cap[s]==beta:
                    y |= s
            assert x in pos and cap[x]==alpha, (x,alpha,pos)
            assert y in neg and cap[y]==beta, (y,beta,neg)
            diff=x&~y
            assert diff
            z=diff&-diff
            marked.add(z)
            split([s for s in ss if s&z])
            split([s for s in ss if not s&z])
        classes={}
        for s in cheap:
            classes.setdefault(s&initial,[]).append(s)
        for ss in classes.values(): split(ss)
        mm=sum(marked)
        tr={}
        for s in cheap:
            v=s in a
            assert tr.setdefault(s&mm,v)==v
        z0=initial.bit_count()
        assert len(marked)<= z0 + (1<<z0)*((1<<(2*g-1))-1)
        return True,len(marked),pairs,None


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--random',type=int,default=200)
    p.add_argument('--seed',type=int,default=2412026)
    p.add_argument('--maxfree',type=int,default=12)
    args=p.parse_args()
    rng=Random(args.seed)
    import networkx as nx
    graphs=[]
    for G in nx.graph_atlas_g():
        n=len(G)
        if 2<=n<=5 and nx.is_connected(G):
            graphs.append((n,list(G.edges())))
    for t in range(args.random):
        n=rng.randrange(3,8)
        E=set()
        for i in range(1,n):
            E.add((rng.randrange(i),i))
        prob=rng.choice([.10,.25,.5,.75])
        for i in range(n):
            for j in range(i+1,n):
                if rng.random()<prob:
                    E.add((i,j))
        # Limit the baseline state space (2^m times 2^n).
        if len(E)>11:
            E=set(sorted(E)[:11])
            G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(E)
            if not nx.is_connected(G): continue
        graphs.append((n,sorted(E)))
    stats={x:0 for x in ('models','thresholds','skipped','baseline_deletions',
                         'orientations','yes_orientations','residual_yes',
                         'corner_pairs','trace_max_marks','weight2_hard','marked_pairs','marked_max','charge_checks')}
    first=None
    for n,E in graphs:
        weights_sets=([3]*len(E),[2]*len(E),
                      [rng.randrange(2,7) for _ in E],
                      [rng.randrange(3,8) for _ in E],
                      [rng.randrange(1,5) for _ in E]) if n<=5 else (
                      [rng.randrange(2,5) for _ in E],
                      [rng.randrange(3,6) for _ in E],
                      [rng.randrange(1,5) for _ in E])
        for ws in weights_sets:
            m=Model(n,[(u,v,w) for (u,v),w in zip(E,ws)])
            stats['models']+=1
            # A hitter deleting all centers and one port per bundle is an
            # unconditional upper bound. Only use moderate thresholds
            # spanning the largest bag and weighted cut scales.
            hi=min(sum(ws)+n,max(m.cap)+n)
            kk=set(range(m.delta+2,min(hi,m.delta+7)+1))
            kk.update(c+1 for c in set(m.cap) if m.delta+2<=c+1<=hi)
            for k in sorted(kk):
                data=m.orientation_data(k,args.maxfree)
                if data is None: continue
                if data=='skip':
                    stats['skipped']+=1
                    continue
                stats['thresholds']+=1
                direct,states=m.exact(k,data)
                stats['baseline_deletions']+=states
                stats['yes_orientations']+=direct.bit_count()
                for i in range(1<<len(data[1])):
                    stats['orientations']+=1
                    v,f,g=m.residual(k,data,i)
                    assert v==bool((direct>>i)&1), (n,E,ws,k,i,v)
                    if v and g>0:
                        stats['residual_yes']+=1
                        ok,z,pairs,wit=m.trace(k,data,i,f,g)
                        stats['corner_pairs']+=pairs
                        stats['trace_max_marks']=max(stats['trace_max_marks'],z)
                        if not ok:
                            assert min(ws)<3, (n,E,ws,k,i,f,g,wit)
                            stats['weight2_hard']+=1
                            if first is None:
                                first=dict(n=n,edges=m.edges,k=k,orientation=i,
                                           allowed=sorted(m.allowed(k,data,i)),
                                           F=f,g=g,corner=wit)
                                print('FIRST_SMALL_WEIGHT_HARD',json.dumps(first),flush=True)
                        marks=0
                        for j in bits(m.full_e^f):
                            if ws[j]<=2: marks |= m.endpoints[j]
                        mok,mz,mpairs,mwit=m.trace(k,data,i,f,g,marks)
                        assert mok,(n,E,ws,k,i,f,g,mwit,marks)
                        stats['marked_pairs']+=mpairs
                        stats['marked_max']=max(stats['marked_max'],mz)
            # Independently brute-force the minimum center/full-bundle
            # blocker cost on seeded partition-boundary graphs.
            for _ in range(10):
                cell=[rng.randrange(3) for _ in range(n)]
                cross=[(u,v,w) for u,v,w in m.edges if cell[u]!=cell[v]]
                if not cross: continue
                exact=min(d.bit_count()+sum(w for u,v,w in cross
                          if ((1<<u)|(1<<v))&d != ((1<<u)|(1<<v)))
                          for d in subsets(n))
                Q=nx.Graph();Q.add_weighted_edges_from(cross)
                charge=sum(min(len(C),sum(Q[u][v]['weight'] for u,v in Q.subgraph(C).edges()))
                           for C in nx.connected_components(Q))
                assert charge==exact,(cross,charge,exact)
                stats['charge_checks']+=1
    print(json.dumps(stats,sort_keys=True),flush=True)

if __name__=='__main__':
    main()
