"""Exact witnesses for char2 star-core and bipartite cactus-core theorems.
Run alongside star_core_links.py. NetworkX 3.x, deterministic seed 55041205.
Tests are diagnostics; proofs use polynomial avoidance, not a census.
"""
from itertools import combinations
from random import Random
import networkx as nx
from star_core_links import chains, qualifies, lift as odd_lift


class Field:
    def __init__(self, q, modulus=0):
        self.q,self.modulus=q,modulus;self.cache={1:1}
        if modulus:
            assert modulus.bit_length()==q.bit_length() and q&(q-1)==0
    def add(self,a,b):return a^b if self.modulus else (a+b)%self.q
    def neg(self,a):return a if self.modulus else (-a)%self.q
    def sub(self,a,b):return self.add(a,self.neg(b))
    def mul(self,a,b):
        if not self.modulus:return a*b%self.q
        z=0
        while b:
            if b&1:z^=a
            a<<=1;b>>=1
            if a&self.q:a^=self.modulus
        return z
    def pow(self,a,n):
        z=1
        while n:
            if n&1:z=self.mul(z,a)
            a=self.mul(a,a);n>>=1
        return z
    def inv(self,a):
        assert a
        if a not in self.cache:
            b=self.pow(a,self.q-2) if self.modulus else pow(a,-1,self.q)
            assert self.mul(a,b)==1;self.cache[a]=b
        return self.cache[a]
    def div(self,a,b):return self.mul(a,self.inv(b))
    def dot(self,a,b):
        z=0
        for x,y in zip(a,b):z=self.add(z,self.mul(x,y))
        return z
    def det(self,a,b):return self.sub(self.mul(a[0],b[1]),self.mul(a[1],b[0]))
    def cross(self,a,b):
        return tuple(self.sub(self.mul(a[(i+1)%3],b[(i+2)%3]),self.mul(a[(i+2)%3],b[(i+1)%3])) for i in range(3))
    def scale(self,k,a):return tuple(self.mul(k,x) for x in a)
    def plus(self,a,b):return tuple(self.add(x,y) for x,y in zip(a,b))
    def norm(self,a):
        x=next((x for x in a if x),0)
        return self.scale(self.inv(x),a) if x else None
    def randvec(self,rng,d=3):return tuple(rng.randrange(self.q) for _ in range(d))


def no4(g):return all(len(set(g[a])&set(g[b]))<=1 for a,b in combinations(g,2))

def cactus_core(g):
    core=g.subgraph([v for v in g if g.degree(v)>=3])
    for block in nx.biconnected_components(core):
        h=core.subgraph(block)
        if len(h)>2 and any(d!=2 for _,d in h.degree()):return False
    return True


def char2_star(g,F,rng):
    assert F.modulus and no4(g) and qualifies(g)
    S,paths=chains(g);core=g.subgraph(S)
    short=[p for p in paths if len(p)==3 and p[-1] in S];rest=[p for p in paths if p not in short]
    for _ in range(1000):
        u={};raw={}
        for c in nx.connected_components(core):
            c=sorted(c);center=max(c,key=lambda v:core.degree(v))
            a=rng.randrange(1,F.q);b,d=(rng.randrange(F.q) for _ in range(2));e=F.div(F.add(1,F.mul(b,d)),a)
            M=lambda x:(F.dot((a,b),x),F.dot((d,e),x))
            u[center]=M((1,0))
            for i in c:
                if i!=center:u[i]=M((rng.randrange(F.q),1))
        for a,w,b in short:raw[w]=F.plus(u[a],u[b])
        norms=[F.norm(x) for x in list(u.values())+list(raw.values())]
        if None in norms or len(set(norms))!=len(norms):continue
        if any(len(p)==4 and p[-1] in S and F.det(u[p[0]],u[p[-1]])==1 for p in rest):continue
        for a,w,b in short:u[w]=F.scale(F.inv(F.det(u[a],u[b])),raw[w])
        break
    else:raise AssertionError('star initialization failed')
    def extension(a,avoid=None):
        x,y=u[a];v0=(0,F.inv(x)) if x else (F.inv(y),0)
        occupied={F.norm(v) for v in u.values()}
        for _ in range(1000):
            w=F.plus(v0,F.scale(rng.randrange(F.q),u[a]))
            if F.norm(w) not in occupied and (avoid is None or F.det(w,u[avoid])!=1):return w
        raise AssertionError('one-edge extension failed')
    def three(a,w,z,b):
        assert F.det(u[a],u[b])!=1
        occupied={F.norm(v) for v in u.values()}
        for _ in range(1000):
            v=extension(a);t=F.plus(v,u[b]);d=F.det(v,u[b])
            if F.norm(t) is not None and F.norm(t) not in occupied:
                u[w]=v;u[z]=F.scale(F.inv(d),t);return
        raise AssertionError('three-edge extension failed')
    for p in rest:
        if p[-1] not in S:
            for a,w in zip(p,p[1:]):u[w]=extension(a)
        elif len(p)==4:three(*p)
        else:
            for a,w in zip(p[:-5],p[1:-4]):u[w]=extension(a)
            a,w,x,y,b=p[-5:];assert a!=b;u[w]=extension(a,b);three(w,x,y,b)
    assert set(u)==set(g) and len({F.norm(x) for x in u.values()})==len(g)
    assert all(F.det(u[a],u[b])==1 for a,b in g.edges())
    return u


