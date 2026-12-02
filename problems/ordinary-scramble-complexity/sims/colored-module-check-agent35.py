#!/usr/bin/env python3
"""Exact small-instance checks of cut-colored shared-module replacement.
Pure Python, no external dependencies. Bit sets represent vertex subsets.
"""
from itertools import combinations, product
from collections import defaultdict
import random
import argparse
import time


def bits(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x^=b


def submasks(x):
    s=x
    while True:
        yield s
        if not s: break
        s=(s-1)&x


class Graph:
    def __init__(self,n,edges):
        self.n=n; self.all=(1<<n)-1
        self.edges=tuple(edges)
        self.adj=[0]*n
        for u,v,w in edges:
            assert u!=v and w>=0
            self.adj[u]|=1<<v; self.adj[v]|=1<<u

    def comps(self,x):
        while x:
            c=0; todo=x&-x
            while todo:
                b=todo&-todo; todo^=b
                if c&b: continue
                c|=b; todo|=self.adj[b.bit_length()-1]&x&~c
            yield c
            x^=c

    def cap(self,x):
        return sum(w for u,v,w in self.edges if ((x>>u)^(x>>v))&1)

    def delsets(self,h,avail=None):
        if avail is None: avail=self.all
        pool=list(bits(avail))
        for j in range(min(h,len(pool)+1)):
            for choice in combinations(pool,j):
                yield sum(1<<v for v in choice)


# A module has local terminal labels 0,...,p-1, and all later vertices interior.
class Module:
    def __init__(self,p,n,edges):
        self.p=p;self.g=Graph(n,edges); self.T=(1<<p)-1; self.U=self.g.all^self.T
        assert all(w>0 and (u>=p or v>=p) for u,v,w in edges)
        assert all(c&self.T for c in self.g.comps(self.g.all))

    def trace(self,S,H,C):
        """Partition of S, with interior flags and color masks in a color restriction.
        C is the allowed vertex set (all, left, or right)."""
        if S&~C:return None
        avail=(S|(self.U&~H))&C
        return tuple(sorted((c&S, bool(c&self.U), c) for c in self.g.comps(avail) if c&S))

    def ctype(self,H,X):
        data=[]
        for S in range(self.T+1):
            for C in (self.g.all,X,self.g.all^X):
                t=self.trace(S,H,C)
                if t is None:data.append(None);continue
                data.append(tuple((block,interior,(1 if c&X else 0)|(2 if c&~X else 0))
                                  for block,interior,c in t))
        return tuple(data)

    def colorsig(self,X,h):
        vals=[set() for _ in range(h)]
        for H in self.g.delsets(h,self.U):
            vals[H.bit_count()].add(self.ctype(H,X))
        return tuple(frozenset(v) for v in vals)

    def colored(self,h,r):
        d=defaultdict(set)
        for X in range(self.g.all+1):
            c=self.g.cap(X)
            if c<r:d[(X&self.T,c)].add(self.colorsig(X,h))
        return tuple(sorted((k,frozenset(v)) for k,v in d.items()))

    def unary(self,h,r):
        cuts=[(X,self.g.cap(X)) for X in range(self.g.all+1)]
        mu=tuple(min([r]+[c for X,c in cuts if X&self.T==Q]) for Q in range(self.T+1))
        vals=[set() for _ in range(h)]
        for H in self.g.delsets(h,self.U):
            typ=[]
            for S in range(self.T+1):
                tr=self.trace(S,H,self.g.all); trace=0
                for b,i,c in tr:trace|=c
                one=tuple(min([r]+[c for X,c in cuts if X&self.T==Q and not trace&~X])
                          for Q in range(self.T+1))
                typ.append((tuple((b,i) for b,i,c in tr),one))
            vals[H.bit_count()].add(tuple(typ))
        return mu,tuple(frozenset(v) for v in vals)

    def profile(self,h,r):
        return self.unary(h,r),self.colored(h,r)


class Context:
    def __init__(self,a,aedges,roots,mods,labels,marked_vertices=0,marked_edges=()):
        self.a=a;self.A=(1<<a)-1;self.Ag=Graph(a,aedges);self.R=roots
        self.mods=mods;self.labels=labels;self.m=len(mods)
        self.marked_vertices=marked_vertices; self.marked_edges=marked_edges
        # No marks means unrestricted R-direction. Otherwise additionally require a marked vertex or edge.
        edges=list(aedges); off=a; self.maps=[];self.Us=[]
        for W,T in zip(mods,labels):
            assert len(T)==W.p and len(set(T))==W.p and all(0<=t<a for t in T)
            mp=list(T)+list(range(off,off+W.g.n-W.p));off+=W.g.n-W.p
            self.maps.append(mp);self.Us.append(sum(1<<mp[u] for u in bits(W.U)))
            edges.extend((mp[u],mp[v],w) for u,v,w in W.g.edges)
        self.g=Graph(off,edges)

    def mask_down(self,x,i):return sum(1<<u for u,v in enumerate(self.maps[i]) if x>>v&1)
    def mask_up(self,x,i):return sum(1<<self.maps[i][u] for u in bits(x))
    def eligible(self,Z):
        return bool(Z&self.R) and (not (self.marked_vertices or self.marked_edges)
            or bool(Z&self.marked_vertices) or any(Z>>u&1 and Z>>v&1 for u,v in self.marked_edges))
    def touch(self,E):return sum(1<<i for i,U in enumerate(self.Us) if U&E)

    def cheap(self,r):
        # left shores contain vertex zero, including full. Empty/full are unnecessary for oracle.
        return [X for X in range(1,self.g.all,2) if self.g.cap(X)<r]

    def scramble(self,h,r):
        if self.R.bit_count()<h:return False
        cuts=self.cheap(r)
        def req(E):
            one=zero=0
            for i,X in enumerate(cuts):
                if not E&~X:one|=1<<i
                elif not E&X:zero|=1<<i
            return one,zero
        clauses=set()
        for D in self.g.delsets(h):
            opts=frozenset(req(E) for E in self.g.comps(self.g.all^D) if self.eligible(E&self.A))
            if not opts:return False
            if (0,0) not in opts:clauses.add(opts)
        clauses=tuple(clauses); seen=set()
        def dfs(one,zero):
            while True:
                start=(one,zero)
                if start in seen:return False
                best=None
                for clause in clauses:
                    if any(not (p&~one or n&~zero) for p,n in clause):continue
                    opts=[(p,n) for p,n in clause if not (p&zero or n&one)]
                    if not opts:seen.add(start);return False
                    if len(opts)==1:
                        p,n=opts[0];one|=p;zero|=n
                        continue
                    if best is None or len(opts)<len(best):best=opts
                if (one,zero)==start:break
            if best is None:return True
            if any(dfs(one|p,zero|n) for p,n in best):return True
            seen.add((one,zero));return False
        return dfs(0,0)

    def candidate_direct(self,X,L,R,D):
        """Independent enumeration of connected sets avoiding D."""
        for E in submasks(self.g.all^D):
            if not self.eligible(E&self.A):continue
            P=self.touch(E)
            if not (E&X and E&~X or (not E&~X and P in L) or (not E&X and P in R)):continue
            if next(self.g.comps(E),0)==E:return True
        return False

    def candidate_types(self,B,types,D_A,L,R,only=None):
        """Check existence using only finite colored per-deletion tuples and A."""
        for Z in submasks(self.A^D_A):
            if not self.eligible(Z):continue
            for P in range(1<<self.m):
                # 0=unrestricted (crossing required), 1=left, 2=right
                gammas=[0] if only in (None,0) else []
                if only in (None,1) and P in L and not Z&~B:gammas.append(1)
                if only in (None,2) and P in R and not Z&B:gammas.append(2)
                for gamma in gammas:
                    adj=self.Ag.adj.copy()
                    mask=(1 if Z&B else 0)|(2 if Z&~B else 0)
                    valid=True
                    for i,W in enumerate(self.mods):
                        if not P>>i&1:continue
                        S=self.mask_down(Z,i)&W.T
                        typ=types[i][3*S+gamma]
                        if typ is None or not any(interior for _,interior,_ in typ):
                            valid=False;break
                        for block,interior,colors in typ:
                            block=self.mask_up(block,i)
                            mask|=colors
                            for v in bits(block):adj[v]|=block^(1<<v)
                    if not valid or (gamma==0 and mask!=3):continue
                    seen=0;todo=Z&-Z
                    while todo:
                        b=todo&-todo;todo^=b
                        if seen&b:continue
                        seen|=b;todo|=adj[b.bit_length()-1]&Z&~seen
                    if seen==Z:return True
        return False

    def criterion_direct(self,h,r,pairs,full_check=False):
        # Direct, independent enumeration of eligible connected eggs.
        eligible=[]
        for E in range(1,self.g.all+1):
            if self.eligible(E&self.A) and next(self.g.comps(E))==E:
                eligible.append((E,self.touch(E)))
        deletions=list(self.g.delsets(h)); ok=True; queries=0
        for X in self.cheap(r):
            for L,R in pairs:
                if not any(not E&~X and P in L for E,P in eligible) or not any(not E&X and P in R for E,P in eligible):continue
                F=[E for E,P in eligible if (E&X and E&~X) or (not E&~X and P in L) or (not E&X and P in R)]
                hit=any(all(E&D for E in F) for D in deletions)
                queries+=1
                if not hit:ok=False
                if not full_check and not ok:return False,queries
        return ok,queries

    def criterion_types(self,h,r,pairs,full_check=False,profiles=None):
        if profiles is None:profiles=[dict(W.colored(h,r)) for W in self.mods]
        ok=True;queries=0
        for B in range(1,self.A+1,2):
            cA=self.Ag.cap(B)
            if cA>=r:continue
            opts=[]
            for i,W in enumerate(self.mods):
                Q=self.mask_down(B,i)&W.T
                opts.append([(c,t) for (q,c),types in profiles[i].items() if q==Q for t in types])
            for selection in product(*opts):
                if cA+sum(c for c,_ in selection)>=r:continue
                sigs=[t for _,t in selection]
                for L,R in pairs:
                    zero_types=[next(iter(t[0])) for t in sigs]
                    if not self.candidate_types(B,zero_types,0,L,R,only=1) or not self.candidate_types(B,zero_types,0,L,R,only=2):continue
                    # exact existence of a hitting set of cardinality < h
                    hit=False
                    for DA in self.Ag.delsets(h):
                        for js in product(range(h),repeat=self.m):
                            if DA.bit_count()+sum(js)>=h:continue
                            for types in product(*(sigs[i][j] for i,j in enumerate(js))):
                                if not self.candidate_types(B,types,DA,L,R):
                                    hit=True;break
                            if hit:break
                        if hit:break
                    queries+=1
                    if not hit:ok=False
                    if not full_check and not ok:return False,queries
        return ok,queries


def maximal_pairs(m):
    nonempty=list(range(1,1<<m));out=set()
    for mask in range(1,1<<len(nonempty)):
        L=frozenset(nonempty[i] for i in bits(mask))
        R=frozenset(Q for Q in nonempty if all(P&Q for P in L))
        if not R:continue
        L=frozenset(P for P in nonempty if all(P&Q for Q in R))
        out.add((L,R))
    return sorted(out,key=lambda pair:(sorted(pair[0]),sorted(pair[1])))


def rand_module(rng,p,u):
    while True:
        edges=[(i,j,rng.choice([1,1,1,1,2])) for j in range(p,p+u) for i in range(j) if rng.random()<0.5]
        g=Graph(p+u,edges)
        if all(c&((1<<p)-1) for c in g.comps(g.all)):return Module(p,p+u,edges)


def random_context(rng,m):
    a=rng.choice([3,4]); mods=[];labels=[]
    for _ in range(m):
        p=rng.choice([2,3]);u=rng.choice([1,2]); mods.append(rand_module(rng,p,u));labels.append(rng.sample(range(a),p))
    edges=[(i,j,rng.choice([0,0,1,1,2])) for i,j in combinations(range(a),2) if rng.random()<0.4]
    R=(1<<a)-1
    if rng.random()<0.25:R^=1<<rng.randrange(a)
    mv=0;me=[]
    if rng.random()<0.25:
        mv=1<<rng.randrange(a); me=[(i,j) for i,j,w in edges if rng.random()<0.35]
    return Context(a,edges,R,mods,labels,mv,me)


def pendants(p,h,k,nextra):
    # p=2, fixed unit two-terminal path, and >=h heavy pendant vertices at terminal 0.
    edges=[(0,p,1),(p,1,1)]+[(0,v,k) for v in range(p+1,p+1+h+nextra)]
    return Module(p,p+1+h+nextra,edges)


def run(seed,trials):
    rng=random.Random(seed); start=time.monotonic()
    counts=defaultdict(int)
    pp={m:maximal_pairs(m) for m in (1,2,3)}
    for trial in range(trials):
        m=rng.choice([1,1,2,2,3]); h=rng.choice([2,3,4]);r=h if rng.random()<0.8 else rng.randint(1,h)
        C=random_context(rng,m)
        if C.g.n>10:continue
        direct,nq=C.criterion_direct(h,r,pp[m]); typ,nqt=C.criterion_types(h,r,pp[m])
        assert direct==typ,(trial,m,h,r,direct,typ)
        counts['random criteria']+=1;counts['direct cut/family queries']+=nq;counts['type cut/family queries']+=nqt
        counts['qualified']+=direct;counts['modules tested']+=m
        # independent local traces vs full connected-set enumeration, with arbitrary deletions
        for _ in range(5):
            X=rng.randrange(1<<C.g.n);D=sum(1<<v for v in rng.sample(range(C.g.n),rng.randrange(h)))
            L,R=rng.choice(pp[m]);types=[W.ctype(C.mask_down(D,i)&W.U,C.mask_down(X,i)) for i,W in enumerate(C.mods)]
            v1=C.candidate_direct(X,L,R,D);v2=C.candidate_types(X&C.A,types,D&C.A,L,R)
            assert v1==v2,(trial,X,D,L,R,v1,v2)
            counts['exact individual deletion comparisons']+=1
    for h in (2,3,4):
        for r in range(1,h+1):
            W=pendants(2,h,r,0);V=pendants(2,h,r,1)
            assert W.profile(h,r)==V.profile(h,r),(h,r)
            counts['strict size equal-profile pairs']+=1
            for z in range(20):
                a=3 if h<=3 else 4
                A=[(i,j,rng.choice([0,1,2,3])) for i,j in combinations(range(a),2) if rng.random()<0.65]
                R=(1<<a)-1; labels=[rng.sample(range(a),2)]
                C=Context(a,A,R,[W],labels);E=Context(a,A,R,[V],labels)
                ok,_=C.criterion_types(h,r,pp[1]);ok2,_=E.criterion_types(h,r,pp[1]);assert ok==ok2
                counts['replacement criteria']+=1
                if ok:
                    x=C.scramble(h,r);y=E.scramble(h,r)
                    assert x==y,(h,r,z,x,y)
                    counts['exact replacement decisions']+=1;counts['replacement YES']+=x
    # Simultaneous two-module swaps, h=2, both changed at once.
    for r in (1,2):
        W=pendants(2,2,r,0);V=pendants(2,2,r,1)
        for z in range(20):
            A=[(i,j,rng.choice([0,1,2])) for i,j in combinations(range(3),2) if rng.random()<0.7]
            labels=[rng.sample(range(3),2) for _ in range(2)]
            C=Context(3,A,7,[W,W],labels);E=Context(3,A,7,[V,V],labels)
            ok,_=C.criterion_types(2,r,pp[2]);ok2,_=E.criterion_types(2,r,pp[2]);assert ok==ok2
            counts['simultaneous criteria']+=1
            if ok:
                x=C.scramble(2,r);y=E.scramble(2,r);assert x==y
                counts['simultaneous decisions']+=1;counts['simultaneous YES']+=x
    print('seed',seed,'trials',trials)
    for k,v in sorted(counts.items()):print(k+':',v)
    print('PASS; elapsed %.3fs'%(time.monotonic()-start))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--seed',type=int,default=35154);p.add_argument('--trials',type=int,default=1000)
    args=p.parse_args();run(args.seed,args.trials)
