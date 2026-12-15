#!/usr/bin/env python3
"""Independent exact regression for A2 radial hardness and A84 edge extension.
The reduction uses ordinary explicit unit graphs; no assumed distance formulas.
Synthetic Sidon codes keep exhaustive tests small. Production code tests use
w_t=(2*N*N+1)*t+t*t.
"""
from collections import deque
from array import array
from itertools import product, combinations
import argparse, random, time

class Graph:
    def __init__(self):
        self.adj=[]; self.edges=[]
    def vertex(self):
        n=len(self.adj); self.adj.append([]); return n
    def edge(self,a,b):
        assert a!=b
        self.adj[a].append(b);self.adj[b].append(a);self.edges.append((a,b))
    def path(self,a,b,L):
        assert L>=1
        p=[a]+[self.vertex() for _ in range(L-1)]+[b]
        for x,y in zip(p,p[1:]):self.edge(x,y)
        return p
    def hair(self,a,L):
        return self.path(a,self.vertex(),L)
    def bfs(self,s):
        ds=array('i',[-1])*len(self.adj);ds[s]=0; q=deque([s])
        while q:
            u=q.popleft();d=ds[u]+1
            for v in self.adj[u]:
                if ds[v]<0:ds[v]=d;q.append(v)
        assert min(ds)>=0
        return ds

class Instance:
    def __init__(self,colors,allowed,extended=True):
        self.colors=tuple(tuple(c) for c in colors);self.allowed=set(allowed)
        self.k=k=len(colors); self.extended=extended
        codes=sum(self.colors,());assert all(c>=2 for c in codes) and list(codes)==sorted(set(codes))
        ds=[b-a for a,b in combinations(codes,2)];assert len(ds)==len(set(ds))
        W=max(codes)+1;self.W=W
        T=W+2 if extended else 2
        U=T+W+1 if extended else W+3
        K=4*W+8 if extended else 2*W+4
        M=10*K;A=M-K;Hs=W+2
        g=self.g=Graph();O=g.vertex();self.O=O; fixed=[O]
        terminals=[(g.vertex(),g.vertex()) for _ in range(k+1)];self.terminals=terminals
        for pair in terminals:
            for t in pair:
                for _ in range(2):fixed.append(g.path(O,t,M)[A])
        self.sel=[]
        for i,(ai,bi) in enumerate(terminals):
            L=2*(W+(i==0));self.sel.append((g.path(ai,bi,L),g.path(ai,bi,L)))
        fixed.append(self.sel[0][0][1]);self.sign=[]
        for i in range(1,k+1):
            r=g.vertex();g.edge(O,r);fixed.append(r)
            ap=[O]+g.path(r,terminals[i][0],M-1)
            bp=[O]+g.path(r,terminals[i][1],M-1)
            bh=g.hair(bp[Hs],W)
            ah={h:g.hair(ap[h],1) for h in range(Hs+1,Hs+W)} if extended else {}
            self.sign.append((ap,bp,bh,ah,Hs))
        self.pair={}
        def pair(i,j,forbidden):
            r=g.vertex();g.edge(O,r);fixed.append(r)
            p=g.vertex();q=g.vertex()
            pp=[O]+g.path(r,p,T-1);qp=[O]+g.path(r,q,U-1)
            pa=pp[:-1]+g.path(p,terminals[i][0],M-T)
            pb=pp[:-1]+g.path(p,terminals[j][0],M-T)
            qa=qp[:-1]+g.path(q,terminals[i][1],M-U)
            qb=qp[:-1]+g.path(q,terminals[j][1],M-U)
            ph={d:g.hair(pa[T+d],W) for d in sorted(forbidden)}
            qh={h:g.hair(qp[h],1) for h in range(T+1,T+W+1)} if extended else {}
            self.pair[i,j]=(pa,pb,qa,qb,qp,ph,qh,T)
        for i,ci in enumerate(colors,1):pair(i,0,{W-w for w in range(1,W) if w not in ci})
        for i,j in combinations(range(1,k+1),2):
            pair(i,j,{v-u for u in colors[i-1] for v in colors[j-1] if (u,v) not in allowed})
        self.fixed=[]
        for r in fixed:
            f,l1,l2=(g.vertex() for _ in range(3));g.edge(r,f);g.edge(f,l1);g.edge(f,l2);self.fixed.append(l1)
        B=6+6*k+k*(k-1)//2
        assert len(self.fixed)==B
        assert len(g.edges)-len(g.adj)+1==2*k*k+8*k+4
        heights=g.bfs(O);assert all((heights[a]^heights[b])&1 for a,b in g.edges)
        self.fixed_dist=[g.bfs(s) for s in self.fixed]
        self.cache={}
    def expected(self,ws):
        return all(w in c for w,c in zip(ws,self.colors)) and all((u,v) in self.allowed for u,v in combinations(ws,2))
    def distances(self,ws,copies):
        ds=list(self.fixed_dist)
        for i,(w,copy) in enumerate(zip(ws,copies),1):
            z=self.W-w;assert 0<z<2*self.W
            key=(i,z,copy)
            if key not in self.cache:self.cache[key]=self.g.bfs(self.sel[i][copy][z])
            ds.append(self.cache[key])
        return ds
    def witness(self,ws):
        """For every invalid choice, return two claimed colliding edges.
        For the nonextended original, returns a pair of vertices instead.
        """
        W=self.W
        for i,w in enumerate(ws):
            ap,bp,bh,ah,Hs=self.sign[i]
            if w==0:
                return ((ap[2],ap[3]),(bp[2],bp[3])) if self.extended else (ap[2],bp[2])
            if w<0:
                u=-w;q=Hs+u
                return ((bh[u],bh[u+1]),tuple(ah[q])) if self.extended else (bh[u],ap[q])
        allw=(W,)+tuple(ws)
        for (i,j),(pa,pb,qa,qb,qp,ph,qh,T) in self.pair.items():
            wi,wj=allw[i],allw[j];d=wj-wi
            if d in ph:
                q=T+wj
                return ((ph[d][wi],ph[d][wi+1]),tuple(qh[q])) if self.extended else (ph[d][wi],qp[q])
        return None
    def check(self,ws,copies=None,full_invalid=False):
        copies=tuple(copies or [0]*self.k);exp=self.expected(ws);ds=self.distances(ws,copies)
        wit=self.witness(ws)
        assert (wit is None)==exp,(ws,wit,exp)
        if wit is not None:
            if self.extended:
                (a,b),(c,d)=wit
                assert {a,b}!={c,d} and b in self.g.adj[a] and d in self.g.adj[c]
                assert all(min(D[a],D[b])==min(D[c],D[d]) for D in ds),(ws,copies,wit)
                assert all(D[a]==D[c] and D[b]==D[d] for D in ds),(ws,copies,wit)
            else:
                a,b=wit;assert a!=b and all(D[a]==D[b] for D in ds)
            if not full_invalid:return exp,len(self.g.adj),len(self.g.edges)
        seen=set();okv=True
        for v in range(len(self.g.adj)):
            code=tuple(D[v] for D in ds)
            if code in seen:okv=False;break
            seen.add(code)
        assert okv==exp,("vertices",ws,copies,exp)
        if self.extended:
            seen=set();oke=True
            for a,b in self.g.edges:
                code=tuple(min(D[a],D[b]) for D in ds)
                if code in seen:oke=False;break
                seen.add(code)
            assert oke==exp,("edges",ws,copies,exp)
        return exp,len(self.g.adj),len(self.g.edges)