def projective_cactus(g,F,rng):
    assert nx.is_bipartite(g) and no4(g) and cactus_core(g)
    S,paths=chains(g);core=g.subgraph(S);color=nx.bipartite.color(g);u={}
    def valid_core():
        P=[v for v in u if color[v]==0];L=[v for v in u if color[v]==1]
        if any(x is None for x in u.values()):return False
        if len({u[v] for v in P})!=len(P) or len({u[v] for v in L})!=len(L):return False
        if any((F.dot(u[a],u[b])==0)!=core.has_edge(a,b) for a in P for b in L):return False
        for A,B in [(P,L),(L,P)]:
            for a,b,c in combinations(A,3):
                if F.dot(F.cross(u[a],u[b]),u[c])==0 and not any(core.has_edge(a,d) and core.has_edge(b,d) and core.has_edge(c,d) for d in B):return False
        return True
    for comp in nx.connected_components(core):
        root=min(comp)
        for _ in range(1000):
            u[root]=F.norm(F.randvec(rng))
            if valid_core():break
        else:raise AssertionError('root failed')
        blocks=list(nx.biconnected_components(core.subgraph(comp)))
        while blocks:
            ix=next(i for i,b in enumerate(blocks) if len(set(u)&b)==1);block=blocks.pop(ix);a=next(iter(set(u)&block));h=core.subgraph(block)
            if len(block)==2:
                w=next(iter(block-{a}))
                for _ in range(1000):
                    u[w]=F.norm(F.cross(u[a],F.randvec(rng)))
                    if valid_core():break
                else:raise AssertionError('leaf failed')
            else:
                cyc=[a,min(h[a])]
                while True:
                    w=next(v for v in h[cyc[-1]] if v!=cyc[-2])
                    if w==a:break
                    cyc.append(w)
                assert len(cyc)==len(block) and len(cyc)>=6 and len(cyc)%2==0
                for _ in range(1000):
                    for v in cyc[2::2]:u[v]=F.norm(F.randvec(rng))
                    if any(u[v] is None for v in cyc[::2]):continue
                    for i in range(1,len(cyc),2):u[cyc[i]]=F.norm(F.cross(u[cyc[i-1]],u[cyc[(i+1)%len(cyc)]]))
                    if valid_core():break
                else:raise AssertionError('cycle block failed')
    assert set(u)==S and valid_core()
    def fresh(v,x):return x is not None and all(x!=y for w,y in u.items() if color[w]==color[v])
    short=[p for p in paths if len(p)==3 and p[-1] in S];rest=[p for p in paths if p not in short]
    for a,w,b in short:
        v=F.norm(F.cross(u[a],u[b]));assert fresh(w,v);u[w]=v
    def extension(a,w,avoid=None):
        for _ in range(1000):
            v=F.norm(F.cross(u[a],F.randvec(rng)))
            if fresh(w,v) and (avoid is None or F.dot(v,u[avoid])!=0):return v
        raise AssertionError('projective extension failed')
    def three(a,w,z,b):
        assert F.dot(u[a],u[b])!=0
        for _ in range(1000):
            v=extension(b,z);t=F.norm(F.cross(u[a],v))
            if fresh(w,t):u[z]=v;u[w]=t;return
        raise AssertionError('projective three-edge extension failed')
    for p in rest:
        if p[-1] not in S:
            for a,w in zip(p,p[1:]):u[w]=extension(a,w)
        elif len(p)==4:three(*p)
        else:
            for a,w in zip(p[:-5],p[1:-4]):u[w]=extension(a,w)
            a,w,x,y,b=p[-5:];assert a!=b;u[w]=extension(a,w,b);three(w,x,y,b)
    assert set(u)==set(g)
    assert all(F.dot(u[a],u[b])==0 for a,b in g.edges())
    for typ in (0,1):assert len({u[v] for v in g if color[v]==typ})==sum(color[v]==typ for v in g)
    # Affine basis [e1,e2,O]; point coordinates by Cramer's rule, dual lines by dot products.
    for _ in range(1000):
        e1,e2,O=(F.randvec(rng) for _ in range(3));inf=F.cross(e1,e2)
        if not F.dot(inf,O):continue
        v={};ok=True
        for a,x in u.items():
            if color[a]==0:
                z=F.dot(inf,x)
                if not z:ok=False;break
                v[a]=(F.div(F.dot(F.cross(x,e2),O),z),F.div(F.dot(F.cross(e1,x),O),z))
            else:
                z=F.dot(x,O)
                if not z:ok=False;break
                v[a]=(F.div(F.dot(x,e2),z),F.neg(F.div(F.dot(x,e1),z)))
        if not ok:continue
        norm=[F.norm(x) for x in v.values()]
        if None not in norm and len(set(norm))==len(norm):break
    else:raise AssertionError('affine normalization failed')
    assert all(F.det(v[a],v[b])==1 if color[a]==0 else F.det(v[b],v[a])==1 for a,b in g.edges())
    return v


