#!/usr/bin/env python3
"""Literal constructor audit of spaced/paired live-degree factor theorem."""
from collections import Counter
from itertools import combinations
from random import Random
from long_factor_bridge_agent7 import Block, bits, tree_case
from unrestricted_bridge_factor_agent7 import FullBlock

def components(n, edges, omit=-1):
    adj=[[] for _ in range(n)]
    for j,(a,b) in enumerate(edges):
        if j==omit:
            continue
        adj[a].append(b)
        adj[b].append(a)
    out=[]; seen=set()
    for v in range(n):
        if v in seen:
            continue
        stack=[v]; seen.add(v); C=[]
        while stack:
            w=stack.pop(); C.append(w)
            for x in adj[w]:
                if x not in seen:
                    seen.add(x); stack.append(x)
        out.append(C)
    return out

class WideBlock(Block):
    def __init__(self,lengths,matching,hard=(),rigid=()):
        self.lengths=tuple(lengths)
        self.tiles=[]; self.tile_of=[]
        for j,L in enumerate(lengths):
            assert L>=3
            q=len(self.tile_of)
            self.tiles.append(tuple(range(q,q+L)))
            self.tile_of.extend([j]*L)
        self.n=len(self.tile_of); self.neigh=[0]*self.n; self.edges=[]
        for cyc in self.tiles:
            for a,b in zip(cyc,cyc[1:]+cyc[:1]):
                self.add(a,b)
        self.matching=tuple(tuple(e) for e in matching)
        self.m=len(self.matching); self.I=0
        self.portedge={}
        for j,(a,b) in enumerate(self.matching):
            assert a!=b and not (self.I&((1<<a)|(1<<b)))
            self.add(a,b)
            self.I|=(1<<a)|(1<<b)
            self.portedge[a]=self.portedge[b]=j
        self.P=tuple(v for v in range(self.n) if not self.I>>v&1)
        self.safe=self.P
        self.tilemask=[sum(1<<v for v in c) for c in self.tiles]
        self.live=[list(bits(T&self.I)) for T in self.tilemask]
        self.r=[len(a) for a in self.live]
        self.hard=set(hard); self.rigid=set(rigid)
        assert not self.hard.intersection(self.rigid)
        assert not (self.hard and self.rigid)
        self.ordinary=set(range(len(lengths)))-self.hard-self.rigid
        self.pairs={}
        for t in range(len(lengths)):
            cyc=self.tiles[t]
            adj=[(a,b) for a,b in zip(cyc,cyc[1:]+cyc[:1])
                 if self.I>>a&1 and self.I>>b&1]
            spaced=not adj
            paired=all(sum(v in e for e in adj)==1 for v in self.live[t])
            if paired:
                self.pairs[t]=adj
            if t in self.hard:
                assert self.r[t]==4
            elif t in self.rigid:
                assert paired
            else:
                assert self.r[t]<=3 or spaced or (self.r[t]==4 and paired)
        quotient=[(self.tile_of[a],self.tile_of[b]) for a,b in self.matching]
        assert len(components(len(lengths),quotient))==1
        self.nodes=[]; self.odd=[]; node_of={}
        for t in range(len(lengths)):
            a=self.live[t]
            if t in self.hard:
                groups=[(a[0],a[2]),(a[1],a[3])]
            elif t in self.rigid:
                groups=self.pairs[t]
            else:
                groups=[a]
            for group in groups:
                k=len(self.nodes)
                self.nodes.append(tuple(group));self.odd.append(int(t in self.hard))
                for u in group:
                    assert u not in node_of
                    node_of[u]=k
        self.H=[(node_of[a],node_of[b]) for a,b in self.matching]
        C=components(len(self.nodes),self.H)
        if any(sum(self.odd[v] for v in K)%2 for K in C):
            raise ValueError("odd split component")
        if any(len(components(len(self.nodes),self.H,j))!=len(C)
               for j in range(self.m)):
            raise ValueError("split bridge")

    def arc(self,t,a,b):
        cyc=self.tiles[t]; k=cyc.index(a); out=1<<a
        while cyc[k]!=b:
            k=(k+1)%len(cyc);out|=1<<cyc[k]
        return out

    def redports(self,J):
        return sum((1<<u) for j,e in enumerate(self.matching) if J>>j&1 for u in e)

    def states(self):
        for J in range(1<<self.m):
            parity=[0]*len(self.nodes)
            for j,(a,b) in enumerate(self.H):
                if J>>j&1:
                    parity[a]^=1; parity[b]^=1
            if parity==self.odd:
                yield J

    def patterns(self,A):
        rows=[]
        for t,T in enumerate(self.tilemask):
            a=list(bits(A&T)); r=self.r[t]
            if t in self.hard:
                assert len(a)==2
                options=(self.arc(t,*a),self.arc(t,*a[::-1]))
                options=[s for s in options if (s&self.I).bit_count()==2]
                assert len(options)==1
                rows.append(tuple(options))
            elif t in self.rigid:
                rows.append((A&T,))
            elif not a:
                rows.append((0,T))
            elif len(a)==2 and self.arc(t,*a).bit_count()==2:
                rows.append((A&T,))
            elif len(a)==2 and self.arc(t,*a[::-1]).bit_count()==2:
                rows.append((A&T,))
            elif len(a)==4 and r==4 and t in self.pairs:
                rows.append((A&T,))
            else:
                assert len(a)%2==0
                opts=[0,0]
                for i,u in enumerate(a):
                    opts[i%2]|=self.arc(t,u,a[(i+1)%len(a)])
                rows.append(tuple(opts))
        for t,row in enumerate(rows):
            assert all((S&A)==(A&self.tilemask[t]) for S in row)
            if len(row)==2:
                assert row[0]|row[1]==self.tilemask[t]
                assert row[0]&row[1]==A&self.tilemask[t]
            else:
                assert row[0]&self.I==A&self.tilemask[t]
            for S in row:
                cyc=self.tiles[t]
                for j,u in enumerate(cyc):
                    if S>>u&1:
                        degree=(S>>cyc[j-1]&1)+(S>>cyc[(j+1)%len(cyc)]&1)
                        assert degree==2-(A>>u&1)
        return rows

    def lift(self,J,forced=None,stats=None):
        A=self.redports(J); rows=self.patterns(A)
        # Verify the full ordinary-blue forest, including fixed ordinary tiles.
        parent={t:t for t in self.ordinary}
        def root(v):
            while parent[v]!=v:
                v=parent[v]
            return v
        adj={t:[] for t,R in enumerate(rows) if len(R)==2}
        for j,(a,b) in enumerate(self.matching):
            if J>>j&1:
                continue
            x,y=self.tile_of[a],self.tile_of[b]
            if x in self.ordinary and y in self.ordinary:
                X,Y=root(x),root(y)
                assert X!=Y,("blue cycle",self.lengths,self.matching,J)
                parent[X]=Y
            if x in adj and y in adj:
                ax=int(bool(rows[x][1]>>a&1))
                by=int(bool(rows[y][1]>>b&1))
                # phase_x xor phase_y = 1 xor ax xor by
                sign=1^ax^by
                adj[x].append((y,sign));adj[y].append((x,sign))
                if stats is not None:stats["blue_constraints"]+=1
        order=list(adj)
        assignment={}
        if forced is not None:
            p,desired=forced;t=self.tile_of[p]
            if t in adj:
                order.remove(t);order.insert(0,t)
                first=int(bool(rows[t][1]>>p&1)==desired)
                first=1 if first else 0
            else:
                assert bool(rows[t][0]>>p&1)==desired
                first=0
        for t in order:
            if t in assignment:
                continue
            d=first if forced is not None and t==self.tile_of[forced[0]] else 0
            assignment[t]=d;stack=[t]
            while stack:
                x=stack.pop()
                for y,s in adj[x]:
                    want=assignment[x]^s
                    if y in assignment:
                        assert assignment[y]==want
                    else:
                        assignment[y]=want;stack.append(y)
        S=[0,0]
        for t,row in enumerate(rows):
            if len(row)==1:
                S[0]|=row[0];S[1]|=row[0]
            else:
                k=assignment[t]
                S[0]|=row[k];S[1]|=row[k^1]
        assert all((s&A)==A and self.valid(s) for s in S)
        if forced is not None:
            p,desired=forced
            assert bool(S[0]>>p&1)==desired
        if not self.rigid:
            assert sum((s&self.I).bit_count() for s in S)>=2*self.m
        return S

    def audit_wide(self,stats):
        states=list(self.states())
        assert states
        for e in range(self.m):
            assert 2*sum(J>>e&1 for J in states)==len(states)
        stats["states"]+=len(states)
        J=max(states,key=int.bit_count);A=2*J.bit_count()
        assert A>=self.m
        self.R=max(self.lift(J,stats=stats),key=lambda s:(s&self.I).bit_count())
        self.E={};self.U={}
        for p in self.P:
            t=self.tile_of[p]
            if t in self.hard:
                cyc=self.tiles[t];k=cyc.index(p)
                while not self.I>>cyc[k]&1:
                    k=(k+1)%len(cyc)
                e=self.portedge[cyc[k]]
                # Maximal under this pinned edge implies the ordinary-blue
                # forest, since its cycles cannot contain a hard incidence.
                K=max((k for k in states if not k>>e&1),key=int.bit_count)
                opts=self.lift(K,stats=stats)
                assert all(not s>>p&1 for s in opts)
                self.E[p]=max(opts,key=lambda s:(s&self.I).bit_count())
                stats["hard_E"]+=1
                if 2*K.bit_count()<self.m:stats["hard_E_deficit"]+=1
            else:
                self.E[p]=self.lift(J,forced=(p,False),stats=stats)[0]
                stats["ordinary_or_rigid_E"]+=1
            if A>self.m:
                self.U[p]=self.R
            elif self.m==0:
                self.U[p]=self.tilemask[t]
            else:
                # The only nontrivial tight case here is B with a high,
                # spaced ordinary tile. The preceding theorem handles A.
                assert not self.rigid
                w=next(w for w in self.ordinary if self.r[w]>=5)
                u=self.live[w][0];e=self.portedge[u]
                K=next(k for k in states if not k>>e&1)
                assert 2*K.bit_count()==self.m
                self.U[p]=self.lift(K,forced=(u,True),stats=stats)[0]
                stats["tight_U"]+=1
            assert self.valid(self.E[p]) and not self.E[p]>>p&1
            assert (self.E[p]&self.I).bit_count()>=self.m
            assert self.valid(self.U[p])
            assert (self.U[p]&self.I).bit_count()+(self.U[p]>>p&1)>=self.m+1
        assert self.valid(self.R) and (self.R&self.I).bit_count()>=self.m
        stats["blocks"]+=1

