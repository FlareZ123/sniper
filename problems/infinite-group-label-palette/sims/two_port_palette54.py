"""Exact constructor and literal diagnostics for the two-port support theorem.
Python 3, stdlib; run with assertions enabled. Support is supplied, not found.
Colors 0,1 are markers; 2 is background. Path endpoints are hubs, except
v=None is a fresh pendant leaf. A returning path u=v has length >=3.
"""
from collections import defaultdict, Counter, deque
from dataclasses import dataclass
from itertools import product
from math import gcd
import random

PAIRS=((0,2),(1,2),(0,1))
BG=2

@dataclass(frozen=True)
class Path:
    u:int
    v:int|None
    length:int
    selected:bool

def counts(*cs): return tuple(cs.count(i) for i in range(3))
def root(k,d): return counts(*PAIRS[k], *([BG]*(d-2)))
def unit(p,q): return any(abs(x-y)==1 for x,y in zip(p,q))
def primitive(p,q): return gcd(*(x-y for x,y in zip(p,q)))==1
def inward(p,a): return [c for c in range(3) if unit(p,counts(a,c))]

def fill(p,q,a,b,L):
    """Literal edge word for a hub-hub path, with prescribed endpoint colors."""
    if L==2:
        assert primitive(p,counts(a,b)) and primitive(q,counts(a,b))
        return [a,b]
    A,B=inward(p,a),inward(q,b)
    assert len(A)>=2 and len(B)>=2
    if L==3:
        assert a!=b
        return [a,next(c for c in A if c in B),b]
    if L==4:
        return [a,next(c for c in A if c!=b),next(c for c in B if c!=a),b]
    if L==5:
        c=A[0]; d=next(x for x in B if x!=c)
        return [a,c,next(x for x in range(3) if x not in (a,b)),d,b]
    w=[None]*L; w[0],w[1],w[-2],w[-1]=a,A[0],B[0],b
    for parity in (0,1):
        ids=list(range(parity,L,2))
        for j in range(1,len(ids)-1):
            prev=w[ids[j-1]]
            nxt=w[ids[-1]] if j==len(ids)-2 else None
            w[ids[j]]=next(x for x in range(3) if x not in (prev,nxt))
    return w

def pendant(p,a,L):
    if L==1:
        assert unit(p,counts(a))
        return [a]
    w=[a,inward(p,a)[0]]
    while len(w)<L: w.append(next(x for x in range(3) if x!=w[-2]))
    return w

class DSU:
    def __init__(self,n): self.p=list(range(n));self.sz=[1]*n
    def find(self,u):
        while self.p[u]!=u:
            self.p[u]=self.p[self.p[u]];u=self.p[u]
        return u
    def join(self,u,v):
        u,v=self.find(u),self.find(v)
        if u==v:return
        if self.sz[u]<self.sz[v]:u,v=v,u
        self.p[v]=u;self.sz[u]+=self.sz[v]

def degeneracy_coloring(adj):
    """2-degenerate quotient coloring; arbitrary 3-colorable inputs may supply colors."""
    work={u:set(vs) for u,vs in adj.items()}; ready=deque(u for u,vs in work.items() if len(vs)<=2)
    order=[]
    while ready:
        u=ready.popleft()
        if u not in work or len(work[u])>2:continue
        vs=work.pop(u);order.append((u,vs))
        for v in vs:
            work[v].remove(u)
            if len(work[v])<=2:ready.append(v)
    if work: raise ValueError('quotient is not 2-degenerate; supply a proper coloring')
    col={}
    for u,vs in reversed(order): col[u]=next(k for k in range(3) if k not in {col[v] for v in vs})
    return col

