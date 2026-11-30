#!/usr/bin/env python3
"""Independent finite checks of block shuffles and lifted mincuts (stdlib)."""
from itertools import product, combinations
from random import Random
from functools import lru_cache


def chunks(P, Q, mat):
    """P and Q are lists of block sizes, Q already in REVERSE order.
    mat[a,b] is 1 iff Q_b precedes P_a. Build SCCs without graph libraries."""
    pb = [i for i,n in enumerate(P) for _ in range(n)]
    qb = [i for i,n in enumerate(Q) for _ in range(n)]
    p,q = len(pb),len(qb); n=p+q
    reach = [1<<i for i in range(n)]
    for i,j in product(range(p),repeat=2):
        if pb[i]<pb[j]: reach[i] |= 1<<j
    for i,j in product(range(q),repeat=2):
        if qb[i]<qb[j]: reach[p+i] |= 1<<(p+j)
    for i,j in product(range(p),range(q)):
        if mat[i][j]: reach[p+j] |= 1<<i
        else: reach[i] |= 1<<(p+j)
    for k in range(n):
        for i in range(n):
            if reach[i]>>k&1: reach[i] |= reach[k]
    for i,j in product(range(p),repeat=2):
        if reach[i]>>j&1: assert pb[i]<=pb[j]
    for i,j in product(range(q),repeat=2):
        if reach[p+i]>>(p+j)&1: assert qb[i]<=qb[j]
    todo=set(range(n)); cc=[]
    while todo:
        i=min(todo)
        c={j for j in todo if reach[i]>>j&1 and reach[j]>>i&1}
        todo-=c; cc.append(c)
    remaining=list(cc); out=[]
    while remaining:
        c=next(c for c in remaining if not any(
            any(reach[i]>>j&1 for i in d for j in c)
            for d in remaining if d is not c))
        out.append(c);remaining.remove(c)
    used=set(); pos={}
    for ci,c in enumerate(out):
        for off,blocks in [(0,pb),(p,qb)]:
            a=[v-off for v in c if off<=v<off+len(blocks)]
            if a:
                current=min(blocks[i] for i in range(len(blocks)) if off+i not in used)
                assert all(blocks[i]==current for i in a)
        for v in c: pos[v]=ci
        used |= c
    for i,j in product(range(p),range(q)):
        if pos[i]!=pos[p+j]: assert mat[i][j]==(pos[p+j]<pos[i])
    return out


def monotone(P,Q,mat):
    pb=[i for i,n in enumerate(P) for _ in range(n)]
    qb=[i for i,n in enumerate(Q) for _ in range(n)]
    p,q=len(pb),len(qb)
    return all(not(mat[i][j]>mat[ii][j]) for i,ii in product(range(p),repeat=2)
               if pb[i]<pb[ii] for j in range(q)) and all(
               not(mat[i][j]<mat[i][jj]) for j,jj in product(range(q),repeat=2)
               if qb[j]<qb[jj] for i in range(p))


def check_matrices():
    count=cyclic=0
    for P,Q in [([2,2],[2,2]),([3],[2,1]),([1,2],[2,1]),([2,1],[1,1,1])]:
        p,q=sum(P),sum(Q)
        for bits in range(1<<(p*q)):
            mat=[[bits>>(i*q+j)&1 for j in range(q)] for i in range(p)]
            if monotone(P,Q,mat):
                cc=chunks(P,Q,mat);count+=1
                cyclic+=any(len(c)>1 for c in cc)
    rng=Random(32)
    for _ in range(500):
        P=[rng.randint(1,4) for _ in range(rng.randint(1,6))]
        Q=[rng.randint(1,4) for _ in range(rng.randint(1,6))]
        p,q=sum(P),sum(Q); pi=qi=0; a=b=0; out=[]
        while pi<len(P) or qi<len(Q):
            lp=P[pi]-a if pi<len(P) else 0
            lq=Q[qi]-b if qi<len(Q) else 0
            x=y=0
            while not x+y: x=rng.randint(0,lp); y=rng.randint(0,lq)
            out.append((list(range(sum(P[:pi])+a,sum(P[:pi])+a+x)),
                        list(range(sum(Q[:qi])+b,sum(Q[:qi])+b+y))))
            a+=x;b+=y
            if pi<len(P) and a==P[pi]:pi+=1;a=0
            if qi<len(Q) and b==Q[qi]:qi+=1;b=0
        pp={i:c for c,(x,y) in enumerate(out) for i in x}
        qq={j:c for c,(x,y) in enumerate(out) for j in y}
        mat=[[int(qq[j]<pp[i]) if qq[j]!=pp[i] else rng.randrange(2)
              for j in range(q)] for i in range(p)]
        assert monotone(P,Q,mat)
        chunks(P,Q,mat)
    assert (count,cyclic)==(633,90)
    print('block matrices:',count,'exhaustive;',cyclic,'nontrivial SCC cases; 500 random chunk patterns')


