#!/usr/bin/env python3
"""Exact finite constructor audit of the unrestricted four-live-port theorem."""
from collections import Counter, deque
from itertools import product
from random import Random
from long_factor_bridge_agent7 import Block, bits, exact_blocks, random_block, tree_case, leaf

class FullBlock(Block):
    def lift(self,A,counts,p=None):
        rows=[]
        for t,c in enumerate(counts):
            if c==0:
                rows.append((0,))
            else:
                a,b=bits(A&self.tilemask[t])
                rows.append(self.arcs(t,a,b))
        for paths in product(*rows):
            S=0
            for path in paths:
                S|=path
            if (p is None or not S>>p&1) and self.valid(S):
                return S
        raise AssertionError(("light lift",self.lengths,self.matching,A,p))

    def gap(self,p):
        t=self.tile_of[p]; cyc=self.tiles[t]; j=cyc.index(p)
        out=[]
        for d in (-1,1):
            i=(j+d)%len(cyc)
            while not self.I>>cyc[i]&1:
                i=(i+d)%len(cyc)
            out.append(cyc[i])
        return tuple(out)

    def inactive_forest(self,counts):
        adj={t:[] for t,c in enumerate(counts) if c==0}
        parent={t:t for t in adj}
        def find(t):
            while parent[t]!=t:
                t=parent[t]
            return t
        for a,b in self.matching:
            x,y=self.tile_of[a],self.tile_of[b]
            if x in adj and y in adj:
                X,Y=find(x),find(y)
                assert X!=Y, ("inactive cycle",self.lengths,self.matching,counts)
                parent[X]=Y
                adj[x].append(y);adj[y].append(x)
        return adj

    def exclusion(self,p,states,stats):
        v=self.tile_of[p]; a,b=self.gap(p); bad=(1<<a)|(1<<b)
        candidates=[(A,c) for A,c in states if A&self.tilemask[v]!=bad]
        t3=self.r.count(3)
        def key(state):
            A,c=state
            return (sum(x==2 and r==3 for x,r in zip(c,self.r)),A.bit_count())
        A,counts=max(candidates,key=key)
        a3=key((A,counts))[0]
        assert 2*a3>=t3, ("conditional degree-three",self.lengths,self.matching,p,a3,t3)
        # Lexicographic maximization also exhausts all inactive cycle additions.
        forest=self.inactive_forest(counts)
        S=self.lift(A,counts,p)
        k=(S&self.I&~A).bit_count()
        blocked={t for t in forest
                 if any(self.neigh[u]&S for u in bits(self.tilemask[t]&self.I))}
        b2=sum(self.r[t]==2 for t in blocked);b3=len(blocked)-b2
        assert b2+b3<=k and b3<=t3-a3<=a3
        seen=set();picked=[]
        for t in forest:
            if t in seen or t in blocked:
                continue
            sides=[[],[]]
            stack=[(t,0)];seen.add(t)
            while stack:
                x,d=stack.pop();sides[d].append(x)
                for y in forest[x]:
                    if y not in seen and y not in blocked:
                        seen.add(y);stack.append((y,1-d))
            picked.extend(max(sides,key=lambda z:sum(self.r[x] for x in z)))
        for t in picked:
            S|=self.tilemask[t]
        assert self.valid(S) and not S>>p&1
        assert (S&self.I).bit_count()>=self.m, ("unsafe E",self.lengths,self.matching,p)
        stats["unsafe_E"]+=1
        if A.bit_count()<self.m:stats["E_red_deficit"]+=1
        if b3:stats["E_blocked_degree_three"]+=1
        if picked:stats["E_forest_recovery"]+=1
        return S

    def pair_cycles(self):
        pair_of={}; pair_ports=[]
        for t in range(len(self.tiles)):
            ports=list(bits(self.tilemask[t]&self.I))
            assert len(ports)==4
            for j in (0,1):
                pair_ports.append((ports[j],ports[j+2]))
                for u in pair_ports[-1]:
                    pair_of[u]=len(pair_ports)-1
        adj=[[] for _ in pair_ports]
        ends=[]
        for e,(a,b) in enumerate(self.matching):
            x,y=pair_of[a],pair_of[b]
            assert x!=y
            adj[x].append((y,e));adj[y].append((x,e));ends.append((x,y))
        assert all(len(z)==2 for z in adj)
        done=set();cycs=[]
        for root in range(len(adj)):
            if root in done:continue
            ns=[];es=[];x=root;prev=-1
            while x not in done:
                done.add(x);ns.append(x)
                y,e=next((y,e) for y,e in adj[x] if e!=prev)
                es.append(e);prev=e;x=y
            assert x==root and len(ns)%2==0
            cycs.append((ns,es))
        return pair_of,cycs

    def p_cycle(self,p):
        t=self.tile_of[p]; mask=self.tilemask[t] & ~(1<<p)
        a,b=bits(self.neigh[p]&mask)
        q=deque([a]); prev={a:None}
        while q and b not in prev:
            u=q.popleft()
            for v in bits(self.neigh[u]&mask):
                if v not in prev:
                    prev[v]=u;q.append(v)
        assert b in prev
        S=1<<p;u=b
        while u is not None:
            S|=1<<u;u=prev[u]
        assert self.valid(S) and (S&self.I).bit_count()>=2
        return S

    def marked(self,p,stats):
        v=self.tile_of[p]; a,b=self.gap(p)
        pairs,cycles=self.pair_cycles();x,y=pairs[a],pairs[b]
        assert x!=y
        px=next(j for j,(ns,es) in enumerate(cycles) if x in ns)
        py=next(j for j,(ns,es) in enumerate(cycles) if y in ns)
        red=set()
        port_edge={u:e for e,edge in enumerate(self.matching) for u in edge}
        kind="distinct" if px!=py else None
        for j,(ns,es) in enumerate(cycles):
            if px!=py:
                target=port_edge[a] if j==px else (port_edge[b] if j==py else None)
                phase=0 if target is None else es.index(target)%2
                red.update(e for i,e in enumerate(es) if i%2==phase)
            elif j!=px:
                red.update(es[::2])
            else:
                ix=ns.index(x)
                ns=ns[ix:]+ns[:ix];es=es[ix:]+es[:ix]
                d=ns.index(y)
                kind="two_sinks" if d%2 else "source_sink"
                c=0 if d%2 else 1;first=c
                for i,e in enumerate(es):
                    if i and ns[i]!=y:c=1-c
                    if c:red.add(e)
                assert c==first
        A=sum((1<<u) for e in red for u in self.matching[e])
        counts=[(A&t).bit_count() for t in self.tilemask]
        assert all(c==2 for t,c in enumerate(counts) if t!=v)
        assert counts[v]==(0 if kind=="two_sinks" else 2)
        S=0
        for t,c in enumerate(counts):
            if not c:
                assert t==v and kind=="two_sinks"
                S|=self.p_cycle(p)
                continue
            a1,b1=bits(A&self.tilemask[t])
            paths=self.arcs(t,a1,b1)
            path=min(paths,key=lambda z:(z&self.I).bit_count())
            if t!=v or kind=="distinct":
                assert (path&self.I).bit_count()==2
            else:
                assert (path&self.I).bit_count()==3
            S|=path
        assert self.valid(S), ("marked invalid",self.lengths,self.matching,p,kind)
        assert (S&self.I).bit_count()+(S>>p&1)>=self.m+1
        stats["U_"+kind]+=1
        return S

    def inclusion(self,p,states,stats):
        A,c=max(states,key=lambda z:z[0].bit_count())
        if A.bit_count()>self.m:
            S=self.lift(A,c);stats["U_red_surplus"]+=1
        elif any(r in (2,3) for r in self.r):
            t=next(i for i,r in enumerate(self.r) if r in (2,3))
            A,c=next((A,c) for A,c in states if c[t]==0)
            assert A.bit_count()==self.m
            S=self.lift(A,c)
            if (S&self.I).bit_count()==self.m:
                S|=self.tilemask[t]
                stats["U_inactive_whole_tile"]+=1
            else:stats["U_mixed_extra"]+=1
        else:
            assert all(r==4 for r in self.r)
            def adjacent(A):
                for t in range(len(self.tiles)):
                    ports=list(bits(self.tilemask[t]&self.I))
                    active=[i for i,u in enumerate(ports) if A>>u&1]
                    if (active[1]-active[0])%4==2:return False
                return True
            # Exercise marked constructions whenever an adjacent state exists,
            # even if another state already offers an ordinary extra.
            if any(adjacent(A) for A,c in states):
                S=self.marked(p,stats)
            else:
                S=self.lift(A,c);stats["U_opposite_extra"]+=1
        assert self.valid(S) and (S&self.I).bit_count()+(S>>p&1)>=self.m+1
        return S

    def audit_full(self,stats):
        super().audit()
        states=list(self.all_active())
        for p in self.P:
            if p not in self.safe:
                self.E[p]=self.exclusion(p,states,stats)
                self.U[p]=self.inclusion(p,states,stats)
        assert set(self.E)==set(self.P)==set(self.U)
        assert all(self.valid(S) and not S>>p&1 and (S&self.I).bit_count()>=self.m
                   for p,S in self.E.items())
        assert all(self.valid(S) and (S&self.I).bit_count()+(S>>p&1)>=self.m+1
                   for p,S in self.U.items())
        # The old tree assembler chooses a child's parent port from .safe.
        # All ports are now certified, so expose them all to that assembler.
        self.safe=self.P

