#!/usr/bin/env python3
"""Independent exact response closure, plus literal two-root constructors.
No external dependencies. Run with Python 3.
"""
from dataclasses import dataclass
from itertools import product
from functools import reduce
from random import Random

BITS=range(2); RES=range(4); STATES=list(product(BITS,RES))
I=tuple(1<<j for j in range(8))
@dataclass(frozen=True)
class Cell:
    eq:int=0; op:int=1; el:int=0; er:int=0; cl:int=0; cr:int=0
    def kind(self):
        if self.op==0 and self.el==self.er==0 and (self.cl-self.cr)%2==0:return 'locked'
        if self.eq==0 and self.op==1 and self.el==self.er==0:return 'basic'
        return 'free'
    def sigma(self):return (1+self.op+self.el+self.er)%2
    def Bsum(self):return (self.el+self.er+self.cl+self.cr)%2
    def pairs(self,a,b):
        assert (self.eq+self.op)%2==1
        C=(1+self.eq+self.op)//2
        for p,E,N,L,R in product(BITS,range(self.eq+1),range(self.op+1),range(self.el+1),range(self.er+1)):
            x=(a+C+p+E+N+self.el+2*(L+self.cl))%4
            y=(b+C+p+E+self.op-N+self.er+2*(R+self.cr))%4
            if x!=y:yield x,y,(p,E,N,L,R)
    def relation(self):
        return tuple(sum(1<<j for j,(b,y) in enumerate(STATES) if any(x!=U and yy==y for x,yy,_ in self.pairs(a,b))) for a,U in STATES)

def compose(A,B):return tuple(reduce(int.__or__,(B[j] for j in range(8) if row>>j&1),0) for row in A)
def response(A,a,U,b,V):return any(A[4*a+U]>>(4*b+y)&1 for y in RES if y!=V)
def relation(cs):
    A=I
    for c in cs:A=compose(A,c.relation())
    return A

def expected(cs,a,U,b,V):
    ks=[c.kind() for c in cs]
    if all(k=='locked' for k in ks):return (a^b)==len(cs)%2
    if 'free' in ks or 'locked' in ks:return True
    if len(cs)==1:
        return any(x!=U and y!=V for x,y,_ in cs[0].pairs(a,b))
    matched=all((x.cr-y.cl)%2==0 for x,y in zip(cs,cs[1:]))
    return not (matched and U==(a+2+2*cs[0].cl)%4 and V==(b+2+2*cs[-1].cr)%4)

def check_closure():
    # Finite residue types are complete: 3 and 4 equal/complementary
    # paths are the two saturated parity classes; 1,2 equal private
    # cycles are the two saturated parity classes; fixed cycles mod 2.
    types=[Cell(*x) for x in product(range(5),range(5),range(3),range(3),BITS,BITS) if (x[0]+x[1])%2]
    types2={}
    for c in types:
        A=c.relation()
        for (a,U),(b,V) in product(STATES,repeat=2):
            v=response(A,a,U,b,V)
            if c.kind()=='locked':assert v==bool(a^b)
            if c.kind()=='free':assert v
            if c.kind()=='basic' and U%2!=a and V%2!=b:
                assert v or response(A,a,(U+2)%4,b,(V+2)%4)
        types2[(A,c.kind(),c.cl%2,c.cr%2)]=c
    # Track structural response class along with the exact 8x8 relation.
    # Closure stops only when every newly generated state has been processed.
    def key(cs):
        ks=[c.kind() for c in cs]
        if all(k=='locked' for k in ks):return ('L',len(cs)%2)
        if 'free' in ks or 'locked' in ks:return ('F',)
        if len(cs)==1:return ('B1',cs[0].cl%2,cs[0].cr%2)
        return ('B',all((x.cr-y.cl)%2==0 for x,y in zip(cs,cs[1:])),cs[0].cl%2,cs[-1].cr%2)
    D={(I,('empty',)):[]}; queue=list(D)
    for A,k in queue:
        cs=D[(A,k)]
        for (B,_,_,_),c in types2.items():
            cc=cs+[c]; C=compose(A,B); kk=key(cc)
            if (C,kk) in D:continue
            D[(C,kk)]=cc;queue.append((C,kk))
            for (a,U),(b,V) in product(STATES,repeat=2):assert response(C,a,U,b,V)==expected(cc,a,U,b,V),(cc,a,U,b,V)
    print('finite residue types',len(types),'relation/flag generators',len(types2),'complete closure states',len(D))

