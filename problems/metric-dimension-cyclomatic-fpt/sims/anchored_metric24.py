#!/usr/bin/env python3
"""Exact reference implementation of the anchored ordered-domain lemma.

This works on a connected 2-core described by its integer-length threads,
fixed marks, and typed/parity-restricted lists for a bounded tuple of optional
marks. It enumerates affine sign cells, NOT the Cartesian product of lists.
The test oracle independently expands the graph and enumerates assignments
and literal BFS distance signatures. No third-party dependencies.
"""
from bisect import bisect_left
from collections import deque
from dataclasses import dataclass
from itertools import combinations, combinations_with_replacement, product
from random import Random
import sys


@dataclass(frozen=True, order=True)
class Aff:
    v: int = -1
    a: int = 0
    b: int = 0

    def __post_init__(self):
        if self.a == 0:
            object.__setattr__(self, 'v', -1)
        elif self.v < 0:
            raise ValueError('nonconstant with no variable')

    def __call__(self, xs):
        return self.b if self.v < 0 else self.a * xs[self.v] + self.b

    def __add__(self, other):
        if isinstance(other, int):
            other = Aff(b=other)
        if self.v >= 0 and other.v >= 0:
            assert self.v == other.v, (self, other)
        return Aff(max(self.v, other.v), self.a + other.a, self.b + other.b)

    __radd__ = __add__

    def __neg__(self):
        return Aff(self.v, -self.a, -self.b)

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return -self + other

    def __mul__(self, n):
        return Aff(self.v, self.a * n, self.b * n)

    __rmul__ = __mul__

    def half(self):
        assert self.a % 2 == 0, self
        return Aff(self.v, self.a // 2, self.b // 2)


@dataclass(frozen=True)
class Unary:
    v: int
    values: tuple

    def __call__(self, xs, domains):
        return self.values[0] if self.v < 0 else self.values[domains[self.v].index(xs[self.v])]


def unary(a, domains):
    if isinstance(a, Unary):
        return a
    if a.v < 0:
        return Unary(-1, (a.b,))
    return Unary(a.v, tuple(a.a * x + a.b for x in domains[a.v]))


def neg(a):
    return not a if isinstance(a, bool) else -a


class OrderedSAT:
    """Finite ordered domains; arbitrary unary predicates and monotone binary
    comparisons. Each clause excludes a whole forbidden threshold orthant."""
    def __init__(self, domains):
        self.domains = domains
        self.n = 0
        self.lits = []
        for d in domains:
            assert d and tuple(sorted(set(d))) == d
            self.lits.append([True] + list(range(self.n + 1, self.n + len(d))) + [False])
            self.n += len(d) - 1
        self.edges = [[] for _ in range(2*self.n)]
        self.rev = [[] for _ in range(2*self.n)]
        self.bad = False
        for L in self.lits:
            for i in range(len(L)-1):
                self.clause(neg(L[i+1]), L[i])

    @staticmethod
    def node(l):
        return 2*(abs(l)-1)+(l<0)

    def clause(self, a, b):
        if a is True or b is True:
            return
        if a is False and b is False:
            self.bad = True
            return
        if a is False:
            a = b
        if b is False:
            b = a
        A, B = self.node(a), self.node(b)
        self.edges[A^1].append(B)
        self.rev[B].append(A^1)
        self.edges[B^1].append(A)
        self.rev[A].append(B^1)

    def forbid(self, v, j):
        L = self.lits[v]
        self.clause(neg(L[j]), L[j+1])

    def comparison(self, f, g, strict=False):
        f, g = unary(f, self.domains), unary(g, self.domains)
        bad = (lambda x,y:x>=y) if strict else (lambda x,y:x>y)
        if f.v == g.v:
            for i,(a,b) in enumerate(zip(f.values,g.values)):
                if bad(a,b):
                    if f.v < 0:
                        self.bad = True
                    else:
                        self.forbid(f.v,i)
            return
        if f.v < 0:
            for j,b in enumerate(g.values):
                if bad(f.values[0],b):
                    self.forbid(g.v,j)
            return
        if g.v < 0:
            for i,a in enumerate(f.values):
                if bad(a,g.values[0]):
                    self.forbid(f.v,i)
            return
        fi = f.values[0] <= f.values[-1]
        gi = g.values[0] <= g.values[-1]
        assert all((a<=b if fi else a>=b) for a,b in zip(f.values,f.values[1:]))
        assert all((a<=b if gi else a>=b) for a,b in zip(g.values,g.values[1:]))
        L,R = self.lits[f.v],self.lits[g.v]
        for i,a in enumerate(f.values):
            for j,b in enumerate(g.values):
                if bad(a,b):
                    extreme_f = L[i] if fi else neg(L[i+1])
                    extreme_g = neg(R[j+1]) if gi else R[j]
                    self.clause(neg(extreme_f),neg(extreme_g))

    def solve(self):
        if self.bad:
            return None
        N=2*self.n
        seen=[False]*N
        order=[]
        for s in range(N):
            if seen[s]:
                continue
            seen[s]=True
            stack=[(s,0)]
            while stack:
                x,i=stack[-1]
                if i==len(self.edges[x]):
                    order.append(x)
                    stack.pop()
                else:
                    y=self.edges[x][i]
                    stack[-1]=(x,i+1)
                    if not seen[y]:
                        seen[y]=True
                        stack.append((y,0))
        comp=[-1]*N
        k=0
        for s in reversed(order):
            if comp[s]>=0:
                continue
            comp[s]=k
            stack=[s]
            while stack:
                for y in self.rev[stack.pop()]:
                    if comp[y]<0:
                        comp[y]=k
                        stack.append(y)
            k+=1
        if any(comp[2*i]==comp[2*i+1] for i in range(self.n)):
            return None
        def truth(l):
            return l if isinstance(l,bool) else comp[self.node(l)]>comp[self.node(l)^1]
        xs=[]
        for d,L in zip(self.domains,self.lits):
            tv=[truth(l) for l in L]
            assert all(a>=b for a,b in zip(tv,tv[1:]))
            xs.append(d[sum(tv)-1])
        return tuple(xs)


@dataclass
class Cell:
    constraints: tuple
    witness: tuple


def feasible(domains, constraints, forbidden=()):
    sat=OrderedSAT(domains)
    for f,g,strict in constraints:
        sat.comparison(f,g,strict)
    for v,j in forbidden:
        sat.forbid(v,j)
    w=sat.solve()
    if w is not None:
        for f,g,strict in constraints:
            a=unary(f,domains)(w,domains)
            b=unary(g,domains)(w,domains)
            assert a<b if strict else a<=b
        assert all(w[v]!=domains[v][j] for v,j in forbidden)
    return w


def refine(domains, cell, comparisons):
    """Incremental sign-cell enumeration. Only feasible cells survive."""
    pairs=sorted(set(tuple(sorted((a,b))) for a,b in comparisons if a!=b))
    # Iterative depth-first enumeration (no dependence on Python recursion depth).
    stack=[(0,cell)]
    while stack:
        i,c=stack.pop()
        if i==len(pairs):
            yield c
            continue
        a,b=pairs[i]
        ua,ub=unary(a,domains),unary(b,domains)
        # Skip comparisons whose sign is globally constant over their domains.
        if max(ua.values)<min(ub.values) or max(ub.values)<min(ua.values) or (len(set(ua.values+ub.values))==1):
            stack.append((i+1,c))
            continue
        branches=[((a,b,True),),((a,b,False),(b,a,False)),((b,a,True),)]
        for extra in branches:
            constraints=c.constraints+extra
            w=feasible(domains,constraints)
            if w is not None:
                stack.append((i+1,Cell(constraints,w)))


@dataclass(frozen=True)
class Mark:
    # A branch mark has t=-1, p=branch number; an open-thread mark has
    # t=thread index and p=the coordinate affine in its own parity variable.
    t: int
    p: Aff
    optional: bool=False


@dataclass(frozen=True)
class Query:
    kind: str # 'branch', 'vertex', 'edge'
    t: int
    lo: int
    hi: int


@dataclass(frozen=True)
class Piece:
    query: Query
    lo: Aff
    hi: Aff
    activated: bool
    lines: tuple # (slope, one-variable affine intercept) per mark


class Core:
    def __init__(self, nbranch, threads, lengths=None):
        self.B=nbranch
        self.threads=tuple(threads)
        self.graph=[[] for _ in range(nbranch)]
        self.vertices=[]
        self.edges=[]
        for u,v,L in threads:
            assert L>=1
            path=[u]
            for _ in range(1,L):
                path.append(len(self.graph))
                self.graph.append([])
            path.append(v)
            self.vertices.append(tuple(path))
            self.edges.append(tuple(zip(path,path[1:])))
            for x,y in zip(path,path[1:]):
                assert x!=y and y not in self.graph[x]
                self.graph[x].append(y)
                self.graph[y].append(x)
        assert all(len(adj)>=2 for adj in self.graph)
        self.dist=[]
        for s in range(len(self.graph)):
            d=[-1]*len(self.graph)
            d[s]=0
            q=deque([s])
            while q:
                x=q.popleft()
                for y in self.graph[x]:
                    if d[y]<0:
                        d[y]=d[x]+1
                        q.append(y)
            assert min(d)>=0
            self.dist.append(d)
        self.lengths=tuple(lengths) if lengths is not None else (0,)*len(self.graph)
        assert len(self.lengths)==len(self.graph) and min(self.lengths)>=0

    def mark_vertex(self,m,w):
        z=m.p(w)
        return z if m.t==-1 else self.vertices[m.t][z]

    def queries(self,mode):
        Q=[]
        if mode!='edge' or max(self.lengths)>0:
            for v in range(self.B):
                Q.append(Query('branch',v,0,0))
            for i,(_,_,L) in enumerate(self.threads):
                if L>1:
                    Q.append(Query('vertex',i,1,L-1))
        if mode!='vertex':
            for i,(_,_,L) in enumerate(self.threads):
                Q.append(Query('edge',i,0,L-1))
        return Q

    def root(self,q,x):
        if q.kind=='branch':
            return ('v',q.t)
        if q.kind=='vertex':
            return ('v',self.vertices[q.t][x])
        return ('e',)+tuple(sorted(self.edges[q.t][x]))

    def endpoint_lines(self,v,m):
        if m.t==-1:
            assert m.p.v<0
            return [Aff(b=self.dist[v][m.p.b])]
        A,B,K=self.threads[m.t]
        return [m.p+self.dist[v][A],K-m.p+self.dist[v][B]]

    def line_options(self,q,m):
        if q.kind=='branch':
            return [(1,b,None) for b in self.endpoint_lines(q.t,m)]
        A,B,L=self.threads[q.t]
        e=int(q.kind=='edge')
        out=[(1,b,None) for b in self.endpoint_lines(A,m)]
        out += [(-1,b+L-e,None) for b in self.endpoint_lines(B,m)]
        if q.t==m.t:
            out.extend([(-1,m.p-e,'left'),(1,-m.p,'right')])
        return out

    def activated(self,q,l,marks,w,mode):
        if mode=='mixed' or q.kind=='edge':
            return False
        root=self.root(q,l(w))
        return any(m.optional and root==('v',self.mark_vertex(m,w)) for m in marks)

    def cap(self,p,x,mode):
        if not (p.query.lo<=x<=p.query.hi):
            return -1
        if mode=='mixed' or p.query.kind=='edge':
            return 0
        v=self.root(p.query,x)[1]
        L=0 if p.activated else self.lengths[v]
        return L-int(mode=='edge')

    def same(self,I,x,J,y):
        return I.query==J.query and x==y

    def literal(self,marks,w,mode):
        S=tuple(self.mark_vertex(m,w) for m in marks)
        A={self.mark_vertex(m,w) for m in marks if m.optional}
        if len(set(S))<2:
            return False
        signatures=set()
        for q in self.queries(mode):
            for x in range(q.lo,q.hi+1):
                r=self.root(q,x)
                if r[0]=='e':
                    base=tuple(min(self.dist[s][r[1]],self.dist[s][r[2]]) for s in S)
                    cap=0
                else:
                    base=tuple(self.dist[s][r[1]] for s in S)
                    cap=0 if mode=='mixed' else (0 if r[1] in A else self.lengths[r[1]])-int(mode=='edge')
                for h in range(cap+1):
                    sig=tuple(z+h for z in base)
                    if sig in signatures:
                        return False
                    signatures.add(sig)
        return True


def cuts_for(core,q,marks,mode):
    cuts={Aff(b=q.lo),Aff(b=q.hi+1)}
    for m in marks:
        lines=core.line_options(q,m)
        for (a,b,_),(c,d,_) in combinations(lines,2):
            if a!=c:
                cut=(d-b).half() if a==1 else (b-d).half()
                cuts.update((cut,cut+1))
        if q.kind!='branch' and q.t==m.t:
            # Direct branch changes here; +1 isolates a vertex activation.
            cuts.update((m.p,m.p+1))
    return tuple(sorted(cuts))


def active_lines(core,q,m,lo,w):
    x,z=lo(w),m.p(w)
    return [(a,b) for a,b,guard in core.line_options(q,m) if guard is None or (guard=='left' and x<z) or (guard=='right' and x>=z)]


def make_pieces(core,Q,C,marks,w,mode):
    P=[]
    comps=[]
    for q,cuts in zip(Q,C):
        selected={}
        for p in cuts:
            v=p(w)
            if q.lo<=v<=q.hi+1:
                selected.setdefault(v,p)
        cuts=[p for _,p in sorted(selected.items())]
        for l,u in zip(cuts,cuts[1:]):
            h=u-1
            assert l(w)<=h(w)
            active=core.activated(q,l,marks,w,mode)
            if active:
                assert l(w)==h(w)
            all_lines=[]
            for m in marks:
                lines=active_lines(core,q,m,l,w)
                # The sum here could contain TWO variables (mark and cut).
                # Compare line values by first cancelling equal slopes or
                # rewriting opposite-slope comparisons as a cut vs crossing.
                for (a,b),(c,d) in combinations(lines,2):
                    if a==c:
                        comps.append((b,d))
                    elif a==1:
                        comps.append((2*l,d-b))
                    else:
                        comps.append((-2*l,d-b))
                all_lines.append(lines)
            P.append((q,l,h,active,all_lines))
    return P,comps


def select_pieces(P,w):
    return [Piece(q,l,h,active,tuple(min(lines,key=lambda ab:ab[0]*l(w)+ab[1](w)) for lines in all_lines)) for q,l,h,active,all_lines in P]


def row_data(I,J,delta):
    rows=[]
    for (a,b),(c,d) in zip(I.lines,J.lines):
        rows.append((-a*c,a*(d-b-delta)))
    e,r=rows[0]
    assert r.v<0
    return rows,e,r


def collision_specs(core,pieces,mode):
    """Return all affine sign comparisons and exact collision predicates."""
    L=0 if mode=='mixed' else max(core.lengths)
    specs=[]
    comps=[]
    for I,J in combinations_with_replacement(pieces,2):
        for delta in range(-L,L+1):
            rows,e,r=row_data(I,J,delta)
            alt=next((v for a,v in rows if a!=e),None)
            eq=[(v,r if a==e else alt) for a,v in rows]
            comps.extend(eq)
            if alt is not None:
                if (r.b+alt.b)%2:
                    continue
                x=(r+alt).half()
                y=e*(r-alt).half()
                # All expressions contain at most one variable each.
                cmp=[(I.lo,x),(x,I.hi),(J.lo,y),(y,J.hi)]
                comps.extend(cmp)
                if I.query==J.query:
                    comps.append((x,y))
                specs.append(('point',I,J,delta,eq,cmp,x,y))
            else:
                if e==1:
                    jlo,jhi=r-J.hi,r-J.lo
                else:
                    jlo,jhi=r+J.lo,r+J.hi
                comps.extend(((I.lo,jlo),(I.hi,jhi)))
                specs.append(('range',I,J,delta,eq,jlo,jhi,e,r))
    return comps,specs


def forbid_collisions(core,domains,cell,specs,mode):
    constraints=list(cell.constraints)
    forbidden=[]
    w=cell.witness
    for spec in specs:
        kind,I,J,delta,eq,*data=spec
        if any(a(w)!=b(w) for a,b in eq):
            continue
        i,j=max(delta,0),max(-delta,0)
        if kind=='point':
            cmp,x,y=data
            if any(a(w)>b(w) for a,b in cmp) or core.same(I,x(w),J,y(w)):
                continue
            v=max(x.v,y.v)
            assert x.v in (-1,v) and y.v in (-1,v)
            if v<0:
                if core.cap(I,x(w),mode)>=i and core.cap(J,y(w),mode)>=j:
                    return None
                continue
            for k,z in enumerate(domains[v]):
                ws=list(w)
                ws[v]=z
                # The cap function is valid even outside the full type domain;
                # interval membership is separately guaranteed on this cell.
                if core.cap(I,x(ws),mode)>=i and core.cap(J,y(ws),mode)>=j:
                    forbidden.append((v,k))
        else:
            jlo,jhi,e,r=data
            lo=max((I.lo,jlo),key=lambda a:a(w))
            hi=min((I.hi,jhi),key=lambda a:a(w))
            A=[]
            for x in range(I.query.lo,I.query.hi+1):
                y=e*(r.b-x)
                if (core.cap(I,x,mode)>=i and core.cap(J,y,mode)>=j and not core.same(I,x,J,y)):
                    A.append(x)
            # Strictly greater than every possible upper bound in this cell.
            U=unary(hi,domains)
            sentinel=max(max(U.values),I.query.hi)+1
            def next_at(x):
                k=bisect_left(A,x)
                return A[k] if k<len(A) else sentinel
            V=unary(lo,domains)
            nxt=Unary(V.v,tuple(next_at(x) for x in V.values))
            constraints.append((U,nxt,True))
    return feasible(domains,tuple(constraints),forbidden)


def solve(core,marks,domains,mode):
    assert marks and marks[0].p.v<0 and mode in ('vertex','edge','mixed')
    domains=tuple(domains)
    w=tuple(d[0] for d in domains)
    # Require two distinct projected marks by guessing a pair. With fixed
    # anchor, it suffices to guess any other mark distinct from it.
    anchor=core.mark_vertex(marks[0],w)
    anchor_type=marks[0].t
    for m in marks[1:]:
        if m.t!=anchor_type or (m.t==anchor_type and m.p.v<0 and m.p.b!=marks[0].p.b):
            initial=[Cell((),w)]
            break
    else:
        initial=[]
        for m in marks[1:]:
            if m.t==anchor_type:
                a=marks[0].p
                for con in (((m.p,a,True),),((a,m.p,True),)):
                    z=feasible(domains,con)
                    if z is not None:
                        initial.append(Cell(con,z))
    Q=core.queries(mode)
    C=[cuts_for(core,q,marks,mode) for q in Q]
    comps=[pair for cuts in C for pair in combinations(cuts,2)]
    for c0 in initial:
        for c1 in refine(domains,c0,comps):
            P,c2comps=make_pieces(core,Q,C,marks,c1.witness,mode)
            for c2 in refine(domains,c1,c2comps):
                pieces=select_pieces(P,c2.witness)
                c3comps,specs=collision_specs(core,pieces,mode)
                for c3 in refine(domains,c2,c3comps):
                    z=forbid_collisions(core,domains,c3,specs,mode)
                    if z is not None:
                        assert core.literal(marks,z,mode), (marks,domains,z,mode)
                        return z
    return None


def test_ordered(rng,ncases=300):
    for _ in range(ncases):
        k=rng.randrange(1,5)
        D=tuple(tuple(sorted(rng.sample(range(-4,7),rng.randrange(1,7)))) for _ in range(k))
        cons=[]
        for _ in range(rng.randrange(1,10)):
            fs=[]
            for _ in range(2):
                v=rng.randrange(k)
                vals=sorted(rng.randrange(-6,7) for _ in D[v])
                if rng.randrange(2):
                    vals.reverse()
                fs.append(Unary(v,tuple(vals)))
            cons.append((*fs,bool(rng.randrange(2))))
        forbidden=[(v,j) for v,d in enumerate(D) for j in range(len(d)) if rng.randrange(5)==0]
        good=lambda x: all((f(x,D)<g(x,D) if strict else f(x,D)<=g(x,D)) for f,g,strict in cons) and all(x[v]!=D[v][j] for v,j in forbidden)
        oracle=next((x for x in product(*D) if good(x)),None)
        result=feasible(D,cons,forbidden)
        assert (result is None)==(oracle is None)
        if result is not None:
            assert good(result)
    print('ordered-domain CSP:',ncases,'exact random cases',flush=True)


def test_graphs(rng,ncases=48):
    graphs=[(1,[(0,0,5)]),(1,[(0,0,7)]),(2,[(0,1,3),(0,1,4),(0,1,2)]),(2,[(0,0,4),(1,1,4),(0,1,3)]),(3,[(0,1,2),(1,2,2),(2,0,3),(0,2,1)])]
    checks=0
    yes=0
    for it in range(ncases):
        B,T=graphs[it%len(graphs)]
        g0=Core(B,T)
        mode=('vertex','edge','mixed')[(it//len(graphs))%3]
        lengths=tuple(rng.randrange(4) if mode!='mixed' else 0 for _ in g0.graph)
        # Include many zero caps and irregular arrays, including activations.
        core=Core(B,T,lengths)
        fixed=[Mark(-1,Aff(b=rng.randrange(B)),False)]
        if rng.randrange(2):
            j=rng.choice([j for j,t in enumerate(T) if t[2]>1])
            fixed[0]=Mark(j,Aff(b=rng.randrange(1,T[j][2])),bool(rng.randrange(2)))
        if rng.randrange(3)==0:
            fixed.append(Mark(-1,Aff(b=rng.randrange(B)),False))
        marks=list(fixed)
        D=[]
        for _ in range(rng.randrange(1,3)):
            if rng.randrange(5)==0:
                marks.append(Mark(-1,Aff(b=rng.randrange(B)),True))
            else:
                j=rng.randrange(len(T));K=T[j][2]
                if K==1:
                    marks.append(Mark(-1,Aff(b=rng.randrange(B)),True));continue
                p=rng.randrange(1,K)%2
                vals=tuple((z-p)//2 for z in range(1,K) if z%2==p and rng.randrange(4)!=0)
                if not vals:
                    vals=tuple((z-p)//2 for z in range(1,K) if z%2==p)
                assert vals
                marks.append(Mark(j,Aff(len(D),2,p),True));D.append(vals)
        oracle=next((x for x in product(*D) if core.literal(marks,x,mode)),None)
        out=solve(core,marks,D,mode)
        assert (out is None)==(oracle is None),(B,T,lengths,marks,D,mode,oracle,out)
        yes+=out is not None
        checks+=1
        if (it+1)%12==0:
            print('graph list feasibility:',it+1,'/',ncases,'yes',yes,flush=True)
    print('graph list feasibility:',checks,'exact BFS/product comparisons,',yes,'feasible',flush=True)


if __name__=='__main__':
    rng=Random(240615)
    test_ordered(rng)
    test_graphs(rng,int(sys.argv[1]) if len(sys.argv)>1 else 48)