def production(sizes):
    N=sum(sizes);C=2*N*N+1;codes=[C*t+t*t for t in range(1,N+1)]
    out=[];off=0
    for n in sizes:out.append(codes[off:off+n]);off+=n
    return out

def run():
    p=argparse.ArgumentParser();p.add_argument('--production',action='store_true');p.add_argument('--original',action='store_true');args=p.parse_args()
    extended=not args.original;rng=random.Random(8402);n=good=bad=nv=ne=0;start=time.time()
    def check(I,ws,copies=None,full=False):
        nonlocal n,good,bad,nv,ne
        y,v,e=I.check(tuple(ws),copies,full);n+=1;good+=y;bad+=not y;nv+=v;ne+=e
    I=Instance([[2,5]],set(),extended)
    for w in range(1-I.W,I.W):
        for copy in (0,1):check(I,[w],[copy],True)
    print('one color all signed choices',n,flush=True)
    colors=[[2,3],[6,8]];pairs=list(product(*colors))
    for mask in range(1<<len(pairs)):
        I=Instance(colors,{e for j,e in enumerate(pairs) if mask>>j&1},extended)
        for ws in pairs:
            for copies in product((0,1),repeat=2):check(I,ws,copies,True)
        for _ in range(12):
            ws=[rng.randrange(1-I.W,I.W) for _ in colors]
            check(I,ws,[rng.randrange(2) for _ in colors])
    print('two colors all graphs, all valid selections + random invalid',n,flush=True)
    colors=[[2],[3,6],[8]]
    pairs=[(u,v) for i,j in combinations(range(3),2) for u in colors[i] for v in colors[j]]
    for mask in range(1<<len(pairs)):
        I=Instance(colors,{e for j,e in enumerate(pairs) if mask>>j&1},extended)
        for ws in product(*colors):check(I,ws,[rng.randrange(2) for _ in colors],True)
        for _ in range(4):check(I,[rng.randrange(1-I.W,I.W) for _ in colors],[rng.randrange(2) for _ in colors])
    print('three colors all graphs',n,flush=True)
    if args.production:
        for colors in (production([1,1]),production([1,2])):
            pairs=list(product(*colors));I=Instance(colors,pairs,extended)
            for ws in pairs:check(I,ws,[1,0],True)
            for ws in [(-1,colors[1][0]),(1,colors[1][0]),(0,colors[1][0])]:check(I,ws)
            I=Instance(colors,pairs[1:],extended);check(I,pairs[0],None,True)
        print('production integer codes',n,flush=True)
    print('PASS',dict(extended=extended,tests=n,yes=good,no=bad,aggregate_vertices=nv,aggregate_edges=ne,seconds=round(time.time()-start,2)),flush=True)

if __name__=='__main__':run()