class Graph:
    def __init__(self):self.n=2;self.edges={}
    def vertex(self):v=self.n;self.n+=1;return v
    def edge(self,u,v,z):
        assert u!=v
        e=tuple(sorted((u,v)));assert e not in self.edges
        self.edges[e]=z
    def wire(self,u,v,length,z,second=0):
        path=[u]+[self.vertex() for _ in range(length-1)]+[v]
        seq=[z,second,1-z,1-second]
        for k in range(length):self.edge(path[k],path[k+1],seq[k%4])
    def check(self):
        ds=[0]*self.n;W=[0]*self.n
        for (u,v),z in self.edges.items():
            ds[u]+=1;ds[v]+=1;W[u]+=1+2*z;W[v]+=1+2*z
        assert all((W[u]-W[v])%8 for u,v in self.edges)
        # Elementary test: same-parity graph is bipartite, and its even
        # components force total color parity to be independent of orientation.
        adj=[[] for _ in ds]
        for u,v in self.edges:
            if ds[u]%2==ds[v]%2:adj[u].append(v);adj[v].append(u)
        color=[None]*self.n;sizes=[]
        for u in range(self.n):
            if color[u]!=None:continue
            color[u]=0;q=[u]
            for v in q:
                for w in adj[v]:
                    if color[w]==None:color[w]=1-color[v];q.append(w)
                    else:assert color[w]!=color[v]
            sizes.append(len(q))
        assert all(s%2==0 for s in sizes)
        assert sum(color)%2==0
        assert sum(d//2 for d in ds)%2==1 # the intended parity-bad regime
        return self.n,len(self.edges)

def solve_chain(cs,a,U,b,V):
    # DP with predecessor witnesses, not exponential in the chain length.
    states={(a,U):[]}
    for c in cs:
        new={}
        for (t,T),path in states.items():
            for z in BITS:
                for x,y,witness in c.pairs(t,z):
                    if x!=T:new.setdefault((z,y),path+[(t,z,witness)])
        states=new
    for (z,y),path in states.items():
        if z==b and y!=V:return path
    return None

def add_chain(g,u,v,cs,a,U,b,V):
    ans=solve_chain(cs,a,U,b,V)
    assert ans is not None,(cs,a,U,b,V)
    before=u
    for j,(c,(t,z,(p,E,N,L,R))) in enumerate(zip(cs,ans)):
        x,y=g.vertex(),g.vertex()
        g.edge(before,x,t);g.edge(x,y,p)
        for k in range(c.eq):g.wire(x,y,5,int(k<E))
        for k in range(c.op):g.wire(x,y,3,int(k<N))
        for k in range(c.el):g.wire(x,x,5,int(k<L))
        for k in range(c.er):g.wire(y,y,5,int(k<R))
        for _ in range(c.cl):g.wire(x,x,3,0)
        for _ in range(c.cr):g.wire(y,y,3,0)
        before=y
    g.edge(before,v,b)

def sigma(cs):return sum(c.sigma() for c in cs)%2

def construct(branches):
    # branches=(u,v,cells), direct genuine edge is a separate crossing.
    n=1+sum(u!=v for u,v,_ in branches)
    L=[sum(u==v==i for u,v,_ in branches) for i in BITS]
    assert n>=3 and n%2==1 and L[0]%2==L[1]%2
    assert all((cs is None and u==v) or (u!=v and sigma(cs)==0) for u,v,cs in branches)
    assert sum(c.Bsum() for _,_,cs in branches if cs is not None for c in cs)%2==1
    special=next(i for i,(_,_,cs) in enumerate(branches) if cs is not None and any(c.kind()!='locked' for c in cs))
    u,v,cs=branches[special];m=(n-1)//2
    for c0 in BITS:
        c=[c0,1-c0]
        qpar=(m+1)%2 if u!=v else (m+1-c[u])%2
        cap=n-1 if u!=v else n
        for q in (qpar,qpar+2):
            assert q<=cap
            common=[1]*q+[0]*(cap-q)
            genuine=common.pop();ends=[]
            for i,(x,y,cc) in enumerate(branches):
                if i==special:a,b=1-c[x],1-c[y]
                elif x!=y:a=b=common.pop()
                else:a,b=0,1
                ends.append((a,b))
            r=[genuine,genuine]
            for (x,y,_),(a,b) in zip(branches,ends):r[x]+=a;r[y]+=b
            U=[(m+L[i]+r[i])%4 for i in BITS]
            assert U[0]%2==c[0] and U[1]%2==c[1]
            if any(cc is not None and solve_chain(cc,a,U[x],b,U[y]) is None for (x,y,cc),(a,b) in zip(branches,ends)):continue
            g=Graph();g.edge(0,1,genuine)
            for (x,y,cc),(a,b) in zip(branches,ends):
                if cc is None:g.wire(x,x,3,a)
                else:add_chain(g,x,y,cc,a,U[x],b,U[y])
            return g.check()
    raise AssertionError(('construction failed',branches))

def literal_tests():
    rng=Random(108)
    # A basic single-cell parity switch: l=1, r=0, with a locked even chain.
    cases=[[(0,1,[Cell(cl=1)]),(0,1,[Cell(eq=1,op=0)]*2)]]
    for _ in range(160):
        n=rng.choice([3,5,7]);l0=rng.randrange(4);l1=rng.randrange(4)*2+l0%2
        endpoints=[(0,1)]*(n-1)+[(0,0)]*l0+[(1,1)]*l1
        branches=[]
        for u,v in endpoints:
            if u==v:
                branches.append((u,v,None));continue
            while True:
                cc=[]
                for _ in range(rng.randrange(1,5)):
                    h,k=rng.choice([(0,1),(1,0),(2,1),(1,2),(0,3),(3,0)])
                    cc.append(Cell(h,k,rng.randrange(2),rng.randrange(2),rng.randrange(2),rng.randrange(2)))
                if sigma(cc)==int(u==v):break
            branches.append((u,v,cc))
        if sum(c.Bsum() for _,_,cs in branches if cs is not None for c in cs)%2==0:
            u,v,cc=branches[0];c=cc[0]
            cc[0]=Cell(c.eq,c.op,c.el,c.er,1-c.cl,c.cr)
        cases.append(branches)
    counts=[construct(b) for b in cases]
    print('literal elementary-feasible parity-bad graphs',len(counts),'vertices',sum(x for x,y in counts),'edges checked',sum(y for x,y in counts),'first fixture',counts[0])

if __name__=='__main__':check_closure();literal_tests()
