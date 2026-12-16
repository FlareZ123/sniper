#!/usr/bin/env python3
"""Independent compact cubic Wang encoding: factorial matching codes and local oracle.
Requires networkx for an 18-vertex graph isomorphism check. Every read in the
local tester goes through Oracle.neighbors, including short-cycle detection.
A rejection transcript is a connected saturated induced forbidden witness.
"""
from collections import deque
from dataclasses import dataclass
from math import factorial, log, exp
import networkx as nx

H_EDGES = [(0,8),(0,3),(0,9),(1,3),(1,9),(1,7),(2,4),(2,13),(2,12),(4,9),(4,5),(5,14),(5,8),(6,10),(6,16),(6,15),(7,12),(7,8),(10,11),(10,17),(11,14),(11,15),(12,13),(13,15),(14,16),(16,17)]
H = nx.Graph(H_EDGES)
TERMINALS = (3,17)
D = ((4653,2772),(1876,1876))
OPP = (2,3,0,1)


def k_for(s):
    assert s >= 1
    k = 0
    while factorial(k) < s:
        k += 1
    return k


def perm_unrank(k, t):
    assert 0 <= t < factorial(k)
    a = list(range(k)); p = []
    for r in range(k-1, -1, -1):
        i,t = divmod(t,factorial(r)); p.append(a.pop(i))
    return tuple(p)


def perm_rank(p):
    a = list(range(len(p))); t = 0
    for i,x in enumerate(p):
        j = a.index(x); a.pop(j)
        t += j * factorial(len(p)-1-i)
    return t


def matmul(a,b):
    return tuple(tuple(sum(a[i][l]*b[l][j] for l in range(2)) for j in range(2)) for i in range(2))


def tracepower(n):
    a=((1,0),(0,1)); d=D
    while n:
        if n&1: a=matmul(a,d)
        d=matmul(d,d); n//=2
    return a[0][0]+a[1][1]


def internal_pairs(k, t):
    """Port indices around N,E,S,W = 0,1,4,9; None denotes defect."""
    q=2*k+16+2*(t is None)
    pairs=[(2,3),(5,6),(7,8)]
    if t is None:
        pairs.extend((j,j+1) for j in range(10,q,2))
    else:
        pairs.extend((10+2*i,11+2*j) for i,j in enumerate(perm_unrank(k,t)))
        pairs.extend((j,j+1) for j in range(10+2*k,q,2))
    assert len(pairs)==(q-4)//2
    assert {v for a in pairs for v in a}==set(range(q))-{0,1,4,9}
    assert all((u-v)%2 for u,v in pairs)
    return pairs


class Reject(Exception): pass
class Incomplete(Exception): pass


class Oracle:
    def __init__(self,g,root):
        self.g=g; self.discovered={root}; self.cache={}; self.query_count=0
    def neighbors(self,v):
        if v not in self.discovered:
            raise AssertionError('nonlocal query')
        if v not in self.cache:
            a=tuple(sorted(self.g[v]))
            if len(a)!=3:
                raise Incomplete('cannot query an unsaturated vertex')
            self.cache[v]=a; self.query_count+=1; self.discovered.update(a)
        return self.cache[v]
    def witness(self):
        p=self.g.subgraph(self.discovered).copy()
        assert nx.is_connected(p)
        assert all(p.degree(v)==3 for v in self.cache)
        assert len(p)<=2*self.query_count+2
        return p


@dataclass(frozen=True)
class Module:
    vertices: frozenset
    directions: tuple
    targets: tuple
    tile: int | None


