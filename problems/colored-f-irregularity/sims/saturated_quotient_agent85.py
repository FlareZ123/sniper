#!/usr/bin/env python3
"""Independent literal-copy checks of the saturated quotient hierarchy.
Finite diagnostics only; seed hosts deliberately small, not assumed irregular.
"""
from collections import Counter, defaultdict
from itertools import combinations

class Graph:
    def __init__(self, colors, edges, directed=False):
        self.colors = list(colors)
        self.directed = directed
        self.edges = set()
        self.adj = {}
        for u, v, label in edges:
            assert u != v
            e = (u, v, label) if directed or u < v else (v, u, label)
            self.edges.add(e)
            assert (u, v) not in self.adj or self.adj[u, v] == label
            self.adj[u, v] = label
            if not directed:
                self.adj[v, u] = label
        self.n = len(self.colors)
        self.neighbors = [set() for _ in self.colors]
        for u, v, _ in self.edges:
            self.neighbors[u].add(v)
            self.neighbors[v].add(u)

    def edgekey(self, u, v, label):
        return (u, v, label) if self.directed or u < v else (v, u, label)


def maps(F, H, injective=False):
    """Independent exhaustive embedding/homomorphism enumerator."""
    assert F.directed == H.directed
    candidates = [[v for v in range(H.n) if H.colors[v] == F.colors[u]] for u in range(F.n)]
    order = []
    rem = set(range(F.n))
    while rem:
        u = min(rem, key=lambda x: (-len(F.neighbors[x] & set(order)), len(candidates[x]), -len(F.neighbors[x]), x))
        order.append(u); rem.remove(u)
    im = {}; used = set()
    def rec(k):
        if k == len(order):
            yield tuple(im[u] for u in range(F.n)); return
        u = order[k]
        for v in candidates[u]:
            if injective and v in used:
                continue
            if any(F.adj[u, w] != H.adj.get((v, im[w])) for w in F.neighbors[u] & im.keys() if (u,w) in F.adj):
                continue
            if any(F.adj[w, u] != H.adj.get((im[w], v)) for w in F.neighbors[u] & im.keys() if (w,u) in F.adj):
                continue
            im[u] = v
            if injective: used.add(v)
            yield from rec(k+1)
            if injective: used.remove(v)
            del im[u]
    yield from rec(0)


def literal(F, H):
    return {(frozenset(f), frozenset(H.edgekey(f[u], f[v], l) for u, v, l in F.edges))
            for f in maps(F,H,True)}


def full_blowup(R, m):
    p = [v for v in range(R.n) for _ in range(m[v])]
    e = [(i,j,l) for i in range(len(p)) for j in range(len(p))
         if (l:=R.adj.get((p[i],p[j]))) is not None and (R.directed or i<j)]
    return Graph([R.colors[v] for v in p],e,R.directed),p


def profile(f,n):
    c=Counter(f);return tuple(c[v] for v in range(n))


def connected(F, vertices):
    if not vertices: return False
    seen={next(iter(vertices))}
    while True:
        new=seen | set.union(set(),*(F.neighbors[u]&vertices for u in seen))
        if new==seen: return seen==vertices
        seen=new


def verify_conditions(F,R,B,order,m):
    rank={v:0 for v in B};rank.update({v:i+1 for i,v in enumerate(order)})
    homs=list(maps(F,R)); assert homs
    profiles=[profile(f,R.n) for f in homs]
    M=sum(m[v] for v in B)
    assert m in profiles and M==max(sum(p[v] for v in B) for p in profiles)
    seed_connected=all(connected(F,{u for u in range(F.n) if f[u] in B}) for f in homs)
    earlier=all(any(rank[f[w]]<rank[f[u]] for w in F.neighbors[u]) for f in homs for u in range(F.n) if f[u] not in B)
    unique_seed=all(p==m for p in profiles if all(p[v]==m[v] for v in order))
    seed_complete=all(F.adj.get((u,w))==R.adj.get((f[u],f[w])) for f,p in zip(homs,profiles) if p==m
                      for u in range(F.n) for w in range(F.n) if f[u] in B and f[w] in B)
    return (seed_connected,earlier,unique_seed,seed_complete),len(homs),len(set(profiles))


