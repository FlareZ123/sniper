#!/usr/bin/env python3
"""Literal finite diagnostic for Agent 7's long-factor bridge theorem."""
from itertools import combinations, permutations, product
from random import Random

def bits(mask):
    while mask:
        low = mask & -mask
        yield low.bit_length()-1
        mask ^= low

class Block:
    def __init__(self, lengths, matching):
        self.lengths = tuple(lengths)
        self.tiles = []
        self.tile_of = []
        for l in lengths:
            start = len(self.tile_of)
            self.tiles.append(tuple(range(start, start+l)))
            self.tile_of += [len(self.tiles)-1]*l
        self.n = len(self.tile_of)
        self.matching = tuple(tuple(e) for e in matching)
        self.m = len(matching)
        self.neigh = [0]*self.n
        self.edges = []
        for cyc in self.tiles:
            for a,b in zip(cyc, cyc[1:]+cyc[:1]):
                self.add(a,b)
        self.I = 0
        self.r = [0]*len(self.tiles)
        for a,b in matching:
            assert a!=b and not (self.I & ((1<<a)|(1<<b)))
            self.add(a,b)
            self.I |= (1<<a)|(1<<b)
            self.r[self.tile_of[a]] += 1
            self.r[self.tile_of[b]] += 1
        assert all(r in (0,2,3,4) for r in self.r)
        self.P = tuple(v for v in range(self.n) if not self.I>>v&1)
        self.safe = tuple(v for v in self.P if self.r[self.tile_of[v]]<=3)
        self.tilemask = [sum(1<<v for v in c) for c in self.tiles]
        # Verify the quotient really is connected and has no bridges.
        for omit in [-1]+list(range(self.m)):
            adj=[[] for _ in self.tiles]
            for i,(a,b) in enumerate(self.matching):
                if i==omit: continue
                x,y=self.tile_of[a],self.tile_of[b]
                adj[x].append(y); adj[y].append(x)
            seen={0}; stack=[0]
            while stack:
                for w in adj[stack.pop()]:
                    if w not in seen:
                        seen.add(w); stack.append(w)
            assert len(seen)==len(self.tiles), (lengths, matching, omit)

    def add(self,a,b):
        assert a!=b and not self.neigh[a]>>b&1
        self.neigh[a] |= 1<<b; self.neigh[b] |= 1<<a
        self.edges.append((a,b))

    def valid(self,S):
        return all((self.neigh[v]&S).bit_count()==2 for v in bits(S))

    def arcs(self,t,a,b):
        cyc=self.tiles[t]; i=cyc.index(a); j=cyc.index(b)
        if (j-i)%len(cyc) in (1,len(cyc)-1):
            return ((1<<a)|(1<<b),)
        paths=[]
        for d in (1,-1):
            k=i; mask=1<<a
            while k!=j:
                k=(k+d)%len(cyc); mask|=1<<cyc[k]
            if ((mask & self.I)&~((1<<a)|(1<<b))).bit_count()<=1:
                paths.append(mask)
        assert paths
        return tuple(paths)

    def all_active(self):
        for state in range(1<<self.m):
            A=0
            for i,(a,b) in enumerate(self.matching):
                if state>>i&1: A|=(1<<a)|(1<<b)
            counts=[(A&t).bit_count() for t in self.tilemask]
            if all(c in (0,2) and (r!=4 or c==2) for c,r in zip(counts,self.r)):
                yield A,counts

    def audit(self):
        bestR=(-1,0); bestE={p:(-1,0) for p in self.safe}
        bestU=dict(bestE); states=0; lifts=0; force=0
        for A,counts in self.all_active():
            states+=1
            rows=[]
            for t,c in enumerate(counts):
                if c==0: rows.append((0,))
                else:
                    a,b=bits(A&self.tilemask[t])
                    rows.append(self.arcs(t,a,b))
            choices=[]
            for arcs in product(*rows):
                S=0
                for s in arcs: S|=s
                if self.valid(S):
                    choices.append(S)
            assert choices, ("no lift",self.lengths,self.matching,A)
            lifts+=len(choices)
            for p in self.safe:
                assert any(not S>>p&1 for S in choices), ("exclude",self.lengths,self.matching,A,p)
                t=self.tile_of[p]
                if counts[t]==2 and any(s>>p&1 for s in rows[t]):
                    assert any(S>>p&1 for S in choices), ("force",self.lengths,self.matching,A,p)
                    force+=1
            # Search actual literal sets: additionally try every inactive whole
            # tile, rather than assuming it is induced or conflict-free.
            cand=set(choices)
            for S in choices:
                for t,c in enumerate(counts):
                    if c==0 and self.valid(S|self.tilemask[t]):
                        cand.add(S|self.tilemask[t])
            for S in cand:
                w=(S&self.I).bit_count()
                bestR=max(bestR,(w,S))
                for p in self.safe:
                    has=S>>p&1
                    if not has: bestE[p]=max(bestE[p],(w,S))
                    bestU[p]=max(bestU[p],(w+has,S))
        assert states and bestR[0]>=self.m, ("R", self.lengths,self.matching,bestR)
        assert all(bestE[p][0]>=self.m for p in self.safe), ("E",self.lengths,self.matching,bestE)
        assert all(bestU[p][0]>=self.m+1 for p in self.safe), ("U",self.lengths,self.matching,bestU)
        self.R=bestR[1]; self.E={p:v[1] for p,v in bestE.items()}
        self.U={p:v[1] for p,v in bestU.items()}
        return states,lifts,force

