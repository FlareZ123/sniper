#!/usr/bin/env python3
"""Exact atom+exception antichain quotient of the arbitrary-rank NCI core.

Uses the pinned nci_buffer_quotient_agent3.py in the same directory.
"""
from nci_buffer_quotient_agent3 import Game,Quotient,bits,closure,complex_lattice,adjust_chi,simplex_facets,neutralize
from itertools import combinations
import random,time


class Antichain:
    def __init__(self,q):
        self.q=q;g=q.g;self.g=g
        assert g.allowed==g.full^(1<<g.U)
        self.Y=sum(1<<y for y in bits(q.P&~q.A) if q.w[y])
        assert all(g.up[y]&self.Y==1<<y for y in bits(self.Y))
        self.N=q.P&~(q.A|self.Y);self.P=q.A|self.Y;self.A=q.A
        self.weights=q.w;self.w=q.W;self.guard=lambda r,W:-q.M[r]<=W<=q.Kx[r]
        self.up=[u&self.P for u in g.up]
        self.nm=0;self.ym=0;self.atomic=0

    def neighbors(self,S,mono=False):
        W=self.w(S)
        for r in bits(self.P):
            D=self.up[r]
            if S&D==0:
                if self.guard(r,W):yield S^D,r,True
            elif S&D==D and (not mono or not(self.A>>r&1)):
                if self.guard(r,W-self.w(D)):yield S^D,r,False

    def bfs(self,mono=False,stop=False,max_nodes=None,start=0):
        prev={start:None};Q=[start]
        for S in Q:
            if stop and S==self.P:break
            if max_nodes is not None and len(prev)>max_nodes:return None
            for T,r,p in self.neighbors(S,mono):
                if T not in prev:prev[T]=(S,r,p);Q.append(T)
        return prev

    def balance_order(self,items,base=0):
        """The scalar interval lemma, with guard G_y shifted by base."""
        left=set(bits(items));T=self.w(items);cur=0;out=[]
        for y in left:
            assert self.guard(y,base)
            assert self.guard(y,base+T-self.weights[y])
            assert all(self.guard(y,base+self.weights[z]) for z in left if z!=y)
        while left:
            zero=[y for y in left if not self.weights[y]]
            pos=[y for y in left if self.weights[y]>0];neg=[y for y in left if self.weights[y]<0]
            if zero:y=min(zero)
            elif pos and neg:y=min(pos if cur<=0 else neg)
            else:y=min(left)
            assert self.guard(y,base+cur)
            cur+=self.weights[y];out.append(y);left.remove(y)
        return out

    def set_pattern(self,Q,target,op):
        """Set any pattern of neutral rows using projected uniform upset moves."""
        q=self.q
        def single(r):
            strict=(self.g.up[r]&Q)^(1<<r)
            old=q.state&strict;pos=not bool(q.state>>r&1)
            desired=0 if pos else strict
            for s in reversed(list(bits((q.state&strict)^desired))):single(s)
            op(r,pos)
            for s in reversed(list(bits((q.state&strict)^old))):single(s)
        for r in reversed(list(bits((q.state&Q)^target))):single(r)
        assert q.state&Q==target

    def set_y(self,y,pos):
        q=self.q;Q=(self.g.up[y]&q.P)^(1<<y)
        assert Q&~self.N==0
        assert bool(q.state>>y&1)!=pos
        old=q.state&Q
        self.set_pattern(Q,0 if pos else Q,q.core)
        q.core(y,pos)
        self.set_pattern(Q,old,q.core)
        self.ym+=1

    def neutral(self,r,pos,base_present):
        """Uniform toggle on neutral-only upset; restore incident Y pattern.

        Incident exceptions must all be absent or all present according to
        base_present, and the balance with these exceptions absent must
        lie in the original positive guard G_r.
        """
        q=self.q;J=self.g.up[r]&self.Y
        assert q.state&J==(J if base_present else 0)
        base=self.w(q.state&q.P)-(self.w(J) if base_present else 0)
        assert self.guard(r,base)
        order=self.balance_order(J,base)
        if pos and base_present:
            for y in reversed(order):self.set_y(y,False)
        elif not pos and not base_present:
            for y in order:self.set_y(y,True)
        q.core(r,pos);self.nm+=1
        if pos and not base_present:
            for y in reversed(order):self.set_y(y,False)
        elif not pos and base_present:
            for y in order:self.set_y(y,True)
        assert q.state&J==(J if base_present else 0)

    def edge(self,r,pos):
        q=self.q;before=q.state&self.P;D=self.up[r]
        assert before&D==(0 if pos else D)
        assert self.guard(r,self.w(before if pos else before^D))
        if self.Y>>r&1:self.set_y(r,pos)
        else:
            assert self.A>>r&1
            Q=self.g.up[r]&self.N
            self.set_pattern(Q,0 if pos else Q,lambda s,p:self.neutral(s,p,not pos))
            q.core(r,pos);self.atomic+=1
        assert q.state&self.P==before^D

    def finish(self):
        assert self.q.state&self.P==self.P
        self.set_pattern(self.N,self.N,lambda s,p:self.neutral(s,p,True))
        return self.q.finish()

    def replay(self,prev):
        if self.P not in prev:return False
        path=[];S=self.P
        while prev[S] is not None:
            S,r,p=prev[S];path.append((r,p))
        for r,p in reversed(path):self.edge(r,p)
        self.finish();return True

    def zero_atoms(self):
        """All atom weights zero: arbitrary atom order, then balanced Y fill."""
        assert all(not self.weights[a] for a in bits(self.A))
        for a in bits(self.A):
            assert not(self.q.state&self.Y)
            self.edge(a,True)
            J=self.up[a]&self.Y
            for y in reversed(self.balance_order(J,0)):self.set_y(y,False)
        for y in self.balance_order(self.Y,0):self.set_y(y,True)
        return self.finish()


    def unit_graph(self):
        """Monotone atom path when all exceptions +1, negative atoms -1,
        each exception has <=2 negative atoms, and capacity covers the
        unanchored negative components."""
        q=self.q;g=self.g
        assert all(self.weights[y]==1 for y in bits(self.Y))
        assert all(self.weights[a]>=-1 for a in bits(self.A))
        neg={a for a in bits(self.A) if self.weights[a]<0}
        plus={a for a in bits(self.A) if self.weights[a]>0}
        zero=set(bits(self.A))-neg-plus
        ends={y:set(bits(g.down[y]&self.A))&neg for y in bits(self.Y)}
        assert all(len(e)<=2 for e in ends.values())
        adjacency={a:set() for a in neg};anchors=set()
        for E in ends.values():
            if len(E)==1:anchors|=E
            elif len(E)==2:
                a,b=E;adjacency[a].add(b);adjacency[b].add(a)
        seen=set();D=0
        for a in neg:
            if a in seen:continue
            C={a};Q=[a]
            for b in Q:
                for c in adjacency[b]-C:C.add(c);Q.append(c)
            seen|=C;D+=not bool(C&anchors)
        assert all(q.M[x]>=D for x in neg|set(bits(self.Y)))
        done=set();roots=0
        def W():return self.w(q.state&self.P)
        def process(a,keep=None):
            J=self.up[a]&self.Y
            assert not q.state&J
            self.edge(a,True)
            for y in bits(J):
                if y!=keep:self.set_y(y,False)
            done.add(a)
        for a in sorted(zero):process(a)
        while plus and neg:
            if W()==0:
                a=min(plus);plus.remove(a);process(a)
            else:
                assert W()>0
                a=min(neg);neg.remove(a);process(a)
        while plus:
            a=min(plus);plus.remove(a);process(a)
        while neg:
            chosen=None
            for a in sorted(neg):
                for y in bits(self.up[a]&self.Y):
                    if ends[y]<={a}|done:
                        chosen=(a,y);break
                if chosen is not None:break
            if chosen is None:
                a=min(neg);keep=None;roots+=1
            else:a,keep=chosen
            neg.remove(a);process(a,keep)
            assert W()>=-D and roots<=D
        for y in bits(self.Y&~q.state):self.set_y(y,True)
        self.finish();return D,roots


