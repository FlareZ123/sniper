
"""Exact finite diagnostics for the thin-line singleton search (Agent19).

Run Python 3 + networkx. Exhaustive literal PSD forcing on the graph atlas;
the proof/algorithm does not depend on these finite examples.
"""
from functools import lru_cache
from itertools import combinations
import networkx as nx

def bits(m):
    while m:
        b = m & -m
        yield b.bit_length() - 1
        m ^= b

def subs(m):
    s = m
    while True:
        yield s
        if not s:
            break
        s = (s - 1) & m

class Model:
    def __init__(self, g):
        g = nx.convert_node_labels_to_integers(g)
        self.n = n = len(g)
        self.V = V = (1 << n) - 1
        self.adj = [sum(1 << j for j in g[i]) for i in range(n)]
        self.edges = list(g.edges())
        self.h = [0] * (V+1)
        self.h[0] = V
        for m in range(1, V+1):
            b = m & -m
            j = b.bit_length()-1
            self.h[m] = self.h[m^b] & ~(self.adj[j] | b)
        self.core = [self.terminal(m) for m in range(V+1)]
        self.r = r = [0]*(V+1)
        for m in range(1,V+1):
            r[m] = m.bit_count() if self.core[m] == 0 else max(
                r[m ^ (1<<j)] for j in bits(m))
        self.positive = True
        for m in range(V+1):
            rest = V ^ m
            c = sum(1<<j for j in bits(m) if r[m] == r[m^(1<<j)])
            if c != self.core[m]:
                self.positive = False
                return
            for i,j in combinations(bits(rest),2):
                a,b = 1<<i,1<<j
                if r[m|a]+r[m|b] < r[m]+r[m|a|b]:
                    self.positive = False
                    return
        self.d = r[V]
        assert all(r[1<<i] for i in range(n)), "exclude isolated vertices"
        self.cl = [m | sum(1<<j for j in bits(V^m)
                           if r[m|(1<<j)]==r[m]) for m in range(V+1)]
        self.classes = sorted({self.cl[1<<i] for i in range(n)})
        self.reps = [c & -c for c in self.classes]
        self.m = len(self.classes)
        self.thin = nx.Graph()
        self.thin.add_nodes_from(range(self.m))
        for i,j in combinations(range(self.m),2):
            if self.cl[self.reps[i]|self.reps[j]] == self.classes[i]|self.classes[j]:
                self.thin.add_edge(i,j)
        remaining = self.thin.copy()
        order, kappa = [],0
        while remaining:
            i = min(remaining, key=lambda a:(remaining.degree(a),a))
            kappa=max(kappa,remaining.degree(i))
            order.append(i)
            remaining.remove_node(i)
        self.kappa=kappa
        self.order=order
        self.pos={i:j for j,i in enumerate(order)}
        self.forward = {i:sum(self.classes[j] for j in self.thin[i]
                              if self.pos[j]>self.pos[i]) for i in order}
        self.cmasks = {self.classmask(i) for i in range(1<<self.m)}

    def classmask(self, s):
        return sum(self.classes[i] for i in bits(s))

    @lru_cache(None)
    def components(self, w):
        out=[]
        while w:
            c=w&-w
            old=0
            while c!=old:
                old=c
                c|=self.nbr(c)&w
            out.append(c)
            w^=c
        return tuple(out)

    def nbr(self, m):
        out=0
        for i in bits(m):
            out |= self.adj[i]
        return out

    def terminal(self,w):
        while w:
            forced=0
            for c in self.components(w):
                for i in bits(self.V^w):
                    a=self.adj[i]&c
                    if a and a&(a-1)==0:
                        forced|=a
            if not forced:
                break
            w &= ~forced
        return w

    def detour(self,a,u,v):
        c=1<<u
        old=0
        while c!=old:
            old=c
            for i in bits(old):
                nei=self.adj[i]
                if i==u:
                    nei &= ~(1<<v)
                elif i==v:
                    nei &= ~(1<<u)
                c |= nei&a
        return bool(c&(1<<v))

    def witness(self,a,u,v):
        x=(1<<u)|(1<<v)
        return (a&x==x and self.core[a]==a and
                self.r[a]==self.r[a^x]+1 and self.detour(a,u,v))

    def zero(self,u,v):
        x=(1<<u)|(1<<v)
        return any(self.witness(self.core[self.h[1<<y]|x],u,v)
                   for y in bits(self.adj[u]&self.adj[v]))

    def candidates_degree(self):
        cand={0}
        for i in self.thin:
            pool=sum(self.classes[j] for j in self.thin[i]) | self.classes[i]
            cand.update(f for f in self.cmasks if f&~pool==0)
        for i,j in self.thin.edges():
            pool=0
            for k in set(self.thin[i])|set(self.thin[j]):
                pool |= self.classes[k]
            cand.update(f for f in self.cmasks if f&~pool==0)
        return cand

    def candidates_degeneracy(self,t):
        """Generate candidate flats for all terminal pairs; literal test later."""
        cand={0}
        for i in self.order:
            x=self.classes[i]
            o=self.forward[i]
            ssets=[s for s in self.cmasks if s&~o==0]
            cand.update(ssets)
            cand.update(x|s for s in ssets)
            for s in ssets:
                # C consists of singleton parallel classes in S.
                singleton=sum(self.classes[j] for j in range(self.m)
                              if self.classes[j]&s and self.classes[j].bit_count()==1)
                for c in subs(singleton):
                    nc=c.bit_count()
                    if nc>t:
                        continue
                    s0=s^c
                    # Y is a basis extension of H(P) over S0.
                    # Every y must be anticomplete to x; this is only an optimization.
                    for ys in combinations(bits(self.h[x]&~s0),nc+1):
                        y=sum(1<<j for j in ys)
                        if self.r[s0|y]!=self.r[s0]+nc+1:
                            continue
                        p=self.h[s0|y]
                        if p&x!=x or p&s or self.cl[p]!=p or self.core[p]!=p:
                            continue
                        if len(self.components(p))!=1:
                            continue
                        l=p|s
                        if self.cl[l]!=l or self.r[l]!=self.d-1:
                            continue
                        for b in ssets:
                            if b&~s==0:
                                cand.add(p|b)
        return cand

    def normal(self,a,u,v):
        x=(1<<u)|(1<<v)
        r=self.r
        t=(a^x).bit_count()-self.core[a^x].bit_count()
        while True:
            f=self.cl[a^x]
            a=f|x
            rr=self.h[a]
            l=self.cl[f|rr]
            assert not (f&x) and not (rr&f)
            assert self.witness(a,u,v) and len(self.components(a))==1
            assert r[l]==self.d-1
            assert (f^self.core[f]).bit_count()<=t
            if l==f|rr:
                return f,rr
            z=(l&~(f|rr))&-(l&~(f|rr))
            # basis of F union R; fundamental circuit of z.
            b=0
            for j in bits(f|rr):
                j=1<<j
                if r[b|j]>r[b]:
                    b|=j
            c=z|sum(1<<j for j in bits(b) if r[(b^(1<<j))|z]==r[b])
            assert c&f and c&rr and self.core[c]==c
            old=r[a]
            a|=c
            assert r[a]>old

