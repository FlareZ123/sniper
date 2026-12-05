#!/usr/bin/env python3
"""Exact two-upper-layer quotient and one-exception constructive theorem.

Standalone, Python 3 standard library. All sets are integer bit masks; lattice
rows are intersection-closed ground-set masks, with an explicit sentinel top
when using simplicial complexes. All original word guards are replayed.
"""
from collections import deque
from itertools import combinations
import random


def bits(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x^=b


def masks(n):
    return range(1<<n)


class Game:
    def __init__(self,F):
        self.F=tuple(sorted(set(F),key=lambda x:(x.bit_count(),x)))
        assert self.F[0]==0
        Fset=set(self.F)
        assert all(a&b in Fset for a in self.F for b in self.F)
        self.rows=self.F[1:]; self.n=len(self.rows); self.U=self.n-1
        self.full=(1<<self.n)-1
        self.up=[sum(1<<j for j,y in enumerate(self.rows) if x&y==x)
                 for x in self.rows]
        self.down=[sum(1<<j for j,y in enumerate(self.rows) if x&y==y)
                   for x in self.rows]
        self.c=[]
        for i in range(self.n):
            self.c.append(1-sum(self.c[j] for j in bits(self.down[i]^(1<<i))))
        self.q=[0]*self.n; self.q[-1]=1
        for i in range(self.n-2,-1,-1):
            self.q[i]=-sum(self.q[j] for j in bits(self.up[i]^(1<<i)))
        self.allowed=sum(1<<i for i in range(self.n) if self.c[i])
        self.coatoms=sum(1<<i for i in range(self.U) if self.up[i].bit_count()==2)

    def reachable(self):
        found={0}; Q=[0]
        for s in Q:
            for i in bits(self.allowed):
                c=self.up[i]
                if s&c in (0,c):
                    t=s^c
                    if t not in found: found.add(t); Q.append(t)
        return found


class Quotient:
    def __init__(self,g):
        assert g.c[g.U]==0
        self.g=g; self.B=g.coatoms&g.allowed; self.m=self.B.bit_count()
        assert self.m
        R=g.full^self.B^(1<<g.U)
        self.E=sum(1<<i for i in bits(R&g.allowed)
                   if g.up[i]&R==1<<i and g.up[i]&self.B)
        self.P=R^self.E
        self.A=sum(1<<i for i in bits(self.P) if g.down[i]&self.P==1<<i)
        self.d=[(u&self.B).bit_count() for u in g.up]
        self.k={i:self.d[i]-1 for i in bits(self.E)}
        self.w={i:-g.q[i] for i in bits(self.P)}
        assert all(g.q[i]==k for i,k in self.k.items())
        self.K=sum(self.k.values()); self.M=[self.m-d for d in self.d]
        self.Kx=[self.K-sum(self.k[e] for e in bits(u&self.E)) for u in g.up]
        self.cover=all(self.d[i]>=1 for i in bits(g.allowed))
        assert self.K-self.W(self.P)==self.m-1
        self.state=0; self.word=[]; self.core_moves=0

    def W(self,S): return sum(self.w[i] for i in bits(S))
    def Z(self,T): return sum(self.k[i] for i in bits(T))
    def node(self,state):
        S=state&self.P; A=state&self.E; t=self.Z(A)-self.W(S)
        if 0<=t<self.m: return (S,None,0)
        assert t in (-1,self.m)
        return (S,A,t)

    def feasible(self,S): return -(self.m-1)<=self.W(S)<=self.K

    def choose(self,allowed,lo,hi):
        assert lo<=hi and hi>=0
        if lo<=0: return 0
        z=0; out=0
        for i in bits(allowed):
            z+=self.k[i];out|=1<<i
            if z>=lo:
                assert z<=hi,(z,lo,hi)
                return out
        raise AssertionError((lo,hi,allowed))

    def subsets_with_sum(self,weight):
        """Only used for the genuine extreme nodes, never for central edges."""
        es=list(bits(self.E))
        for j in masks(len(es)):
            A=sum(1<<es[i] for i in bits(j))
            if self.Z(A)==weight: yield A

    def neighbors(self,node):
        S,A,t=node; g=self.g; W=self.W(S)
        for x in bits(self.P&g.allowed):
            D=g.up[x]&self.P; J=g.up[x]&self.E
            if S&D not in (0,D): continue
            pos=(S&D==0); L=S if pos else S^D; H=L^D
            W0=self.W(L)
            if self.d[x]:
                if A is None and -self.M[x]<=W0<=self.Kx[x]:
                    yield ((H if pos else L,None,0),x,pos)
                continue
            assert J==0
            # Positive d=0 edge: central -> lower extreme, central -> central,
            # or upper extreme -> central. Reverse edges are the same undirected edges.
            if A is None:
                if self.m>=2 and -(self.m-1)<=W0<=self.K-1:
                    yield ((H if pos else L,None,0),x,pos)
                if not self.cover:
                    if pos:
                        for B in self.subsets_with_sum(W0): yield ((H,B,-1),x,True)
                    else:
                        for B in self.subsets_with_sum(W0+self.m): yield ((L,B,self.m),x,False)
            elif (pos and t==self.m) or (not pos and t==-1):
                yield ((H if pos else L,None,0),x,pos)

    def bfs(self):
        start=(0,None,0);prev={start:None};Q=[start]
        for s in Q:
            for t,x,pos in self.neighbors(s):
                if t not in prev: prev[t]=(s,x,pos);Q.append(t)
        return prev

    def emit(self,x,pos):
        g=self.g; u=g.up[x]
        assert g.allowed>>x&1
        assert self.state&u==(0 if pos else u),(g.F,self.state,x,pos)
        self.state^=u;self.word.append((x,pos))
        assert sum(g.q[i] for i in bits(self.state))==0

    def balance(self): return self.Z(self.state&self.E)-self.W(self.state&self.P)

    def prepare_B(self,incident,pos):
        """Set top and incident B bits all absent/present inside a central fiber."""
        u=bool(self.state>>self.g.U&1); desired=not pos
        if u!=desired:
            available=self.B&~self.state if not u else self.B&self.state
            assert available
            self.emit(next(bits(available)),not u)
        bad=incident&self.state if pos else incident&~self.state
        for x in bits(bad):
            other=(self.B&~incident&~self.state if pos else self.B&~incident&self.state)
            assert other
            y=next(bits(other))
            if pos: self.emit(y,True);self.emit(x,False)
            else: self.emit(y,False);self.emit(x,True)
        assert bool(self.state>>self.g.U&1)==desired
        assert self.state&incident==(0 if pos else incident)

    def exchange_E(self,target):
        """Connect any two central representatives of the same P subset."""
        assert 0<=self.balance()<self.m
        assert 0<=self.Z(target)-self.W(self.state&self.P)<self.m
        while self.state&self.E!=target:
            cur=self.state&self.E;t=self.balance()
            for x in bits(cur^target):
                pos=bool(target>>x&1);k=self.k[x]
                if 0<=t+(k if pos else -k)<self.m:
                    self.prepare_B(self.g.up[x]&self.B,pos);self.emit(x,pos);break
            else: raise AssertionError('central exchange disconnected')

    def core(self,x,pos,target=None):
        g=self.g;src=self.node(self.state)
        S=self.state&self.P;D=g.up[x]&self.P;J=g.up[x]&self.E
        assert S&D==(0 if pos else D)
        L=S if pos else S^D;W0=self.W(L)
        if target is None: target=(S^D,None,0)
        if self.d[x]:
            assert src[1] is None and target==(S^D,None,0) and -self.M[x]<=W0<=self.Kx[x]
        else:
            assert any(z==target and y==x and p==pos for z,y,p in self.neighbors(src))
        if self.d[x]:
            z=self.choose(self.E&~J,W0,W0+self.M[x])
            self.exchange_E(z if pos else z|J)
            self.prepare_B(g.up[x]&self.B,pos);self.emit(x,pos)
        elif src[1] is not None:
            self.emit(x,pos)
        elif target[1] is not None:
            self.exchange_E(target[1]);self.prepare_B(0,pos);self.emit(x,pos)
        else:
            z=self.choose(self.E,W0+1,W0+self.m-1)
            self.exchange_E(z);self.prepare_B(0,pos);self.emit(x,pos)
        assert self.node(self.state)==target
        self.core_moves+=1

    def finish(self):
        assert self.state&self.P==self.P
        self.exchange_E(self.E)
        if self.state!=self.g.full:
            assert not(self.state>>self.g.U&1)
            missing=self.B&~self.state
            assert missing.bit_count()==1
            self.emit(next(bits(missing)),True)
        assert self.state==self.g.full
        return self.word

    def replay_bfs(self,prev):
        goal=(self.P,None,0)
        if goal not in prev:return False
        path=[];t=goal
        while prev[t] is not None:
            s,x,pos=prev[t];path.append((x,pos,t));t=s
        for x,pos,t in reversed(path): self.core(x,pos,t)
        self.finish();return True

    def one_exception(self):
        """All-rank theorem: at most one nonminimal P row of nonzero weight."""
        assert self.g.allowed==self.g.full^(1<<self.g.U)
        exc=[i for i in bits(self.P&~self.A) if self.w[i]]
        assert len(exc)<=1
        y=exc[0] if exc else None;h=self.w[y] if exc else 0
        # All other nonminimal core coordinates have zero upper Mobius weight.
        inside=lambda a: y is not None and bool(self.g.up[a]>>y&1)
        def interval(a):
            lo,hi=-self.M[a],self.Kx[a]
            return (lo,hi) if inside(a) or y is None else (lo-max(h,0),hi-min(h,0))
        atoms=list(bits(self.A));T=sum(self.w[a] for a in atoms)
        for a in atoms:
            lo,hi=interval(a)
            assert lo<=0<=hi and lo<=T-self.w[a]<=hi
            assert all(lo<=self.w[b]<=hi for b in atoms if b!=a)
        if y is not None:
            assert -self.M[y]<=T<=self.Kx[y]
            assert all(-self.M[y]<=self.w[a]<=self.Kx[y] for a in atoms)
        left=set(atoms);W0=0
        def plain_toggle(r,pos): self.core(r,pos)
        def set_pattern(Q,target,op):
            # Singleton preparation on an induced poset Q; op toggles a uniform upset.
            def single(r):
                strict=(self.g.up[r]&Q)^(1<<r)
                old=self.state&strict; pos=not bool(self.state>>r&1)
                # Adding needs upper bits absent; subtracting needs all present.
                desired=0 if pos else strict
                for q in reversed(list(bits((self.state&strict)^desired))):
                    single(q)
                op(r,pos)
                for q in reversed(list(bits((self.state&strict)^old))):
                    single(q)
            # A singleton operation changes exactly one bit in Q.
            for r in reversed(list(bits((self.state&Q)^target))): single(r)
            assert self.state&Q==target
        def set_y(b):
            if y is None: assert not b;return
            if bool(self.state>>y&1)==b:return
            assert -self.M[y]<=W0<=self.Kx[y]
            Q=(self.g.up[y]&self.P)^(1<<y)
            old=self.state&Q
            set_pattern(Q,0 if b else Q,plain_toggle)
            self.core(y,b)
            set_pattern(Q,old,plain_toggle)
        def neutral_without_y(r,pos):
            hit=y is not None and bool(self.g.up[r]>>y&1)
            if hit:set_y(not pos)
            self.core(r,pos)
            if hit:set_y(False)
        while left:
            zeros=[a for a in left if self.w[a]==0]
            plus=[a for a in left if self.w[a]>0];minus=[a for a in left if self.w[a]<0]
            if zeros:a=min(zeros)
            elif plus and minus:a=min(plus if W0<=0 else minus)
            else:a=min(left)
            lo,hi=interval(a);assert lo<=W0<=hi
            if y is not None:assert -self.M[y]<=W0<=self.Kx[y]
            Q=(self.g.up[a]&self.P)^(1<<a)
            if inside(a):
                set_y(False);Q^=1<<y
                set_pattern(Q,0,neutral_without_y)
            else:
                if y is not None:
                    b=not(-self.M[a]<=W0<=self.Kx[a])
                    assert -self.M[a]<=W0+int(b)*h<=self.Kx[a]
                    set_y(b)
                set_pattern(Q,0,plain_toggle)
            self.core(a,True);W0+=self.w[a];left.remove(a)
            assert W0==sum(self.w[i] for i in bits(self.state&self.A))
        set_y(y is not None)
        assert self.state&self.P==self.P
        return self.finish()


def closure(seed,n):
    F={0,(1<<n)-1,*seed}
    while True:
        H=F|{x&y for x in F for y in F}
        if H==F:return F
        F=H


def complex_lattice(facets):
    F={0};ground=0
    for f in facets:
        ground|=f;s=f
        while s:F.add(s);s=(s-1)&f
    F.add(ground|(1<<ground.bit_length()))
    return F


def simplex_facets(n,k):return [sum(1<<i for i in I) for I in combinations(range(n),k)]


def adjust_chi(facets):
    F=complex_lattice(facets);U=max(F,key=int.bit_count);n=U.bit_length()
    chi=sum((-1)**(x.bit_count()+1) for x in F if x not in (0,U))
    while chi<1:facets.append(1<<n);n+=1;chi+=1
    while chi>1:
        a,b,c=(1<<i for i in range(n,n+3));n+=3
        facets.extend((a|b,b|c,c|a));facets.append(1<<n);n+=1
        # An isolated cycle has chi 0; to lower chi use two triangles' 1-skeletons
        # joined at one vertex (wedge of two cycles, chi=-1).
        facets.pop();d,e=(1<<i for i in range(n,n+2));n+=2
        facets.extend((a|d,d|e,e|a));chi-=1
    return facets


def neutralize(facets,keep=None):
    """Attach s*H along each old nonminimal core s whose upper mu is nonzero.
    H isolated vertices (positive chi) or disjoint wedge-of-two-cycles (negative).
    All new nonneutral rows outside old faces lie in the two upper layers.
    """
    g=Game(complex_lattice(facets));q=Quotient(g)
    n=max(g.F).bit_length();facets=list(facets)
    for i in bits(q.P&~q.A):
        s=g.rows[i];delta=-g.q[i]
        if s==keep:continue
        for _ in range(max(delta,0)):
            facets.append(s|(1<<n));n+=1
        for _ in range(max(-delta,0)):
            a,b,c,d,e=(1<<j for j in range(n,n+5));n+=5
            facets.extend(s|edge for edge in (a|b,b|c,c|a,a|d,d|e,e|a))
    return facets


def test():
    rng=random.Random(741629);families=set()
    for n in range(1,5):
        for j in masks((1<<n)-2):
            # n=4 has 16384 input families, dedup closed lattices.
            F=closure([i+1 for i in bits(j)],n)
            families.add(tuple(sorted(F)))
    for _ in range(2000):
        n=rng.randrange(4,9)
        F=closure([rng.randrange(1<<n) for _ in range(rng.randrange(3,14))],n)
        if len(F)<=19:families.add(tuple(sorted(F)))
    compared=fullstates=nodes=extreme=without_cover=won=lost=0
    examples=[]
    for F in sorted(families):
        g=Game(F)
        if g.c[g.U] or not(g.allowed&g.coatoms):continue
        q=Quotient(g);actual=g.reachable();prev=q.bfs()
        projected={q.node(s) for s in actual}
        assert projected==set(prev),(F,projected^set(prev))
        yes=q.replay_bfs(prev)
        assert yes==(g.full in actual)
        compared+=1;fullstates+=len(actual);nodes+=len(prev)
        extreme+=sum(x[1] is not None for x in prev)
        without_cover+=not q.cover;won+=yes;lost+=not yes
        if any(x[1] is not None for x in prev) and len(examples)<3:examples.append(F)
    print('quotient exact',compared,fullstates,nodes,'extreme nodes',extreme,
          'without cover',without_cover,'wins/losses',won,lost,'extreme examples',examples,flush=True)
    count=mx=mxcore=exc_count=0;large=[]
    for _ in range(500):
        n=rng.randrange(4,9);facets=[]
        for _ in range(rng.randrange(2,10)):
            f=rng.randrange(1,1<<n)
            if f.bit_count()<=5:facets.append(f)
        if not facets:continue
        g=Game(complex_lattice(adjust_chi(facets)))
        q=Quotient(g);exc=[i for i in bits(q.P&~q.A) if q.w[i]]
        if len(exc)>1:continue
        q.one_exception();count+=1;mx=max(mx,len(q.word));mxcore=max(mxcore,q.core_moves)
        exc_count+=len(exc)
    # Closed 3-sphere boundary of the 4-simplex, neutralize every edge except one.
    # Boundary of the 5-simplex gives genuine rank six; keep a nonmaximal exceptional
    # edge, or neutralize all. This exercises comparable zero rows above the exception.
    for n,k in [(5,4),(6,5)]:
        base=adjust_chi(simplex_facets(n,k));g0=Game(complex_lattice(base));q0=Quotient(g0)
        candidates=[g0.rows[i] for i in bits(q0.P&~q0.A) if q0.w[i]]
        for keep in [None,*[next(s for s in candidates if s.bit_count()==j) for j in sorted({s.bit_count() for s in candidates})]]:
            g=Game(complex_lattice(neutralize(base,keep)));q=Quotient(g)
            exc=[i for i in bits(q.P&~q.A) if q.w[i]]
            assert len(exc)==(keep is not None),(n,k,keep,[(g.rows[i],q.w[i]) for i in exc])
            if keep is not None:assert g.rows[exc[0]]==keep
            q.one_exception();large.append((n,k,keep,len(g.F),len(q.word),q.core_moves,
                                          (g.up[exc[0]]&q.P).bit_count() if exc else 0))
    print('one-exception random',count,'exception',exc_count,'maxword',mx,'maxcore',mxcore,flush=True)
    print('one-exception structured (n,k,keep,order,word,core,exception upset)',large,flush=True)
    print('PASS',flush=True)

if __name__=='__main__':test()