def hierarchy(F,R,B,order,m,extra=1):
    """Complete seed components; each one has m[v]+extra vertices per seed fiber."""
    slots=[v for v in order for _ in range(m[v])]
    b=len(slots);N=2**b
    names=[];p=[];seed=[];clones={}
    for i in range(N):
        fibers={}
        for v in B:
            fibers[v]=[]
            for j in range(m[v]+extra):
                fibers[v].append(len(p));p.append(v);names.append(('old',i,v,j))
        seed.append(fibers)
    for s,v in enumerate(slots,1):
        for k in range(N//2**s):
            clones[s,k]=len(p);p.append(v);names.append(('clone',s,k))
    def compatible(u,v):
        a,b=names[u],names[v]
        if a[0]=='old' and b[0]=='old':return a[1]==b[1]
        if a[0]=='clone' and b[0]=='old':a,b=b,a
        if a[0]=='old':return a[1]//2**b[1]==b[2]
        if a[1]>b[1]:a,b=b,a
        return a[1]<b[1] and a[2]//2**(b[1]-a[1])==b[2]
    edges=[(u,v,l) for u in range(len(p)) for v in range(len(p)) if (R.directed or u<v)
           and (l:=R.adj.get((p[u],p[v]))) is not None and compatible(u,v)]
    H=Graph([R.colors[v] for v in p],edges,R.directed)
    # Generate predicted support sets independently from seed selections.
    support=set()
    from itertools import product
    for i in range(N):
        outside=[clones[s,i//2**s] for s in range(1,len(slots)+1)]
        for choice in product(*(combinations(seed[i][v],m[v]) for v in B)):
            support.add(frozenset(outside+[x for group in choice for x in group]))
    return H,p,names,support


def run_case(name,F,R,B,order,m,positive=True):
    flags,nh,np=verify_conditions(F,R,B,order,m)
    H,p,names,pred=hierarchy(F,R,B,order,m)
    actual=literal(F,H)
    count=Counter(V for V,E in actual)
    # On a single support with the prescribed profile the exact multiplicity is
    # the number of spanning literal F copies in the complete R-blowup.
    U,up=full_blowup(R,m)
    L=len(literal(F,U));assert L>=1
    if positive:
        assert all(flags),(name,flags)
        assert set(count)==pred,(name,len(count),len(pred))
        assert set(count.values())=={L},(name,Counter(count.values()),L)
        d=Counter(x for V,E in actual for x in V)
        expect=Counter(x for V in pred for x in V)
        assert all(d[x]==L*expect[x] for x in range(H.n))
    else:
        assert not all(flags) and (set(count)!=pred or set(count.values())!={L}),(name,flags)
    print(name, 'conditions', flags, 'homs',nh,'profiles',np,'host',H.n,'predicted supports',len(pred),'actual supports',len(count),'literal copies',len(actual),'L',L)
    return H.n,len(actual)


def main():
    tot=[0,0]
    def case(*args,**kw):
        h,c=run_case(*args,**kw);tot[0]+=h;tot[1]+=c
    R=Graph(range(4),[(0,1,'a'),(1,2,'b'),(2,3,'c')]);m=(1,2,2,2)
    F,_=full_blowup(R,m);case('multi-slots-path',F,R,(0,1),(2,3),m)
    R=Graph(range(5),[(i,(i+1)%5,'e') for i in range(5)]);m=(1,2,2,1,1)
    F,_=full_blowup(R,m);case('nonanchor-cycle',F,R,(0,1),(2,4,3),m)
    R=Graph([0,0,0],[(0,1,'a'),(1,2,'a'),(2,0,'a')],True);m=(2,2,2)
    F,_=full_blowup(R,m);case('oriented-cyclic-core-doubletons',F,R,(0,1),(2,),m)
    R=Graph([0,1,1],[(0,1,'a'),(0,2,'a'),(1,2,'b')]);m=(1,3,2)
    F,_=full_blowup(R,m);case('non-invariant-profile-max',F,R,(0,1),(2,),m)
    R=Graph(range(4),[(0,1,'a'),(1,2,'b'),(2,3,'c')]);m=(1,2,2,1)
    F=Graph([0,1,1,2,2,3],[(0,1,'a'),(0,2,'a'),(1,3,'b'),(2,4,'b'),(3,5,'c'),(4,5,'c')]);case('noncomplete-multiple-literal-edge-sets',F,R,(0,1),(2,3),m)
    # Variable preimage through a noncore quotient, profile max and outside saturation.
    R=Graph([0,1,1,2],[(0,1,'a'),(0,2,'a'),(1,3,'b'),(2,3,'b')]);m=(1,2,0,1)
    F=Graph([0,1,1,2],[(0,1,'a'),(0,2,'a'),(1,3,'b'),(2,3,'b')]);case('noncore-quotient-zero-capacity',F,R,(0,1),(2,3),m)
    R=Graph(range(3),[(0,1,'a'),(1,2,'b')]);m=(1,2,1)
    F=Graph([0,1,2,1],[(0,1,'a'),(1,2,'b'),(2,3,'b')]);case('disconnected-seed-negative',F,R,(0,1),(2,),m,positive=False)
    R=Graph(range(4),[(0,1,'a'),(1,2,'b'),(2,3,'c')]);m=(1,2,2,1)
    F=Graph([0,1,1,2,2,3],[(0,1,'a'),(0,2,'a'),(1,3,'b'),(3,5,'c'),(5,4,'c')]);case('missing-predecessor-negative',F,R,(0,1),(2,3),m,positive=False)
    print('PASS total vertices',tot[0],'literal copies',tot[1])

if __name__=='__main__':main()