def elation(g,u,F,rng):
    assert F.modulus
    def coset(x):return x&~1
    for _ in range(1000):
        t=rng.randrange(F.q);r={i:F.add(a,F.mul(t,b)) for i,(a,b) in u.items()}
        if not all(r.values()) or any(r[a]==r[b] for a,b in g.edges()):continue
        b={i:x[1] for i,x in u.items()};s={i:F.div(b[i],r[i]) for i in g}
        P={('a',):(0,0)};L={};inc=[]
        for i in g:
            P[('v',i)]=(F.mul(r[i],r[i]),coset(F.mul(r[i],b[i])));L[('a',i)]=(s[i],0)
            inc.extend([(('a',),('a',i)),(('v',i),('a',i))])
        for i,j in g.edges():
            d=F.add(r[i],r[j]);P[('z',i,j)]=(F.mul(r[i],r[j]),coset(F.mul(r[j],b[i])))
            L[('w',i,j)]=(F.div(F.add(b[i],b[j]),d),coset(F.div(r[i],d)))
            inc.extend([(('z',i,j),('a',i)),(('z',i,j),('a',j)),(('z',i,j),('w',i,j)),(('v',i),('w',i,j)),(('v',j),('w',i,j))])
        if len(set(P.values()))!=len(P) or len(set(L.values()))!=len(L):continue
        assert all(F.add(F.add(P[i][1],L[j][1]),F.mul(P[i][0],L[j][0])) in (0,1) for i,j in inc)
        return True
    raise AssertionError('elation lift failed')


def append_path(g,a,b,n):
    k=max(g.nodes,default=-1)+1;nx.add_path(g,[a,*range(k,k+n-1),b])


def main():
    F=Field(1024,0x409);P=Field(10007);rng=Random(55041205)
    # Exact check that the binary quotient is a field.
    assert all(F.mul(x,F.inv(x))==1 for x in range(1,F.q))
    atlas=nx.graph_atlas_g();star=[g for g in atlas if no4(g) and qualifies(g)];cactus=[g for g in atlas if no4(g) and nx.is_bipartite(g) and cactus_core(g)]
    for g in star:assert elation(g,char2_star(g,F,rng),F,rng)
    print('characteristic-two star-core atlas',len(star),'determinant and E embeddings PASS')
    for g in cactus:
        assert elation(g,projective_cactus(g,F,rng),F,rng)
        assert odd_lift(g,projective_cactus(g,P,rng),P.q,rng)
    print('bipartite cactus-core atlas',len(cactus),'projective/determinant and both-family embeddings PASS')
    g=nx.Graph();g.add_edges_from([(0,1),(0,2),(0,3),(4,5),(4,6),(4,7)])
    for a,b,n in [(0,1,2),(1,2,3),(0,0,3),(3,3,5),(1,5,2),(2,6,3),(3,7,5),(4,4,6)]:append_path(g,a,b,n)
    for v in range(8):
        while g.degree(v)<3:g.add_edge(v,max(g)+1)
    assert no4(g) and qualifies(g);assert elation(g,char2_star(g,F,rng),F,rng)
    print('larger char2 star',len(g),g.number_of_edges(),'PASS')
    h=nx.cycle_graph(6);nx.add_cycle(h,[0,6,7,8,9,10]);nx.add_cycle(h,[3,11,12,13,14,15,16,17]);h.add_edges_from([(8,18),(18,19),(18,20)])
    core=list(h);color=nx.bipartite.color(h)
    for a,b in list(combinations(core,2)):
        if color[a]==color[b] and len(set(h[a])&set(h[b]))==0 and rng.random()<0.23:append_path(h,a,b,2)
        elif color[a]!=color[b] and not h.has_edge(a,b) and rng.random()<0.09:append_path(h,a,b,3)
    append_path(h,0,0,6);append_path(h,3,8,4 if color[3]==color[8] else 5)
    for v in core:
        while h.degree(v)<3:h.add_edge(v,max(h)+1)
    assert no4(h) and nx.is_bipartite(h) and cactus_core(h)
    # Larger field for many vertices; check its field arithmetic independently.
    F2=Field(4096,0x1053);assert all(F2.mul(x,F2.inv(x))==1 for x in range(1,F2.q))
    assert elation(h,projective_cactus(h,F2,rng),F2,rng)
    assert odd_lift(h,projective_cactus(h,P,rng),P.q,rng)
    print('larger bipartite cactus',len(h),h.number_of_edges(),'PASS')
if __name__=='__main__':main()
