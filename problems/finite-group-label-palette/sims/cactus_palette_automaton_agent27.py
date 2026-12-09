#!/usr/bin/env python3
"""Finite-state closure for elementary-binary vs {1,3} mod 8 on cacti.
A rooted fragment's rows are allowed internal incident sums conditional on the
root's final total; any additional contribution at root is unrestricted.
Cycle-path matrices retain both endpoint edge labels and last total.
"""
from collections import deque,Counter
from functools import lru_cache
import json,sys

class Group:
    def __init__(self,q,labels,xor=False):
        self.q=q;self.labels=labels;self.all=(1<<q)-1
        self.add=(lambda x,y:x^y) if xor else (lambda x,y:(x+y)%q)
        self.sub=(lambda x,y:x^y) if xor else (lambda x,y:(x-y)%q)
        self.plus=[[self.add(x,y) for y in range(q)] for x in range(q)]
        self.minus=[[self.sub(x,y) for y in range(q)] for x in range(q)]
        self.sumset=[[0]*(1<<q) for _ in range(1<<q)]
        for a in range(1,1<<q):
            x=(a&-a).bit_length()-1
            for b in range(1,1<<q):
                k=b;z=0
                while k:
                    y=(k&-k).bit_length()-1;k&=k-1;z|=1<<self.plus[x][y]
                self.sumset[a][b]=z|self.sumset[a&(a-1)][b]
        self.id=(1,)*q

    @lru_cache(maxsize=None)
    def combine(self,A,B):return tuple(self.sumset[x][y] for x,y in zip(A,B))

    @lru_cache(maxsize=None)
    def edge(self,A):
        T=[sum(1<<s for s in range(self.q) if (A[s]>>self.minus[s][l])&1) for l in self.labels]
        return tuple(sum(1<<l for l,t in zip(self.labels,T) if t&~(1<<s)) for s in range(self.q))

    @lru_cache(maxsize=None)
    def trans(self,A):
        # t_{ij}: allowable final totals at a child root with incoming label i
        # and outgoing label j.
        return tuple(sum(1<<s for s in range(self.q) if A[s]>>self.minus[s][self.plus[l][r]]&1)
                     for l in self.labels for r in self.labels)

    @lru_cache(maxsize=None)
    def start(self,T):
        return tuple(self.canon(t&~(1<<s)) for s in range(self.q) for t in T)

    def canon(self,t):return self.all if t.bit_count()>1 else t

    def extend(self,P,T):
        out=[]
        for s in range(self.q):
            for i in range(2):
                a,b=P[4*s+2*i:4*s+2*i+2]
                # With two or more prior totals every new total is possible;
                # with a singleton exclude it; with none exclude all.
                a=self.all if a.bit_count()>1 else (self.all^a if a else 0)
                b=self.all if b.bit_count()>1 else (self.all^b if b else 0)
                out.extend((self.canon((a&T[0])|(b&T[2])),self.canon((a&T[1])|(b&T[3]))))
        return tuple(out)

    @lru_cache(maxsize=None)
    def close(self,P):
        out=[]
        for s in range(self.q):
            x=0
            for i,l in enumerate(self.labels):
                for j,r in enumerate(self.labels):
                    if P[4*s+2*i+j]&~(1<<s):x|=1<<self.plus[l][r]
            out.append(x)
        return tuple(out)

    def feasible(self,A):return any(a>>s&1 for s,a in enumerate(A))

E=Group(4,(1,2),True);C=Group(8,(1,3))

def pair(op,*args):return tuple(getattr(g,op)(*(a[i] for a in args)) for i,g in enumerate((E,C)))

class Closure:
    def __init__(self,cap=200000):
        self.roots={};self.blocks={};self.paths={};self.transfers={};self.todo=deque();self.cap=cap;self.count=0;self.bad=None
        self.add_root((E.id,C.id),('leaf',))

    def add_root(self,A,w):
        if not any(A[0]) or A in self.roots:return
        self.roots[A]=w;self.todo.append(('r',A))
        if E.feasible(A[0]) and not C.feasible(A[1]):
            # leaf/K2 excluded by literal reconstruction; if a state has a
            # larger witness it will be handled separately (see size flag).
            self.bad=A

    def add_block(self,A,w):
        if not any(A[0]) or A in self.blocks:return
        self.blocks[A]=w;self.todo.append(('b',A))

    def add_path(self,A,phase,w):
        if not any(A[0]) or (A,phase) in self.paths:return
        self.paths[A,phase]=w;self.todo.append(('p',(A,phase)))

    def run(self):
        # Root types can be both order 1,2 and >=3. E itself is infeasible on
        # K2; isolated vertex has feasible cyclic labeling vacuously. Thus any
        # bad root witness necessarily has order >=3.
        while self.todo:
            typ,A=self.todo.popleft();self.count+=1
            if typ=='r':
                self.add_block(pair('edge',A),('edge',A))
                T=pair('trans',A)
                if T not in self.transfers:
                    self.transfers[T]=A
                    self.add_path(pair('start',T),1,('start',A))
                    for P,ph in list(self.paths):self.add_path(pair('extend',P,T),2,('extend',(P,ph),A))
                for B in list(self.blocks):self.add_root(pair('combine',A,B),('combine',A,B))
            elif typ=='b':
                for R in list(self.roots):self.add_root(pair('combine',R,A),('combine',R,A))
            else:
                P,ph=A
                if ph==2:self.add_block(pair('close',P),('cycle',A))
                for T,R in list(self.transfers.items()):self.add_path(pair('extend',P,T),2,('extend',A,R))
            if self.count%1000==0:print('step',self.count,'roots',len(self.roots),'blocks',len(self.blocks),'paths',len(self.paths),'trans',len(self.transfers),'todo',len(self.todo),flush=True)
            if self.bad is not None:return 'counterexample'
            if len(self.roots)+len(self.blocks)+len(self.paths)>self.cap:return 'cap'
        return 'closed'

    def witness(self,A):
        # Return rooted cactus adjacency as nested block grammar.
        def root(R):
            w=self.roots[R]
            return [] if w[0]=='leaf' else root(w[1])+[block(w[2])]
        def block(B):
            w=self.blocks[B]
            return ('edge',root(w[1])) if w[0]=='edge' else ('cycle',path(w[1]))
        def path(P):
            w=self.paths[P]
            return [root(w[1])] if w[0]=='start' else path(w[1])+[root(w[2])]
        return root(A)

if __name__=='__main__':
    z=Closure(int(sys.argv[1]) if len(sys.argv)>1 else 200000);status=z.run();print(status,z.count,len(z.roots),len(z.blocks),len(z.paths),len(z.todo))
    if z.bad is not None:print('BAD',z.bad,json.dumps(z.witness(z.bad)))
