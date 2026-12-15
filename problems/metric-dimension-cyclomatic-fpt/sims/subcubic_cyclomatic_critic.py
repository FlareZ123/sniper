"""Literal full-vertex BFS regression for the Critic subcubic reduction.
Small ordered-difference codes exercise the same distance geometry as the
production cubic codes. No assumed normalized-distance identities in checker.
"""
from collections import deque, Counter
from itertools import product, combinations
from array import array

def ceil_log2(n):
    return (n-1).bit_length()

class Graph:
    def __init__(self):
        self.adj = []
    def new(self):
        self.adj.append([])
        return len(self.adj)-1
    def edge(self, u, v):
        assert u != v and v not in self.adj[u]
        self.adj[u].append(v)
        self.adj[v].append(u)
    def path(self, u, v, length):
        assert length >= 1
        seq = [u] + [self.new() for _ in range(length-1)] + [v]
        for x,y in zip(seq,seq[1:]):
            self.edge(x,y)
        return seq
    def extend(self, u, length):
        if not length:
            return u
        v = self.new()
        self.path(u,v,length)
        return v
    def equal_leaves(self, root, count, depth):
        """A degree-at-most-two rooted branching tree; all leaves at depth."""
        assert count >= 1 and depth >= ceil_log2(count)
        if count == 1:
            return [self.extend(root, depth)]
        left,right = self.new(),self.new()
        self.edge(root,left)
        self.edge(root,right)
        a=count//2
        return (self.equal_leaves(left,a,depth-1)
                + self.equal_leaves(right,count-a,depth-1))
    def fork(self, p):
        f,l1,l2 = (self.new() for _ in range(3))
        self.edge(p,f)
        self.edge(f,l1)
        self.edge(f,l2)
        return l1
    def bfs(self, s):
        d = array('i', [-1])*len(self.adj)
        d[s]=0
        q=deque([s])
        while q:
            v=q.popleft()
            nd=d[v]+1
            for u in self.adj[v]:
                if d[u]<0:
                    d[u]=nd
                    q.append(u)
        assert min(d)>=0
        return d

def construct(classes, W, pattern, allowed):
    k=len(classes)
    codes=[w for c in classes for w in c]
    assert all(0<w<W for w in codes) and codes==sorted(set(codes))
    diffs=[v-u for u,v in combinations(codes,2)]
    assert len(set(diffs))==len(diffs)
    assert all(classes)
    assert all(1<=i<j<=k for i,j in pattern)
    gadgets=[('sign',i,0) for i in range(1,k+1)]
    gadgets += [('pair',i,0) for i in range(1,k+1)]
    gadgets += [('pair',i,j) for i,j in pattern]
    incidence=[]
    for typ,i,j in gadgets:
        incidence.append([(i,0),(i,1)] if typ=='sign'
                         else [(i,0),(j,0),(i,1),(j,1)])
    counts=Counter(t for inc in incidence for t in inc)
    G=sum(counts.values())
    P=G+len(gadgets)
    D=ceil_log2(P)
    E=max(ceil_log2(c) for c in counts.values())+2
    K=4*W+4*D+4*E+20
    M=10*K
    A=M-K
    T,U,Hs=2,W+3,W+2
    g=Graph()
    O=g.new()
    ports=g.equal_leaves(O,P,D)
    gp=ports[:len(gadgets)]
    bp=iter(ports[len(gadgets):])
    terminals={}
    gadget_leaves={}
    base_specs=[]
    for t,count in sorted(counts.items()):
        root=g.new()
        terminals[t]=root
        child=g.new()
        g.edge(root,child)
        pair_parents=g.equal_leaves(child,count,E-2)
        gl=[]
        for parent in pair_parents:
            l,b=g.new(),g.new()
            g.edge(parent,l)
            g.edge(parent,b)
            gl.append(l)
            base_specs.append((next(bp),b))
        gadget_leaves[t]=iter(gl)
    assert next(bp,None) is None
    forced=[O]+ports
    for p,b in base_specs:
        seq=g.path(p,b,M)
        forced.append(seq[A])
    for p,(typ,i,j),inc in zip(gp,gadgets,incidence):
        ls=[next(gadget_leaves[t]) for t in inc]
        r=g.new()
        g.edge(p,r)
        if typ=='sign':
            g.path(r,ls[0],M-1)
            arm=g.path(r,ls[1],M-1)
            g.extend(arm[Hs-1],W)
        else:
            Pnode=g.extend(r,T-1)
            Qnode=g.extend(r,U-1)
            arm=g.path(Pnode,ls[0],M-T)
            g.path(Pnode,ls[1],M-T)
            g.path(Qnode,ls[2],M-U)
            g.path(Qnode,ls[3],M-U)
            if j==0:
                bad=[W-w for w in range(1,W) if w not in classes[i-1]]
            else:
                bad=[v-u for u in classes[i-1] for v in classes[j-1]
                     if (i,j,u,v) not in allowed]
            assert len(bad)==len(set(bad))
            for d in bad:
                assert 1<=d<W
                g.extend(arm[d],W)
    assert all(next(it,None) is None for it in gadget_leaves.values())
    selectors=[]
    for i in range(k+1):
        a,b=terminals[(i,0)],terminals[(i,1)]
        L=2*(W+(i==0))
        pair=[g.path(a,b,L),g.path(a,b,L)]
        if i==0:
            forced.append(pair[0][1])
        else:
            selectors.append(pair)
    assert len(set(forced))==len(forced)==2+P+G
    fixed=[g.fork(p) for p in forced]
    assert max(map(len,g.adj))==3
    c=sum(map(len,g.adj))//2-len(g.adj)+1
    assert c==2*G==12*k+8*len(pattern)
    dist=g.bfs(O)
    assert all((dist[u]-dist[v])%2 for u,ns in enumerate(g.adj) for v in ns)
    return g,fixed,selectors

