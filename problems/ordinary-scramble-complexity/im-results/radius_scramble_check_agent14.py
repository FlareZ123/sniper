"""Finite regression for focused-core bounded-radius scramble reduction.
No external solver. Exact cheap-cut orientation oracle on small graphs.
The algorithmic theorem uses MSO instead of enumerating local transversals.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random, networkx as nx


def subsets_of_size(mask, s):
    bits = [1 << i for i in range(mask.bit_length()) if mask >> i & 1]
    for c in combinations(bits, s):
        yield sum(c)


class Graph:
    def __init__(self, g):
        self.n = len(g)
        self.V = (1 << self.n) - 1
        self.adj = [0] * self.n
        self.edges = []
        for u, v, d in g.edges(data=True):
            self.adj[u] |= 1 << v
            self.adj[v] |= 1 << u
            self.edges.append((1 << u, 1 << v, d.get('weight', 1)))
        self.cache = {}

    def comps(self, S):
        out = []
        while S:
            todo = S & -S
            C = 0
            while todo:
                x = todo & -todo
                todo ^= x
                if C & x:
                    continue
                C |= x
                todo |= self.adj[x.bit_length()-1] & S & ~C
            out.append(C)
            S ^= C
        return out

    def cut(self, S, V):
        return sum(w for x, y, w in self.edges if (x|y)&V == x|y and bool(x&S) != bool(y&S))

    def oracle(self, V, k, F):
        key = (V,k,F)
        if key in self.cache:
            return self.cache[key]
        if V.bit_count() < k or not F:
            return False
        if k == 1:
            return True
        # All cheap cuts, not only bonds. Anchor one vertex to avoid duplicates.
        cuts = []
        bit = V & -V
        S = (V-1)&V
        while S:
            if S&bit and self.cut(S,V)<k:
                T = V^S
                if S.bit_count()<k and T.bit_count()<k:
                    self.cache[key]=False
                    return False
                opts = (T,) if S.bit_count()<k else (S,) if T.bit_count()<k else (S,T)
                cuts.append(opts)
            S=(S-1)&V
        cuts.sort(key=len)
        # For a fixed orientation, all connected sets meeting every chosen side
        # form a scramble; hitting test uses components after k-1 deletions.
        # Add components of F as an extra existential witness family.
        families=[tuple(self.comps(V^H)) for H in subsets_of_size(V,k-1)]
        families.append(tuple(self.comps(F)))
        def dfs(i, fams):
            if i==len(cuts): return True
            for Q in cuts[i]:
                fs=[tuple(C for C in fam if C&Q) for fam in fams]
                if all(fs) and dfs(i+1,fs): return True
            return False
        ans=dfs(0,families)
        self.cache[key]=ans
        return ans

    def mark_transversal(self,V,A,a,k):
        # H hits all connected sets with >=k distinct marked vertices iff every
        # remaining component has <k marked vertices.
        U=V^A
        marks=self.adj[a]&U
        for s in range(min(k*(k-1),U.bit_count())+1):
            for H in subsets_of_size(U,s):
                if all((C&marks).bit_count()<k for C in self.comps(U^H)):
                    return H
        return None

    def branches(self,V,A,F,k,stats):
        assert A&V==A and F&V==F and F
        assert all(C&F in (0,C) for C in self.comps(V^A))
        P=A
        for a in range(self.n):
            if A>>a&1:
                H=self.mark_transversal(V,A,a,k)
                if H is None:
                    # The bounded-treewidth theorem guarantees a packing if
                    # this happens below the treewidth gate. On arbitrary
                    # small regression inputs, check YES independently.
                    assert self.oracle(V,k,V)
                    stats['transversal_gate']+=1
                    return None
                P|=H
        Ccs=self.comps(V^P)
        high=[]; low=[]; vect=Counter()
        for C in Ccs:
            assert all((C&self.adj[a]).bit_count()<k for a in range(self.n) if A>>a&1)
            if self.cut(C,V)>=k:
                high.append(C)
                v=tuple(min(k,sum(w for x,y,w in self.edges if (x==1<<a and y&C) or (y==1<<a and x&C))) for a in range(self.n) if P>>a&1)
                vect[v]+=1
                if vect[v]>=k:
                    stats['high_certificate']+=1
                    return None
            else:
                low.append(C)
        R=P
        for C in high: R|=C
        children=[]
        for B in [0]+[C for C in low if C&F]:
            retained=R|B
            groups=defaultdict(list)
            for C in low:
                if C==B:continue
                anchors=0
                for v in range(self.n):
                    if C>>v&1: anchors|=self.adj[v]&P
                assert anchors
                groups[anchors,bool(C&F)].append(C)
            for group in groups.values():
                stats['removed_components']+=max(0,len(group)-k)
                for C in group[:k]:retained|=C
            F1=B or (F&retained)
            if not F1:continue
            A1=P
            for a in range(self.n):
                if A>>a&1:A1|=self.adj[a]&retained
            assert A1&retained==A1
            assert all(C&F1 in (0,C) for C in self.comps(retained^A1))
            assert len(self.comps(retained))==1
            for v in range(self.n):
                if (retained^A1)>>v&1: assert self.adj[v]&~retained==0
            children.append((retained,A1,F1))
        assert sum(F1.bit_count() for _,_,F1 in children)<=2*F.bit_count()
        return children

    def reduction(self,g,k,stats):
        ecc=nx.eccentricity(g); r=min(ecc,key=ecc.get); radius=ecc[r]
        dist=nx.single_source_shortest_path_length(g,r)
        Q=[(self.V,1<<r,self.V)]
        for i in range(radius+1):
            assert sum(F.bit_count() for _,_,F in Q)<=2**i*self.n
            if not Q: return False
            N=[]
            for V,A,F in Q:
                stats['nodes']+=1
                assert all(A>>v&1 for v in dist if V>>v&1 and dist[v]<=i)
                ans=self.oracle(V,k,F)
                if A==V:
                    stats['bounded_leaves']+=1
                    if ans:return True
                    continue
                assert i<radius
                children=self.branches(V,A,F,k,stats)
                if children is None:
                    assert self.oracle(V,k,V)
                    return True
                child_ans=any(self.oracle(V1,k,F1) for V1,A1,F1 in children)
                assert ans==child_ans,(V,A,F,k,ans,child_ans,children)
                stats['focus_equivalences']+=1
                N.extend(children)
            Q=N
        assert not Q
        return False


def run():
    rng=random.Random(141412)
    stats=Counter()
    gs=[g for g in nx.graph_atlas_g() if len(g)>=1 and nx.is_connected(g)]
    for i in range(300):
        n=rng.randrange(3,10)
        g=nx.random_labeled_tree(n,seed=rng)
        for u,v in combinations(range(n),2):
            if not g.has_edge(u,v) and rng.random()<.14:g.add_edge(u,v)
        for u,v in g.edges:g[u][v]['weight']=rng.randrange(1,4)
        gs.append(g)
    for g in gs:
        G=Graph(g)
        for k in range(2,min(len(g),5)+1):
            expected=G.oracle(G.V,k,G.V)
            actual=G.reduction(g,k,stats)
            assert expected==actual,(g.edges,k,expected,actual)
            stats['thresholds']+=1
        stats['graphs']+=1
    print(dict(stats));print('PASS')

if __name__=='__main__':run()