def random_block(rng,degree,kind):
    lengths=[];groups=[];hard=[];rigid=[];offset=0
    for t,r in enumerate(degree):
        if kind=="B" and r==4 and rng.random()<.75:
            L=r+rng.randrange(1,4); live=list(range(r));hard.append(t)
        elif kind=="C" and r>=4 and r%2==0 and rng.random()<.7:
            L=3*r//2;live=[3*j+k for j in range(r//2) for k in (0,1)]
            rigid.append(t)
        elif r==4 and rng.random()<.5:
            L=6;live=[0,1,3,4]
        elif r<=3:
            L=max(3,r)+rng.randrange(1,4)
            live=rng.sample(range(L),r)
        else:
            L=2*r+rng.randrange(3);live=list(range(0,2*r,2))
        rot=rng.randrange(L);live=[offset+(v+rot)%L for v in live]
        rng.shuffle(live);groups.append(live);lengths.append(L);offset+=L
    # Reserve a quotient cycle to ensure its connectedness and no bridges.
    k=len(groups)
    edges=[(groups[i][0],groups[(i+1)%k][1]) for i in range(k)]
    if k==1:
        edges=[]
        rest=groups[0][:]
    else:
        rest=[v for g in groups for v in g[2:]]
    rng.shuffle(rest)
    cyc_edges=set()
    offset=0
    for L in lengths:
        cyc_edges.update(tuple(sorted((offset+j,offset+(j+1)%L))) for j in range(L))
        offset+=L
    assert len(rest)%2==0
    for _ in range(200):
        rng.shuffle(rest)
        more=list(zip(rest[::2],rest[1::2]))
        if all(tuple(sorted(e)) not in cyc_edges for e in more):
            return WideBlock(lengths,edges+more,hard,rigid)
    raise ValueError("no sampled matching")