def check(classes,W,pattern,allowed,choices):
    g,fixed,selectors=construct(classes,W,pattern,allowed)
    # Partition ALL literal graph vertices by their distances to mandatory leaves.
    groups=[list(range(len(g.adj)))]
    for s in fixed:
        d=g.bfs(s)
        new=[]
        for group in groups:
            buckets={}
            for v in group:
                buckets.setdefault(d[v],[]).append(v)
            new.extend(vs for vs in buckets.values() if len(vs)>1)
        groups=new
    # Cache only coordinates of unresolved vertices. Singleton fixed codes
    # can never participate in a collision after additional marks.
    live=[v for group in groups for v in group]
    live_id={v:i for i,v in enumerate(live)}
    groups=[[live_id[v] for v in group] for group in groups]
    cache={}
    nchoices=0
    for ws,copies in choices:
        marks=tuple(selectors[i][copies[i]][W-w] for i,w in enumerate(ws))
        ds=[]
        for s in marks:
            if s not in cache:
                d=g.bfs(s)
                cache[s]=array('i',(d[v] for v in live))
            ds.append(cache[s])
        collision=None
        for group in groups:
            seen={}
            for v in group:
                key=tuple(d[v] for d in ds)
                if key in seen:
                    collision=(live[seen[key]],live[v])
                    break
                seen[key]=v
            if collision:
                break
        expected=(all(w in cls for w,cls in zip(ws,classes))
                  and all((i,j,ws[i-1],ws[j-1]) in allowed for i,j in pattern))
        assert (collision is None)==expected, (classes,W,pattern,allowed,ws,copies,collision)
        nchoices+=1
    print('PASS graph',len(g.adj),'cycle rank',sum(map(len,g.adj))//2-len(g.adj)+1,
          'fixed',len(fixed),'unresolved after fixed',len(live),'choices',nchoices,flush=True)
    return nchoices,len(g.adj)

def main():
    total=orders=graphs=0
    def run(classes,W,pattern,allowed,choices):
        nonlocal total,orders,graphs
        a,b=check(classes,W,pattern,allowed,choices)
        total+=a
        orders+=b
        graphs+=1
    # Exhaust every offset, including zero and negative; both selector copies.
    cls=[[1,2],[5,7]]
    W=8
    pattern=[(1,2)]
    edges=[(1,2,u,v) for u in cls[0] for v in cls[1]]
    for mask in range(16):
        allowed={e for b,e in enumerate(edges) if mask>>b&1}
        if mask in (0,15,5):
            ws=list(product(range(1-W,W),repeat=2))
        else:
            ws=list(product(*cls))+[(0,5),(-1,7),(1,3),(7,1),(2,-5),(3,4)]
        choices=[(w,c) for w in ws for c in ((0,0),(1,1))]
        run(cls,W,pattern,allowed,choices)
    # Three colors, all eight clique-edge patterns and a sparse pattern.
    cls=[[1],[3],[7]]
    pattern=[(1,2),(1,3),(2,3)]
    edges=[(i,j,cls[i-1][0],cls[j-1][0]) for i,j in pattern]
    for mask in range(8):
        allowed={e for b,e in enumerate(edges) if mask>>b&1}
        ws=[(1,3,7),(1,3,6),(0,3,7),(1,-3,7),(1,3,-7),(3,1,7),(1,7,3)]
        run(cls,8,pattern,allowed,[(w,c) for w in ws for c in ((0,0,0),(1,0,1))])
    run(cls,8,[(1,3)],{(1,3,1,7)},[((1,3,7),(1,1,0)),((1,2,7),(0,0,1))])
    # Literal production codes.
    for cls in ([[4]],[[10],[22]]):
        W=max(w for c in cls for w in c)+1
        pattern=list(combinations(range(1,len(cls)+1),2))
        edges={(i,j,cls[i-1][0],cls[j-1][0]) for i,j in pattern}
        valid=tuple(c[0] for c in cls)
        choices=[(valid,(0,)*len(cls)),(valid,(1,)*len(cls)),
                 ((-valid[0],)+valid[1:],(0,)*len(cls)),
                 ((0,)+valid[1:],(1,)*len(cls))]
        run(cls,W,pattern,edges,choices)
    print('PASS',graphs,'literal graphs;',total,'budget choices;',orders,'sum graph orders')

if __name__=='__main__':
    main()
