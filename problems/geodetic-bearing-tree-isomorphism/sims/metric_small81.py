"""Structural distance-coefficient certificate for nonblock subcubic geodetic
small graphs. Only 2-core piece descriptors and unordered binary attachments.
No adjacency search, graph isomorphism oracle, BFS or bearing-deck comparison.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import permutations, product, combinations

@lru_cache(None)
def trees(m):
    if m == 0: return (None,)
    out=set()
    for i in range(m):
        for a,b in product(trees(i),trees(m-1-i)):
            out.add(tuple(sorted((x for x in (a,b) if x is not None),key=repr)))
    return tuple(sorted(out,key=repr))

@lru_cache(None)
def allocations(m,k):
    if k==0: return ((),) if m==0 else ()
    return tuple((t,)+a for j in range(m+1) for t in trees(j) for a in allocations(m-j,k-1))

@lru_cache(None)
def addresses(t):
    if t is None: return ()
    return (((),1+len(t)),)+tuple(((j,)+w,degree) for j,c in enumerate(t) for w,degree in addresses(c))

class Piece:
    def __init__(self,kind,deg,dist,aut):
        self.kind=kind;self.deg=tuple(deg);self.D=dist;self.aut=tuple(aut);self.n=len(deg)

@lru_cache(None)
def cycle(p):
    assert p==1 or (p>=3 and p%2)
    return Piece(('C',p),[2 if p>1 else 0]*p,
                 tuple(tuple(min(abs(a-b),p-abs(a-b)) for b in range(p)) for a in range(p)),
                 {tuple((a+s*x)%p for x in range(p)) for a in range(p) for s in (-1,1)})

@lru_cache(None)
def tetra(s):
    """K4 geodetic subdivisions, segment length 1+s_i+s_j."""
    L={(i,j):1+s[i]+s[j] for i,j in combinations(range(4),2)}
    V=[(-1,i,0) for i in range(4)]+[(i,j,x) for (i,j),l in L.items() for x in range(1,l)]
    def ends(v):
        i,j,x=v
        return ((j,0),) if i==-1 else ((i,x),(j,L[i,j]-x))
    def d(v,w):
        if v[0]>=0 and v[:2]==w[:2]:return abs(v[2]-w[2])
        return min(x+y+(0 if i==j else L[min(i,j),max(i,j)]) for i,x in ends(v) for j,y in ends(w))
    def perm(p,v):
        i,j,x=v
        if i==-1:return (-1,p[j],0)
        a,b=p[i],p[j]
        return (a,b,x) if a<b else (b,a,L[i,j]-x)
    aut=[tuple(V.index(perm(p,v)) for v in V) for p in permutations(range(4)) if all(s[i]==s[p[i]] for i in range(4))]
    return Piece(('K4',s),[3]*4+[2]*(len(V)-4),tuple(tuple(d(v,w) for w in V) for v in V),aut)

class Core:
    def __init__(self,pieces,links):
        self.pieces=tuple(pieces);self.links=tuple(links)
        self.vertices=tuple((0,i,j) for i,p in enumerate(pieces) for j in range(p.n))+tuple((1,e,j) for e,(_,_,_,_,d) in enumerate(links) for j in range(1,d))
        self.deg={v:2 if v[0] else pieces[v[1]].deg[v[2]] for v in self.vertices}
        self.adj=[[] for _ in pieces]
        for e,(i,a,j,b,d) in enumerate(links):
            self.deg[0,i,a]+=1; self.deg[0,j,b]+=1
            self.adj[i].append((j,a,b,d,e));self.adj[j].append((i,b,a,d,e))
        assert all(2<=d<=3 for d in self.deg.values())
        self.slots=tuple(v for v in self.vertices if self.deg[v]==2)
        self.dist={(v,w):self._dist(v,w) for v in self.vertices for w in self.vertices}
        self.perms=self._perms()
    def _piece_dist(self,i,a,j,b,previous=-1):
        if i==j:return self.pieces[i].D[a][b]
        for nxt,x,y,d,e in self.adj[i]:
            if nxt==previous:continue
            v=self._piece_dist(nxt,y,j,b,i)
            if v is not None:return self.pieces[i].D[a][x]+d+v
        return None
    def _ends(self,v):
        if v[0]==0:return ((v[1],v[2],0),)
        _,e,k=v;i,a,j,b,d=self.links[e]
        return ((i,a,k),(j,b,d-k))
    def _dist(self,v,w):
        if v[0]==w[0]==1 and v[1]==w[1]:return abs(v[2]-w[2])
        return min(x+y+self._piece_dist(i,a,j,b) for i,a,x in self._ends(v) for j,b,y in self._ends(w))
    def _perms(self):
        out=set()
        for perm in permutations(range(len(self.pieces))):
            if any(self.pieces[i].kind!=self.pieces[j].kind for i,j in enumerate(perm)):continue
            emap=[]
            for i,a,j,b,d in self.links:
                match=[(e,False) for e,(k,x,l,y,f) in enumerate(self.links) if (k,l,f)==(perm[i],perm[j],d)]
                match += [(e,True) for e,(k,x,l,y,f) in enumerate(self.links) if (l,k,f)==(perm[i],perm[j],d)]
                if len(match)!=1:break
                emap.append(match[0])
            if len(emap)!=len(self.links):continue
            opts=[]
            for i,p in enumerate(self.pieces):
                cons=[]
                for e,(k,x,l,y,d) in enumerate(self.links):
                    if i not in (k,l):continue
                    e2,rev=emap[e];_,a2,_,b2,_=self.links[e2]
                    cons.append((x if i==k else y, (b2 if rev else a2) if i==k else (a2 if rev else b2)))
                opts.append(tuple(mp for mp in p.aut if all(mp[x]==y for x,y in cons)))
            for maps in product(*opts):
                def f(v):
                    k,i,j=v
                    if k==0:return (0,perm[i],maps[i][j])
                    e,rev=emap[i];return (1,e,self.links[i][4]-j if rev else j)
                out.add(tuple(self.slots.index(f(v)) for v in self.slots))
        assert out
        return tuple(sorted(out))
    def decorations(self,m):
        for ts in allocations(m,len(self.slots)):
            key=repr(ts)
            if all(key<=repr(tuple(ts[i] for i in p)) for p in self.perms):yield ts
    def signature(self,ts):
        assign=dict(zip(self.slots,ts)); V=[]
        for v in self.vertices:
            t=assign.get(v)
            V.append((v,(),self.deg[v]+int(t is not None)))
            V.extend((v,(0,)+w,d) for w,d in addresses(t))
        n=len(V);counts=Counter(d for _,_,d in V);W=0;D=[[0]*n for _ in range(3)];profiles=[]
        for v,a,d in V:
            row=[0]*n
            for w,b,e in V:
                if v==w:
                    j=0
                    while j<min(len(a),len(b)) and a[j]==b[j]:j+=1
                    dist=len(a)+len(b)-2*j
                else:dist=len(a)+len(b)+self.dist[v,w]
                row[dist]+=1;W+=dist
            for k,c in enumerate(row):D[d-1][k]+=c
            profiles.append((d,tuple(row)))
        # Universal deck-observable horizontal-edge coefficients. Index 0 unused.
        B=[0]*n
        for k in range(1,n):
            b=D[1][k]+2*D[2][k]-(sum(d[k+1] for d in D) if k+1<n else 0)
            assert b>=0 and b%2==0;B[k]=b//2
        assert W%2==0
        return (tuple(counts[d] for d in (1,2,3)),tuple(B),W//2,*map(tuple,D),tuple(sorted(profiles)))
    def descriptor(self,ts):return (tuple(p.kind for p in self.pieces),self.links,ts)

def compositions(m,k):
    if k==0:
        if m==0:yield ()
    else:
        for a in range(1,m+1):
            for rest in compositions(m-a,k-1):yield (a,)+rest

def cores2(n):
    for p in range(3,n-2,2):
        for q in range(max(p,5),n-p+1,2):
            for d in range(1,n-p-q+2):yield Core((cycle(p),cycle(q)),((0,0,1,0,d),))

def cores3(n):
    for q in range(3,n-5,2):
        for p in range(3,n-q-2,2):
            for r in range(p,n-p-q+1,2):
                if max(p,q,r)==3:continue
                for m in range(2,n-p-q-r+3):
                    for d,e in compositions(m,2):
                        if (p,d)>(r,e):continue
                        for t in range(1,(q-1)//2+1):
                            yield Core(tuple(map(cycle,(p,q,r))),((0,0,1,0,d),(1,t,2,0,e)))
    for p in range(3,n-6,2):
        for q in range(p,n-p-3,2):
            for r in range(q,n-p-q,2):
                if r==3:continue
                for m in range(3,n-p-q-r+3):
                    for ds in compositions(m,3):
                        if list(zip((p,q,r),ds))!=sorted(zip((p,q,r),ds)):continue
                        yield Core(tuple(map(cycle,(p,q,r,1))),tuple((i,0,3,0,d) for i,d in enumerate(ds)))

def tetra_cores(n):
    for s in ((0,0,0,1),(0,0,0,2),(0,0,1,1),(0,0,0,3),(0,0,1,2),(0,1,1,1)):
        p=tetra(s);m=n-p.n
        if m<0:continue
        yield Core((p,),())
        ports=range(4,p.n)
        reps=[a for a in ports if all(a<=mp[a] for mp in p.aut)]
        for q in range(3,m+1,2):
            for d in range(1,m-q+2):
                for a in reps:yield Core((p,cycle(q)),((0,a,1,0,d),))
        if m>=6:
            # At n<=13, two additional cycles require p.n=7, both C3,
            # no connector interiors, no ordinary Y-junction, no attachments.
            assert m==6
            for a,b in combinations(ports,2):
                if all((a,b)<=tuple(sorted((mp[a],mp[b]))) for mp in p.aut):
                    yield Core((p,cycle(3),cycle(3)),((0,a,1,0,1),(0,b,2,0,1)))
            for a in reps:yield Core((p,cycle(3),cycle(3)),((0,a,1,0,1),(1,1,2,0,1)))

def run(n,gen,label):
    items=[]
    for c in gen(n):
        for ts in c.decorations(n-len(c.vertices)):
            items.append((c.descriptor(ts),c.signature(ts)))
    print(n,label,'types',len(items),end=': ')
    for k in range(2,8):
        buckets=defaultdict(list)
        for key,s in items:buckets[s[:k]].append((key,s))
        dup=[a for a in buckets.values() if len(a)>1]
        print(f'{k}:{len(dup)}',end=' ')
        if not dup:break
    print()
    return items

if __name__=='__main__':
    for n in range(7,14):
        a=run(n,cores2,'rank2');b=run(n,cores3,'rank3');c=run(n,tetra_cores,'K4')
        combined=a+b+c
        buckets=defaultdict(list)
        for key,s in combined:buckets[s[:7]].append(key)
        dup=[a for a in buckets.values() if len(a)>1]
        print('combined',n,len(combined),'duplicates (degree,B,W,D1,D2,D3,profiles)',len(dup))
        assert not dup
    print('PASS')