def construct(n,direct,paths,kinds=None):
    """Return graph, literal edge colors and hub profiles.
    kinds, if given, is a list of marker kinds by hub, constant on support groups.
    Raises ValueError for violated theorem hypotheses, not a general R>3 verdict.
    """
    deg=[0]*n; support=[[] for _ in range(n)]; dsu=DSU(n)
    direct=[tuple(sorted(e)) for e in direct]
    assert len(set(direct))==len(direct) and all(0<=u<v<n for u,v in direct)
    for u,v in direct:deg[u]+=1;deg[v]+=1
    for j,p in enumerate(paths):
        assert 0<=p.u<n and p.length>=1
        if p.v is not None:
            assert 0<=p.v<n and p.length>=2 and (p.u!=p.v or p.length>=3)
        if p.selected and p.length<2:raise ValueError('selected direct pendant edge')
        if p.v is not None and p.length==3 and not p.selected:raise ValueError('unselected length-three path')
        deg[p.u]+=1
        if p.v is not None:deg[p.v]+=1
        if p.selected:
            support[p.u].append((j,0))
            if p.v is not None:
                support[p.v].append((j,1)); dsu.join(p.u,p.v)
    if any(len(s)!=2 for s in support):raise ValueError('not exactly two ports per hub')
    group=[dsu.find(u) for u in range(n)]
    adj={g:set() for g in group}
    for u,v in direct:
        if abs(deg[u]-deg[v])==1:continue
        if group[u]==group[v]:raise ValueError('internal bad direct edge')
        adj[group[u]].add(group[v]);adj[group[v]].add(group[u])
    if kinds is None:
        c=degeneracy_coloring(adj);kinds=[c[g] for g in group]
    else:
        assert len(kinds)==n and all(0<=k<3 for k in kinds)
        c={}
        for g,k in zip(group,kinds):
            if g in c and c[g]!=k:raise ValueError('nonuniform support kind')
            c[g]=k
        if any(c[g]==c[h] for g,hs in adj.items() for h in hs):raise ValueError('improper quotient coloring')
    # XOR graph on individual incidence ports. A hub pair of ports differs.
    # A length-2 path forces equality, except at two degree-three endpoints.
    # A length-3 path forces inequality; long paths have no bit relation.
    con=defaultdict(list)
    def xor(x,y,b): con[x].append((y,b));con[y].append((x,b))
    for a,b in support:xor(a,b,1)
    for j,p in enumerate(paths):
        if not p.selected or p.v is None:continue
        if p.length==2 and not (deg[p.u]==deg[p.v]==3):xor((j,0),(j,1),0)
        elif p.length==3:xor((j,0),(j,1),1)
    bit={}
    for start in con:
        if start in bit:continue
        bit[start]=0;todo=[start]
        while todo:
            x=todo.pop()
            for y,b in con[x]:
                value=bit[x]^b
                if y in bit:
                    if bit[y]!=value:raise ValueError('inconsistent rigid support cycle')
                else:bit[y]=value;todo.append(y)
    profiles=[root(k,d) for k,d in zip(kinds,deg)]
    edges={e:BG for e in direct};next_vertex=n
    for j,p in enumerate(paths):
        a=PAIRS[kinds[p.u]][bit[j,0]] if p.selected else BG
        if p.v is None:
            w=pendant(profiles[p.u],a,p.length)
            v=next_vertex;next_vertex+=1
        else:
            b=PAIRS[kinds[p.v]][bit[j,1]] if p.selected else BG
            w=fill(profiles[p.u],profiles[p.v],a,b,p.length);v=p.v
        assert len(w)==p.length and w[0]==a and (p.v is None or w[-1]==b)
        chain=[p.u]+list(range(next_vertex,next_vertex+p.length-1))+[v];next_vertex+=p.length-1
        for x,y,col in zip(chain,chain[1:],w):
            e=tuple(sorted((x,y)));assert x!=y and e not in edges
            edges[e]=col
    literal=[[0]*3 for _ in range(next_vertex)]
    for (u,v),col in edges.items():literal[u][col]+=1;literal[v][col]+=1
    assert [tuple(p) for p in literal[:n]]==profiles
    assert all(unit(literal[u],literal[v]) and primitive(literal[u],literal[v]) for u,v in edges)
    return next_vertex,edges,profiles

def local_checks():
    checks=0
    for k,d in product(range(3),range(2,31)):
        p=root(k,d)
        assert sum(p)==d and unit(p,counts(BG,BG)) and unit(p,counts(BG))
        for a in range(3):assert len(inward(p,a))>=2
        for a,b in product(PAIRS[k],repeat=2):
            assert primitive(p,counts(a,b)) == (a==b or d==3)
            assert unit(p,counts(a,b)) == (a==b or d==3)
        for l,e in product(range(3),range(2,31)):
            q=root(l,e)
            assert unit(p,q)==(k!=l or abs(d-e)==1)
            for a,b in product(range(3),repeat=2):
                if a!=b:
                    w=fill(p,q,a,b,3)
                    assert unit(p,counts(*w[:2])) and unit(q,counts(*w[-2:]))
                    assert all(x!=y for x,y in zip(w,w[2:]));checks+=1
                for length in (4,5,6,7,8,11,20):
                    w=fill(p,q,a,b,length)
                    assert len(w)==length and w[0]==a and w[-1]==b
                    assert unit(p,counts(*w[:2])) and unit(q,counts(*w[-2:]))
                    assert all(x!=y for x,y in zip(w,w[2:]));checks+=1
    # Exhaust every rigid/flexible cycle label sequence through size seven;
    # verify the XOR formula independently by all incidence assignments.
    cyc=0
    for n in range(1,8):
        for tags in product((0,1,2),repeat=n): # same, opposite, flexible
            found=False
            for bs in product((0,1),repeat=n):
                if all(t==2 or ((bs[i] ^ (1^bs[(i+1)%n]))==t) for i,t in enumerate(tags)):
                    found=True;break
            assert found==(2 in tags or tags.count(0)%2==0)
            cyc+=1
    return checks,cyc