def pair_cycle_example(order):
    ports=[(0,4),(2,6),(8,12),(10,14)]
    edges=[]
    for cycle in order:
        for i,x in enumerate(cycle):
            y=cycle[(i+1)%len(cycle)]
            edges.append((ports[x][1],ports[y][0]))
    return FullBlock((8,8),edges)

def main():
    rng=Random(712151408);stats=Counter();library=[];count=0
    for B0 in exact_blocks():
        B=FullBlock(B0.lengths,B0.matching);B.audit_full(stats);count+=1
        if B.P and rng.random()<.025:library.append(B)
    for _ in range(500):
        B0=random_block(rng);B=FullBlock(B0.lengths,B0.matching)
        B.audit_full(stats);count+=1
        if B.P:library.append(B)
    for order in ([[0,2],[1,3]],[[0,2,1,3]],[[0,1,2,3]]):
        B=pair_cycle_example(order);B.audit_full(stats);library.append(B);count+=1
    assert all(stats["U_"+k]>0 for k in ("distinct","source_sink","two_sinks"))
    L=FullBlock((5,),((1,3),(2,4)));L.audit_full(stats)
    n,s,b=tree_case(rng,[L],L,root=L)
    assert n==10 and s>=5 and b==2
    # Both original bridge endpoints are unsafe; no valid safe root existed.
    assert L.r==[4] and L.P==(0,)
    sizes=[(n,s,b)]
    for _ in range(150):
        sizes.append(tree_case(rng,library,L))
    print("PASS unrestricted blocks",count,"new unsafe ports",stats["unsafe_E"])
    for k,v in sorted(stats.items()):print(k,v)
    print("PASS arbitrary-root trees",len(sizes),"vertices",sum(x[0] for x in sizes),
          "selected",sum(x[1] for x in sizes),"blocks",sum(x[2] for x in sizes))
    print("Root-impossible joined pentagon example",sizes[0])

if __name__=="__main__":
    main()