def run():
    positive=edges=bad=normal=deg_branch=cyclic=0
    recovered=[0,0,0] # earliest in R, coloop, core
    core_with_coloops=0
    subdivisions=0
    max_kappa=0
    for g in nx.graph_atlas_g():
        if len(g)<2 or not nx.is_connected(g):
            continue
        a=Model(g)
        if not a.positive:
            continue
        positive+=1
        max_kappa=max(max_kappa,a.kappa)
        bydeg=a.candidates_degree()
        byorder=a.candidates_degeneracy(a.kappa)
        cyclicorder=a.candidates_degeneracy(0)
        for u,v in a.edges:
            edges+=1
            x=(1<<u)|(1<<v)
            ws=[w for w in range(a.V+1) if a.witness(w,u,v)
                and len(a.components(w))==1]
            z=a.zero(u,v)
            def hits(cand):
                return any(not f&x and a.witness(f|x,u,v) for f in cand)
            assert bool(ws)==(z or hits(bydeg))
            assert bool(ws)==(z or hits(byorder))
            if ws:
                bad+=1
                for w in ws:
                    f,rr=a.normal(w,u,v)
                    normal+=1
                    if a.core[w^x]==w^x:
                        cyclic+=1
                        assert z or hits(cyclicorder)
                    if z:
                        continue
                    deg_branch+=1
                    l=f|rr
                    i=next(i for i in a.order if a.classes[i]&l)
                    c=a.classes[i]
                    if c&rr:
                        recovered[0]+=1
                        assert f&~a.forward[i]==0
                    elif c&~a.core[f]:
                        recovered[1]+=1
                        assert f&~(c|a.forward[i])==0
                    else:
                        recovered[2]+=1
                        p=next(p for p in a.components(a.core[f]) if p&c)
                        s=l^p
                        cc=f^a.core[f]
                        assert s&~a.forward[i]==0
                        assert a.r[a.h[p]]==a.r[s^cc]+cc.bit_count()+1
                        assert a.h[a.h[p]]==p
                        core_with_coloops += bool(cc)
            else:
                h=g.copy()
                h.remove_edge(u,v)
                h.add_edges_from([(u,len(g)),(v,len(g))])
                b=Model(h)
                assert b.positive
                assert b.kappa<=a.kappa+5
                U=a.V^x
                for w in subs(U):
                    assert a.r[w]==b.r[w]
                subdivisions+=1
        Model.components.cache_clear()
    print("positive",positive,"edge decisions",edges,"bad",bad,
          "normalized witnesses",normal,"cyclic witnesses",cyclic,
          "nonzero-defect normal cases",deg_branch,
          "earliest R/coloop/core",recovered,
          "core with coloops",core_with_coloops,
          "positive one-step subdivisions",subdivisions,
          "maximum thin degeneracy",max_kappa,"PASS")
if __name__=="__main__":
    run()
