#!/usr/bin/env python3
"""Polynomial-size regional quotient for token sliding in cyclic transitive blowups.
States are ordered integer lifts, with periodic block indices.
No external dependencies. Empty state graph is not declared strongly connected.
"""
from bisect import bisect_right
from itertools import combinations

class Cyclic:
    def __init__(self, sizes, k):
        assert len(sizes) >= 3 and len(sizes)%2 == 1 and min(sizes)>0
        assert k>=0
        self.sizes=tuple(sizes); self.k=k; self.q=len(sizes); self.r=self.q//2
        self.starts=[0]
        for size in sizes: self.starts.append(self.starts[-1]+size)
        self.n=self.starts[-1]
        self.alpha=max(sum(sizes[(i+j)%self.q] for j in range(self.r+1)) for i in range(self.q))
        self.barriers=tuple(x for x in range(self.n) if self.R(x)-x+1==k)
        self.regions={s:self.left(s) for s in self.barriers}
    def block(self,x):
        a,b=divmod(x,self.n);return self.q*a+bisect_right(self.starts,b)-1
    def start(self,b):
        a,b=divmod(b,self.q);return a*self.n+self.starts[b]
    def R(self,x):
        return self.start(self.block(x)+self.r+1)-1
    def arc(self,x,y):
        return x<y<=self.R(x)
    def lift(self,state):
        """Unique acyclic order for k>=2, normalized first vertex in [0,n)."""
        assert len(state)==self.k and len(set(state))==self.k
        assert all(0<=x<self.n for x in state)
        if self.k<2:return tuple(state)
        a=sorted(state)
        for i in range(len(a)):
            t=tuple(a[i:]+[x+self.n for x in a[:i]])
            if t[-1]<=self.R(t[0]):return t
        raise ValueError('not acyclic')
    def barrier(self,a):
        return min(s+((a-s+self.n-1)//self.n)*self.n for s in self.barriers)
    def prev_barrier(self,s):
        return max(t+((s-1-t)//self.n)*self.n for t in self.barriers)
    def left(self,s):
        p=self.prev_barrier(s)+1
        while self.R(p)-p+1<self.k:p+=1
        return p
    def in_region(self,A,s):
        return (len(A)==self.k and all(a<b for a,b in zip(A,A[1:]))
            and self.left(s)<=A[0]<=s and A[-1]<=self.R(A[0]))
    def F(self,A,s):
        """Least local successor by zero or more nonwrap moves and one wrap.
        Returns None exactly when no such successor is possible."""
        l=self.left(s); limit=self.block(self.R(s))
        for d in range(self.block(A[-1]),limit+1):
            u=[]
            for i in range(self.k-1):
                u.append(max(A[i],u[-1]+1 if u else self.start(d-self.r)))
            if u[-1]>=self.start(d) or u[0]>s:continue
            y=max(l,self.start(self.block(u[-1])-self.r))
            if y>=self.start(d-self.r):continue
            ans=(y,*u)
            assert self.in_region(ans,s)
            return ans
        return None
    def minima(self,A,s):
        """Every locally reachable state dominates one of the returned tuples."""
        assert self.in_region(A,s)
        B=self.F(A,s)
        if B is None:return (A,)
        first=B
        while True:
            C=self.F(B,s)
            if C is None or C==B:return (A,B)
            assert all(c<=b for c,b in zip(C,B)), (self.sizes,self.k,s,A,first,B,C)
            B=C
    @staticmethod
    def dominates(A,B):return all(a<=b for a,b in zip(A,B))
    def local(self,A,B,s):
        return any(self.dominates(M,B) for M in self.minima(A,s))
    def gateway(self,p):
        """Minimum arrival in the region ending p; None if boundary uncrossable."""
        if self.block(p)==self.block(p+1):return None
        return (self.start(self.block(p)),*range(p+1,p+self.k))
    def exit(self,s):
        """Maximum departure within region ending s, crossing previous barrier."""
        p=self.prev_barrier(s)
        if self.gateway(p) is None:return None
        X=(*range(p+1,p+self.k),self.R(p+1))
        assert self.in_region(X,s)
        return X
    def reach(self,A,B):
        """Exact directed reachability between acyclic k-subsets (mod n).
        For k=0,1 or no barriers all feasible configurations communicate."""
        if self.k<2 or not self.barriers:return True
        A=self.lift(A);B=self.lift(B)
        s=self.barrier(A[0]);t=self.barrier(B[0]);seen=set()
        while True:
            if (s-t)%self.n==0:
                C=tuple(b+s-t for b in B)
                if self.local(A,C,s):return True
            X=self.exit(s)
            if X is None or not self.local(A,X,s):return False
            p=self.prev_barrier(s)
            if p%self.n in seen:return False
            seen.add(p%self.n)
            A=self.gateway(p);s=p
    def strong(self):
        if self.k>self.alpha:return False
        if self.k<2 or not self.barriers:return True
        for s in self.barriers:
            A=tuple(x%self.n for x in range(s,s+self.k))
            for t,l in self.regions.items():
                B=tuple(x%self.n for x in range(l,l+self.k))
                if not self.reach(A,B):return False
        return True

def recognize(n, edge):
    """Return (ordered cyclic-core block sizes, sink size), or None for
    a transitive tournament. Raise ValueError outside the promised class.
    Edge is a Boolean function on distinct vertices 0..n-1.
    """
    # Reachability gives the topologically ordered SCCs of the tournament.
    reached=[]
    for u in range(n):
        seen={u}; todo=[u]
        while todo:
            x=todo.pop()
            for v in range(n):
                if v not in seen and edge(x,v):seen.add(v);todo.append(v)
        reached.append(seen)
    unseen=set(range(n)); comps=[]
    while unseen:
        u=min(unseen); C={v for v in unseen if v in reached[u] and u in reached[v]}
        comps.append(C);unseen-=C
    comps.sort(key=lambda C:-len(reached[min(C)]))
    if all(len(C)==1 for C in comps):return None
    if len(comps[0])<3 or any(len(C)>1 for C in comps[1:]):raise ValueError('not a cyclic core plus sink')
    core=comps[0]
    # Consecutive vertices within a transitive block are twins; no cross-block
    # pair of twins exists in an odd cyclic quotient.
    def twin(u,v):return all(edge(u,w)==edge(v,w) for w in core-{u,v})
    unseen=set(core); blocks=[]
    while unseen:
        u=min(unseen);unseen.remove(u);B=[u];todo=[u]
        while todo:
            x=todo.pop()
            vs=[v for v in unseen if twin(x,v)]
            B+=vs;todo+=vs;unseen-=set(vs)
        blocks.append(B)
    q=len(blocks);r=q//2
    if q<3 or q%2==0:raise ValueError('nonodd quotient')
    for B in blocks:
        B[:]=sorted(B,key=lambda u:-sum(edge(u,v) for v in B if v!=u))
        if any(not edge(u,v) for i,u in enumerate(B) for v in B[i+1:]):raise ValueError('nontransitive block')
    def out(i,j):return edge(blocks[i][0],blocks[j][0])
    for i,B in enumerate(blocks):
        for j,C in enumerate(blocks):
            if i!=j and any(edge(u,v)!=out(i,j) for u in B for v in C):raise ValueError('nonmodule')
    successor={}
    for i in range(q):
        O=[j for j in range(q) if j!=i and out(i,j)]
        if len(O)!=r:raise ValueError('noncyclic quotient degree')
        src=[j for j in O if all(j==h or out(j,h) for h in O)]
        if len(src)!=1:raise ValueError('noncyclic outneighborhood')
        successor[i]=src[0]
    order=[0]
    for _ in range(q-1):order.append(successor[order[-1]])
    if len(set(order))!=q or successor[order[-1]]!=0:raise ValueError('noncyclic order')
    for i,a in enumerate(order):
        for j,b in enumerate(order):
            if i!=j and out(a,b)!=(0<(j-i)%q<=r):raise ValueError('noncyclic quotient')
    return tuple(len(blocks[i]) for i in order),n-len(core)

def d4_strong(n,edge,k):
    if not 0<=k<=n:return False
    data=recognize(n,edge)
    if data is None:return k in (0,n)
    c,b=data; G=Cyclic(c,k)
    if k==0:return True
    if b and k!=G.alpha+b:return False
    return Cyclic(c,k-b).strong()

def brute_graph(sizes,k):
    """Independent literal acyclic-subset test and one-edge slides."""
    n=sum(sizes); q=len(sizes);r=q//2
    bs=[i for i,a in enumerate(sizes) for _ in range(a)]
    def edge(u,v):return (bs[u]==bs[v] and u<v) or 0<(bs[v]-bs[u])%q<=r
    states=[A for A in combinations(range(n),k)
        if all(not ((edge(u,v) and edge(v,w) and edge(w,u)) or
                    (edge(v,u) and edge(u,w) and edge(w,v)))
               for u,v,w in combinations(A,3))]
    g={A:set() for A in states}
    for A in states:
        a=set(A)
        for u in A:
            for v in range(n):
                if v not in a and edge(u,v):
                    B=tuple(sorted(a-{u}|{v}))
                    if B in g:g[A].add(B)
    return g

def reachable(g,A):
    seen={A}; todo=[A]
    while todo:
        for B in g[todo.pop()]:
            if B not in seen:seen.add(B);todo.append(B)
    return seen

def brute_strong(g):
    if not g:return False
    rev={A:set() for A in g}
    for A,adj in g.items():
        for B in adj:rev[B].add(A)
    A=next(iter(g))
    return len(reachable(g,A))==len(g)==len(reachable(rev,A))

def check(sizes,k,allpairs=False):
    c=Cyclic(sizes,k);g=brute_graph(sizes,k)
    assert c.strong()==brute_strong(g),(sizes,k,c.strong(),len(g))
    n=0
    if allpairs:
        for A in g:
            reach=reachable(g,A)
            for B in g:
                assert c.reach(A,B)==(B in reach),(sizes,k,A,B,B in reach)
                n+=1
    return len(g),n

if __name__=='__main__':
    import argparse,time,random
    p=argparse.ArgumentParser();p.add_argument('--allpairs',action='store_true');p.add_argument('--maxn',type=int,default=10);p.add_argument('--maxq',type=int,default=7);p.add_argument('--random',type=int,default=0);args=p.parse_args()
    count=states=pairs=0;t=time.monotonic()
    def run(c):
        global count,states,pairs
        r=len(c)//2;alpha=max(sum(c[(i+j)%len(c)] for j in range(r+1)) for i in range(len(c)))
        for k in range(alpha+2):
            a,b=check(c,k,args.allpairs);count+=1;states+=a;pairs+=b
    for q in range(3,args.maxq+1,2):
        for n in range(q,args.maxn+1):
            for cuts in combinations(range(1,n),q-1):
                c=tuple(b-a for a,b in zip((0,*cuts),(*cuts,n)))
                if c!=min(c[i:]+c[:i] for i in range(q)):continue
                run(c)
            print('PASS q',q,'n',n,'instances',count,'states',states,'pairs',pairs,'seconds',round(time.monotonic()-t,2),flush=True)
    rng=random.Random(107)
    for j in range(args.random):
        q=rng.randrange(3,args.maxq+1,2);n=rng.randint(q,args.maxn)
        cuts=sorted(rng.sample(range(1,n),q-1));c=tuple(b-a for a,b in zip((0,*cuts),(*cuts,n)))
        run(c)
    print('PASS TOTAL',count,states,pairs,round(time.monotonic()-t,2),flush=True)