def main():
    rng=Random(712151427);stats=Counter();library=[]
    # Strict-extension central forced 12-cycle and rigid 9-cycle.
    explicit=[
        WideBlock((12,),((0,6),(2,8),(4,10))),
        WideBlock((9,),((1,3),(4,6),(7,0)),rigid=(0,)),
        WideBlock((12,5),((0,12),(2,13),(4,14),(6,15),(8,10)),hard=(1,)),
        WideBlock((10,10),tuple((2*j,10+2*j) for j in range(5))),
        # A truly tight B state: each of four pair nodes sends exactly
        # one red edge to the spaced degree-eight ordinary tile.
        WideBlock((16,5,5),((0,16),(2,18),(4,17),(6,19),
                            (8,21),(10,23),(12,22),(14,24)),hard=(1,2))
    ]
    for B in explicit:
        B.audit_wide(stats);library.append(B)
    for _ in range(250):
        degree=rng.choice(((6,4),(5,3,4),(6,4,4),(5,5),(6,2,3,3),(7,5,4),
                           (8,4,4),(6,6),(6,4,2),(5,5,2)))
        try:
            B=random_block(rng,degree,rng.choice(("B","C")))
        except ValueError:
            stats["rejected_split_or_matching"]+=1
            continue
        B.audit_wide(stats);library.append(B)
    assert stats["hard_E"]>0 and stats["tight_U"]>0 and stats["blue_constraints"]>0
    L=FullBlock((5,),((1,3),(2,4)));L.audit_full(Counter())
    n,s,k=tree_case(rng,[L],L,root=explicit[0])
    assert n==42 and s>=21 and k==7
    out=[(n,s,k)]
    for _ in range(35):
        out.append(tree_case(rng,library,L))
    print("PASS spaced/paired affine block audit",dict(sorted(stats.items())),flush=True)
    print("PASS arbitrary bridge trees",len(out),"vertices",sum(t[0] for t in out),
          "selected",sum(t[1] for t in out),"blocks",sum(t[2] for t in out),flush=True)
    print("Strict extension",out[0],flush=True)

if __name__=="__main__":
    main()