class Graph:
    def __init__(self,lens,d):
        self.edges=[];self.limbs=[];self.beads=[];self.n=0;self.d=d
        for m in lens:
            xs=list(range(self.n,self.n+m)); self.n+=m
            self.beads.append(xs)
            for a,b in combinations(xs,2):self.edges.append((a,b,2*d+1))
        self.core=(1<<self.n)-1
    def add_direct(self,a,b,w=1): self.edges.append((a,b,w))
    def add_limb(self,a,b,kind):
        n=1 if kind==0 else 2
        vs=list(range(self.n,self.n+n));self.n+=n
        if kind==0: es=[(a,vs[0],1),(vs[0],b,1)]
        elif kind==1: es=[(a,vs[0],1),(vs[0],vs[1],1),(vs[1],b,1)]
        else: es=[(a,v,1) for v in vs]+[(v,b,1) for v in vs]+[(vs[0],vs[1],1)]
        self.edges+=es
        def cost(mask):return sum(w for x,y,w in es if ((mask>>x)^(mask>>y))&1)
        local=[sum(1<<v for i,v in enumerate(vs) if z>>i&1) for z in range(1<<n)]
        w=min(cost((1<<a)|x) for x in local)
        variants=[x for x in local if cost((1<<a)|x)==w]
        self.limbs.append((a,b,vs,w,variants));return w
    def cost(self,m):return sum(w for x,y,w in self.edges if ((m>>x)^(m>>y))&1)
    def all_cuts(self):
        full=(1<<self.n)-1;k=2*self.d+1
        return [s for s in range(1,full) if s&1 and self.cost(s)<k]
    def lifted_cuts(self):
        full=(1<<self.n)-1; out=set(); l=len(self.beads)
        for i in range(l):
            for j in range(1,l):
                xs={x for z in range(j) for x in self.beads[(i+z)%l]}
                m=sum(1<<x for x in xs); masks=[m]
                for a,b,vs,w,variants in self.limbs:
                    ma=sum(1<<v for v in vs)
                    if (a in xs)==(b in xs): choices=[ma if a in xs else 0]
                    else: choices=variants if a in xs else [ma^z for z in variants]
                    masks=[z|v for z in masks for v in choices]
                for z in masks:
                    assert self.cost(z)==2*self.d
                    out.add(z if z&1 else full^z)
        return out
    def components(self,mask):
        adj=[0]*self.n
        for x,y,w in self.edges:adj[x]|=1<<y;adj[y]|=1<<x
        while mask:
            c=mask&-mask; front=c
            while front:
                bit=front&-front;front^=bit;v=bit.bit_length()-1
                new=adj[v]&mask&~c;c|=new;front|=new
            mask^=c;yield c
    def scramble(self,cuts,core_required):
        # Independent exact feasibility: for every (k-1)-set H, choose a
        # component of G-H whose forced cut-side bits agree. A connected
        # egg can be enlarged to its component of G-H, weakening constraints.
        n=self.n; full=(1<<n)-1;k=2*self.d+1
        if n<k:return False
        def pair(c):
            a=b=0
            for i,s in enumerate(cuts):
                if c&s==c:a|=1<<i
                elif not(c&s):b|=1<<i
            return a,b
        constraints=set()
        for H in combinations(range(n),k-1):
            mask=full^sum(1<<v for v in H)
            choices=tuple(sorted({pair(c) for c in self.components(mask)
                                  if not core_required or c&self.core}))
            if not choices:return False
            constraints.add(choices)
        constraints=list(constraints)
        @lru_cache(None)
        def solve(a,b):
            best=None
            for cc in constraints:
                if any(c&~a==0 and d&~b==0 for c,d in cc):continue
                options=[(a|c,b|d) for c,d in cc if not(c&b or d&a)]
                if not options:return False
                if best is None or len(options)<len(best):best=options
            if best is None:return True
            return any(solve(c,d) for c,d in best)
        return solve(0,0)


def check_graphs():
    rng=Random(320); ngraphs=yes=no=0; lifts=0
    configs=[([1]*5,2),([2]*3,2),([3]*3,2),([2,2,1,1],2),([1]*4,1),([2]*3,1)]
    for lens,d in configs:
        for trial in range(7):
            G=Graph(lens,d)
            for i,U in enumerate(G.beads):
                W=G.beads[(i+1)%len(G.beads)]
                rem=d
                while rem:
                    a=rng.choice(U);b=rng.choice(W)
                    if trial and G.n<=10 and rng.random()<0.45:
                        kind=rng.randrange(3 if rem>=2 else 2)
                        rem-=G.add_limb(a,b,kind)
                    else:G.add_direct(a,b);rem-=1
            if G.n>12:continue
            allcuts=G.all_cuts(); projected={s for s in allcuts if s&G.core and G.core&~s}
            assert G.lifted_cuts()==projected
            a=G.scramble(allcuts,False)
            b=G.scramble(sorted(projected),True)
            assert a==b
            ngraphs+=1;lifts+=len(projected);yes+=a;no+=not a
    assert (ngraphs,yes,no,lifts)==(42,1,41,788)
    print('graphs:',ngraphs,'exact scramble comparisons;',yes,'YES,',no,'NO;',lifts,'distinct lifted cuts')


if __name__=='__main__':
    check_matrices();check_graphs()