def chords(c):
    return [e for e in combinations(c,2) if (e[1]-e[0]) not in (1,len(c)-1)]

def exact_blocks():
    for l in range(3,13):
        yield Block((l,),())
        ch=chords(tuple(range(l)))
        for e in ch: yield Block((l,),(e,))
        for e,f in combinations(ch,2):
            if len(set(e+f))==4: yield Block((l,),(e,f))
    for l in range(3,6):
        for k in range(l,6):
            a=tuple(range(l)); b=tuple(range(l,l+k))
            for c in range(2,min(l,k,4)+1):
                for left in combinations(a,c):
                    for right in combinations(b,c):
                        for perm in permutations(right):
                            cross=tuple(zip(left,perm))
                            if c==2:
                                aa=[()]+[(e,) for e in chords(a) if not set(e)&set(left)]
                                bb=[()]+[(e,) for e in chords(b) if not set(e)&set(right)]
                            else: aa=bb=[()]
                            for x,y in product(aa,bb):
                                yield Block((l,k),cross+x+y)

def random_block(rng):
    k=rng.randint(2,6)
    lengths=[rng.randint(3,14) for _ in range(k)]
    tiles=[]; start=0
    for l in lengths:
        tiles.append(list(range(start,start+l)));start+=l
    for t in tiles: rng.shuffle(t)
    # A cycle in the quotient, including the two parallel edges for k=2.
    edges=[(tiles[i][0],tiles[(i+1)%k][1]) for i in range(k)]
    available=[(i,v) for i,t in enumerate(tiles) for v in t[2:]]
    rng.shuffle(available)
    r=[2]*k
    for _ in range(rng.randint(0,k+2)):
        possible=[(x,y) for x,y in combinations(available,2)
                  if r[x[0]]+(2 if x[0]==y[0] else 1)<=4
                  and r[y[0]]+(2 if x[0]==y[0] else 1)<=4
                  and (x[0]!=y[0] or abs(x[1]-y[1]) not in (1,lengths[x[0]]-1))]
        if not possible: break
        x,y=rng.choice(possible)
        edges.append((x[1],y[1]));r[x[0]]+=1;r[y[0]]+=1
        available.remove(x);available.remove(y)
    return Block(lengths,edges)

def leaf():
    # Triangle and square, square chord; unique safe boundary vertex 2.
    return Block((3,4),((0,3),(1,5),(4,6)))

def tree_case(rng, library, leaf_block, root=None):
    if root is None: root=rng.choice(library)
    # Build full cubic graph by attaching a child at every unused port.
    nodes=[]; edges=[]; order=0
    def add(B,parent=None,depth=0):
        nonlocal order
        offset=order; order+=B.n
        idx=len(nodes); nodes.append((B,offset,parent,[]))
        edges.extend((a+offset,b+offset) for a,b in B.edges)
        for p in B.P:
            if p==parent: continue
            C=rng.choice(library) if depth<2 and rng.random()<0.3 else leaf_block
            q=rng.choice(C.safe)
            ci=add(C,q,depth+1)
            co=nodes[ci][1]
            edges.append((p+offset,q+co))
            nodes[idx][3].append((p,ci))
        return idx
    add(root)
    adj=[0]*order
    for a,b in edges:
        assert not adj[a]>>b&1
        adj[a]|=1<<b;adj[b]|=1<<a
    assert all(x.bit_count()==3 for x in adj)
    def choose(i,mode):
        B,off,p,children=nodes[i]
        S=B.R if mode=="R" else (B.E[p] if mode=="E" else B.U[p])
        if mode=="E": assert not S>>p&1
        X=S<<off
        for q,j in children:
            X|=choose(j,"E" if S>>q&1 else "U")
        return X
    X=choose(0,"R")
    assert X.bit_count()*2>=order
    assert all((adj[v]&X).bit_count()==2 for v in bits(X))
    return order,X.bit_count(),len(nodes)

def main():
    rng=Random(71215)
    tot=[0,0,0]; blocks=0; unsafe=0; long=0; library=[]
    for B in exact_blocks():
        out=B.audit()
        tot=[x+y for x,y in zip(tot,out)];blocks+=1
        unsafe+=len(B.P)-len(B.safe);long+=sum(l>=5 for l in B.lengths)
        if B.safe and rng.random()<0.02: library.append(B)
    for _ in range(400):
        B=random_block(rng);out=B.audit()
        tot=[x+y for x,y in zip(tot,out)];blocks+=1
        unsafe+=len(B.P)-len(B.safe);long+=sum(l>=5 for l in B.lengths)
        if B.safe: library.append(B)
    L=leaf(); L.audit()
    trees=0; vertices=0; selected=0; subblocks=0
    for _ in range(120):
        n,s,b=tree_case(rng,library,L)
        trees+=1;vertices+=n;selected+=s;subblocks+=b
    # The strict-extension family: central long cycle, all bridges.
    for l in range(5,31):
        B=Block((l,),());B.audit()
        n,s,b=tree_case(rng,[L],L,root=B)
        assert n==8*l
        trees+=1;vertices+=n;selected+=s;subblocks+=b
    print("PASS exact/random blocks",blocks,"active states",tot[0],
          "literal lifts",tot[1],"safe forced-arc checks",tot[2],
          "unsafe boundary ports",unsafe,"long tiles",long,flush=True)
    print("PASS complete cubic bridge trees",trees,"vertices",vertices,
          "selected",selected,"blocks",subblocks,flush=True)

if __name__=="__main__":
    main()