def random_case(rng):
    # Each support group is a mixed cycle or a chain with two pendant arms.
    # One-hub cycles are genuine private cycles, not graph loops.
    n=0;paths=[];kinds=[];groups=[]
    for _ in range(rng.randint(1,12)):
        size=rng.randint(1,8);vs=list(range(n,n+size));n+=size
        groups.append(vs);kinds.extend([rng.randrange(3)]*size)
        if rng.randrange(2):
            ls=[rng.choice((2,2,3,4,5,8)) for _ in vs]
            if size==1 and ls[0]==2:ls[0]=3
            if max(ls)<=3 and ls.count(2)%2:ls[ls.index(2)]=3
            paths.extend(Path(u,v,L,True) for u,v,L in zip(vs,vs[1:]+vs[:1],ls))
        else:
            paths.append(Path(vs[0],None,rng.randint(2,7),True))
            paths.extend(Path(u,v,rng.choice((2,3,4,5,9)),True) for u,v in zip(vs,vs[1:]))
            paths.append(Path(vs[-1],None,rng.randint(2,7),True))
    gi={u:i for i,vs in enumerate(groups) for u in vs}
    direct=[(u,v) for u in range(n) for v in range(u+1,n) if kinds[u]!=kinds[v] and rng.random()<0.18]
    for _ in range(rng.randint(0,4*n)):
        u=rng.randrange(n)
        if rng.randrange(3)==0:paths.append(Path(u,None,rng.randint(1,8),False))
        else:
            v=rng.randrange(n);L=rng.choice((2,4,5,6,11))
            if u==v and L==2:L=4
            paths.append(Path(u,v,L,False))
    return n,direct,paths,kinds

def width_two_case(rng):
    # Arbitrary 2-tree direct core plus private triangles/long cycles or arms.
    n=rng.randint(3,60);direct=[(0,1),(0,2),(1,2)]
    for v in range(3,n):
        a,b=rng.choice(direct);direct.extend([(a,v),(b,v)])
    paths=[]
    for u in range(n):
        if rng.randrange(2):paths.append(Path(u,u,rng.randint(3,12),True))
        else:paths.extend([Path(u,None,rng.randint(2,8),True),Path(u,None,rng.randint(2,8),True)])
        for _ in range(rng.randrange(3)):paths.append(Path(u,None,rng.randint(1,8),False))
    return n,direct,paths,None

def main():
    # The formerly rigid odd cycle is accepted exactly when the degree-three
    # exception makes an edge flexible. The three direct pendant edges do so.
    odd=[Path(i,(i+1)%3,2,True) for i in range(3)]
    try:construct(3,[],odd)
    except ValueError as e:assert 'inconsistent' in str(e)
    else:raise AssertionError('rigid odd support cycle accepted')
    construct(3,[],odd+[Path(i,None,1,False) for i in range(3)])
    # A good direct edge inside a support component: degrees differ by one.
    construct(2,[(0,1)],[Path(0,1,2,True),Path(0,1,2,True),Path(0,None,1,False)])
    try:construct(2,[(0,1)],[Path(0,1,2,True),Path(0,1,2,True)])
    except ValueError as e:assert 'internal bad' in str(e)
    else:raise AssertionError('bad internal direct edge accepted')
    l,c=local_checks();print('local word checks',l,'cycle assignments',c,flush=True)
    rng=random.Random(541206);total=Counter()
    for mode,fn,number in [('mixed',random_case,1200),('width2',width_two_case,1000)]:
        for _ in range(number):
            n,d,p,k=fn(rng);N,E,_=construct(n,d,p,k)
            total[mode+'_graphs']+=1;total[mode+'_vertices']+=N;total[mode+'_edges']+=len(E)
    print('PASS',dict(total),flush=True)

if __name__=='__main__':main()