class Tester:
    def __init__(self,oracle,tiles):
        self.o=oracle; self.tiles=tiles; self.k=k_for(len(tiles)); self.q0=2*self.k+16; self.q1=self.q0+2
        self.s_cache={}; self.h_cache={}; self.m_cache={}
    def short(self,v):
        if v in self.s_cache: return self.s_cache[v]
        # Every vertex of a <=5-cycle through v is at distance <=2.
        first=self.o.neighbors(v)
        ball={v,*first}
        for u in first: ball.update(self.o.neighbors(u))
        for u in sorted(ball): self.o.neighbors(u)
        def dfs(path):
            u=path[-1]
            for w in self.o.cache[u]:
                if w not in ball: continue
                if w==v and len(path)>=3: return True
                if w not in path and len(path)<5 and dfs(path+[w]): return True
            return False
        self.s_cache[v]=dfs([v])
        return self.s_cache[v]
    def h(self,v):
        if v in self.h_cache: return self.h_cache[v]
        if not self.short(v): raise Reject('connector root outside S')
        comp={v}; todo=deque([v]); ext=[]
        while todo:
            u=todo.popleft()
            for w in self.o.neighbors(u):
                if self.short(w):
                    if w not in comp:
                        comp.add(w); todo.append(w)
                        if len(comp)>18: raise Reject('oversized S component')
                else: ext.append((u,w))
        if len(comp)!=18: raise Reject('wrong S component size')
        sub=nx.Graph();sub.add_nodes_from(comp)
        sub.add_edges_from((u,w) for u in comp for w in self.o.cache[u] if w in comp)
        mapping=next(nx.algorithms.isomorphism.GraphMatcher(sub,H).isomorphisms_iter(),None)
        if mapping is None: raise Reject('not H')
        e={mapping[u]:w for u,w in ext}
        if len(ext)!=2 or set(e)!=set(TERMINALS) or e[3]==e[17]: raise Reject('bad terminal attachments')
        ans=(e[3],e[17]); self.h_cache.update((u,ans) for u in comp)
        return ans
    def module(self,v):
        if v in self.m_cache: return self.m_cache[v]
        if self.short(v): raise Reject('module root in S')
        comp={v}; todo=deque([v]); same={}; link={}
        while todo:
            u=todo.popleft(); adj=self.o.neighbors(u)
            a=tuple(w for w in adj if not self.short(w)); b=tuple(w for w in adj if self.short(w))
            if len(a)!=2 or len(b)!=1: raise Reject('not two port neighbors')
            same[u]=a; link[u]=b[0]
            for w in a:
                if w not in comp:
                    comp.add(w);todo.append(w)
                    if len(comp)>self.q1: raise Reject('oversized port cycle')
        q=len(comp)
        if q not in (self.q0,self.q1): raise Reject('wrong cycle length')
        partner={};role={}
        for u in comp:
            a,b=self.h(link[u])
            if u==a: partner[u]=b;role[u]=0
            elif u==b: partner[u]=a;role[u]=1
            else: raise Reject('connector not attached to port')
        if any(role[u]==role[w] for u in comp for w in same[u]): raise Reject('nonalternating terminal roles')
        external={u for u in comp if partner[u] not in comp}
        if len(external)!=4: raise Reject('not four external ports')
        def walk(a,b):
            seq=[a]; old=a;cur=b
            while cur!=a:
                if cur in seq or len(seq)>=q: raise Reject('not a simple cycle')
                seq.append(cur); x,y=same[cur]; nxt=y if x==old else x
                old,cur=cur,nxt
            if len(seq)!=q: raise Reject('disconnected cycle walk')
            return seq
        candidates=[]
        for a in sorted(external):
            for b in same[a]:
                seq=walk(a,b)
                if {seq[j] for j in (0,1,4,9)}==external: candidates.append(seq)
        if len(candidates)!=1: raise Reject('wrong intrinsic gap pattern')
        seq=candidates[0]; index={u:i for i,u in enumerate(seq)}
        if q==self.q1: t=None
        else:
            p=[]
            for i in range(self.k):
                j=index.get(partner[seq[10+2*i]],-1)-11
                if j<0 or j%2 or j//2>=self.k: raise Reject('not an alternating matching code')
                p.append(j//2)
            if set(p)!=set(range(self.k)): raise Reject('code not a permutation')
            t=perm_rank(p)
            if t>=len(self.tiles): raise Reject('unused type code')
        for a,b in internal_pairs(self.k,t):
            if partner[seq[a]]!=seq[b] or partner[seq[b]]!=seq[a]: raise Reject('wrong internal matching')
        directions=tuple(seq[i] for i in (0,1,4,9)); targets=tuple(partner[u] for u in directions)
        m=Module(frozenset(comp),directions,targets,t); self.m_cache.update((u,m) for u in comp)
        return m
    def test(self,v):
        if self.short(v): self.h(v); return
        m=self.module(v); nbr=[]
        for d,p in enumerate(m.targets):
            n=self.module(p); nbr.append(n)
            if n.vertices==m.vertices or n.directions[OPP[d]]!=p or n.targets[OPP[d]]!=m.directions[d]: raise Reject('nonreciprocal direction')
            if m.tile is not None and n.tile is not None and self.tiles[m.tile][d]!=self.tiles[n.tile][OPP[d]]: raise Reject('color mismatch')
        ne=self.module(nbr[1].targets[0]); en=self.module(nbr[0].targets[1])
        if ne.vertices!=en.vertices: raise Reject('noncommuting direction permutations')


def torus(tiles,grid):
    """Even square torus, module phases alternate. Return graph, construction port map."""
    n=len(grid); assert n>=4 and n%2==0 and all(len(row)==n for row in grid)
    k=k_for(len(tiles)); g=nx.Graph(); ports={}; nextid=0; ends=[]
    for i in range(n):
        for j in range(n):
            t=grid[i][j]; q=2*k+16+2*(t is None)
            a=tuple(range(nextid,nextid+q));nextid+=q;ports[i,j]=a
            nx.add_cycle(g,a)
            for x,y in internal_pairs(k,t): ends.append((a[x],a[y],(i+j+x)%2,(i+j+y)%2))
    for i in range(n):
        for j in range(n):
            a=ports[i,j]; nbor=ports[(i+1)%n,j]; ebor=ports[i,(j+1)%n]
            ends.append((a[0],nbor[4],(i+j)%2,(i+1+j+4)%2))
            ends.append((a[1],ebor[9],(i+j+1)%2,(i+j+1+9)%2))
    for u,v,ru,rv in ends:
        assert ru!=rv
        g.add_edges_from((nextid+a,nextid+b) for a,b in H_EDGES)
        g.add_edge(u,nextid+TERMINALS[ru]);g.add_edge(v,nextid+TERMINALS[rv]);nextid+=18
    assert len(g)==10*sum(map(len,ports.values()))
    assert nx.is_connected(g) and all(d==3 for _,d in g.degree())
    return g,ports


def verify(g,tiles,roots):
    largest=0
    for v in roots:
        o=Oracle(g,v); t=Tester(o,tiles);t.test(v)
        p=o.witness();largest=max(largest,o.query_count)
        assert o.query_count<=5000*(t.q1+1)
    return largest


def check_rejection(g,tiles,v):
    o=Oracle(g,v);t=Tester(o,tiles)
    try: t.test(v)
    except Reject as err:
        p=o.witness();q=Oracle(p,v)
        try: Tester(q,tiles).test(v)
        except Reject as e2:
            assert str(err)==str(e2)
            print('rejection:',err,'queries',o.query_count,'witness order',len(p))
            return
        raise AssertionError('induced witness failed to reproduce rejection')
    raise AssertionError('expected rejection')


def main():
    assert len(H)==18 and nx.shortest_path_length(H,*TERMINALS)==6
    assert not any(m[3]==17 for m in nx.algorithms.isomorphism.GraphMatcher(H,H).isomorphisms_iter())
    for k in range(8):
        for t in range(factorial(k)):
            p=perm_unrank(k,t);assert perm_rank(p)==t
            internal_pairs(k,t)
        internal_pairs(k,None)
    assert D[0][0]+D[1][1]==6529 and D[0][0]*D[1][1]-D[0][1]*D[1][0]==3528756
    for k in range(50):
        m=k+8; assert tracepower(m)**(m+1)>tracepower(m+1)**m
    for s in (1,11,101):
        # Equal colors allow arbitrary independent codes in this diagnostic.
        tiles=[(0,0,0,0)]*s;n=4
        grid=[[None if (i+j)%5==0 else (i*n+j)%s for j in range(n)] for i in range(n)]
        g,ports=torus(tiles,grid)
        # All module roots at varying starting positions, both terminal roles,
        # plus connector roots; relabel so numerical order no longer encodes type.
        import random
        lab=list(g); perm=lab[:]; random.Random(20261213+s).shuffle(perm); rel=dict(zip(lab,perm))
        rg=nx.relabel_nodes(g,rel)
        roots=[rel[a[j%len(a)]] for j,a in enumerate(ports.values())]
        roots.extend(rel[v] for v in lab if v not in {x for a in ports.values() for x in a} and v%251==0)
        maxq=verify(rg,tiles,roots)
        for (i,j),a in ports.items():
            o=Oracle(rg,rel[a[0]]); t=Tester(o,tiles); m=t.module(rel[a[0]])
            assert m.tile==grid[i][j] and m.directions==tuple(rel[a[h]] for h in (0,1,4,9))
        print('s',s,'k',k_for(s),'q0',2*k_for(s)+16,'vertices',len(g),'tested roots',len(roots),'max queried',maxq)
    # Build a legal 2-type code with 2!=2, then use an alphabet whose
    # directions disagree at a known all-good link.
    tiles=[(0,0,0,0),(1,1,1,1)]
    grid=[[0]*4 for _ in range(4)];grid[1][0]=1
    g,p=torus(tiles,grid)
    check_rejection(g,tiles,p[0,0][0])
    # Keep cubicity, but swap the two terminal attachments of one connector.
    g,p=torus([(0,0,0,0)],[[0]*4 for _ in range(4)])
    a=p[0,0][2];b=p[0,0][3]
    u=next(x for x in g[a] if x not in p[0,0]);v=next(x for x in g[b] if x not in p[0,0])
    g.remove_edges_from(((a,u),(b,v)));g.add_edges_from(((a,v),(b,u)))
    assert all(d==3 for _,d in g.degree())
    check_rejection(g,[(0,0,0,0)],p[0,0][0])
    # Unused permutation of k=4 (s=11) is rejected: construct under 24-type
    # alphabet then decode under 11, which has exactly the same q0 and q1.
    grid=[[0]*4 for _ in range(4)];grid[0][0]=23
    g,p=torus([(0,0,0,0)]*24,grid)
    check_rejection(g,[(0,0,0,0)]*11,p[0,0][0])
    # Noncommutation: rewire two N-S links between phase-compatible modules;
    # keep H and every module intact, all colors equal and reciprocal.
    tiles=[(0,0,0,0)];g,p=torus(tiles,[[0]*4 for _ in range(4)])
    a=p[0,0][0];b=p[0,2][0]
    aa=next(x for x in g[a] if x not in p[0,0]);bb=next(x for x in g[b] if x not in p[0,2])
    g.remove_edges_from(((a,aa),(b,bb)));g.add_edges_from(((a,bb),(b,aa)))
    assert all(d==3 for _,d in g.degree())
    check_rejection(g,tiles,a)
    q=2*k_for(11)+16
    print('11-tile algebraic optimum:',exp(log(tracepower(q//2))/(10*q)))
    print('PASS: factorial coding, uncolored local recognition, saturated rejections')

if __name__=='__main__': main()