def rank(g):
    heights=[]
    for i in range(g.n):
        heights.append(1+max((heights[j] for j in bits(g.down[i]^(1<<i))),default=0))
    return heights[-1]


def test():
    rng=random.Random(741630);count=old_states=new_states=multi=backsteps=max_word=0
    zero=0;mono_fail=[];structured=[]
    for _ in range(220):
        n=rng.randrange(4,8);facets=[]
        for _ in range(rng.randrange(2,12)):
            f=rng.randrange(1,1<<n)
            if f.bit_count()<=5:facets.append(f)
        if not facets:continue
        g=Game(complex_lattice(adjust_chi(facets)));q=Quotient(g)
        Y=sum(1<<y for y in bits(q.P&~q.A) if q.w[y])
        if any(g.up[y]&Y!=1<<y for y in bits(Y)) or q.P.bit_count()>13:continue
        a=Antichain(q)
        old=q.bfs();new=a.bfs()
        assert {S&a.P for S,H,t in old}==set(new)
        mono=a.bfs(True)
        if a.P in new and a.P not in mono:mono_fail.append((g.F,len(old),len(new)))
        for T,r,p in a.neighbors(0):
            if a.A>>r&1:
                a.edge(r,True);a.edge(r,False);break
        assert a.replay(new)==((q.P,None,0) in old)
        count+=1;old_states+=len(old);new_states+=len(new);multi+=Y.bit_count()>=2
        backsteps+=sum(not p for x,p in q.word if q.A>>x&1);max_word=max(max_word,len(q.word))
        if all(not q.w[x] for x in bits(q.A)):
            z=Antichain(Quotient(g));z.zero_atoms();zero+=1
    print('random exact quotient',count,old_states,new_states,'multi',multi,'atom backsteps',backsteps,'maxword',max_word,'zero-atom',zero,'mono failures',len(mono_fail),flush=True)
    # Genuine multiple exceptions in rank 6: neutralize every nonminimal
    # old core weight except a chosen antichain of edges or of triangles.
    base=adjust_chi(simplex_facets(6,5));q0=Quotient(Game(complex_lattice(base)))
    for k in (2,3):
        keep=[q0.g.rows[y] for y in bits(q0.P&~q0.A) if q0.w[y] and q0.g.rows[y].bit_count()==k][:3]
        # local generalization of the pinned neutralize constructor to a set
        facets=list(base);n=max(q0.g.F).bit_length()
        for i in bits(q0.P&~q0.A):
            s=q0.g.rows[i];delta=-q0.g.q[i]
            if s in keep:continue
            for _ in range(max(delta,0)):facets.append(s|(1<<n));n+=1
            for _ in range(max(-delta,0)):
                u,v,w,x,y=(1<<j for j in range(n,n+5));n+=5
                facets.extend(s|e for e in (u|v,v|w,w|u,u|x,x|y,y|u))
        g=Game(complex_lattice(facets));q=Quotient(g);a=Antichain(q)
        assert sorted(g.rows[y] for y in bits(a.Y))==sorted(keep)
        # Additional neutral atoms may make complete BFS costly. First use a
        # deterministic greedy with backtracking only among nonzero-weight atoms.
        for v in bits(a.A):
            if a.weights[v]:continue
            a.edge(v,True)
            for y in reversed(a.balance_order(a.up[v]&a.Y,0)):a.set_y(y,False)
        prev=a.bfs(True,True,max_nodes=500000,start=q.state&a.P)
        if prev is None:print('structured BFS limit',k,a.P.bit_count(),flush=True);continue
        assert a.replay(prev)
        structured.append((k,len(g.F),a.P.bit_count(),a.Y.bit_count(),len(prev),len(q.word),a.nm,a.ym))
    print('structured',structured,flush=True)
    # Closed 3-pseudomanifolds and suspensions of closed triangulated surfaces.
    # The torus suspension has positive atom weights; adjusting chi by a graph
    # component leaves the exceptional antichain and negative graph intact.
    sphere=simplex_facets(4,3)
    torus=[];n=4
    for i in range(n):
        for j in range(n):
            a=1<<(i*n+j);b=1<<(((i+1)%n)*n+j)
            c=1<<(i*n+(j+1)%n);d=1<<(((i+1)%n)*n+(j+1)%n)
            torus.extend((a|b|d,a|c|d))
    examples=[('sphere-boundary',simplex_facets(5,4)),
        ('two-boundaries',simplex_facets(5,4)+[f<<5 for f in simplex_facets(5,4)]),
        ('sphere-suspension',[f|(1<<i) for f in sphere for i in (4,5)]),
        ('torus-suspension',[f|(1<<i) for f in torus for i in (16,17)])]
    for name,F in examples:
        g=Game(complex_lattice(adjust_chi(F)));q=Quotient(g);a=Antichain(q)
        D,r=a.unit_graph()
        print('unit graph',name,len(g.F),a.A.bit_count(),a.Y.bit_count(),D,r,len(q.word),flush=True)
    print('PASS',flush=True)

if __name__=='__main__':test()
