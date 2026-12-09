#!/usr/bin/env python3
"""Finite certificates and independent contracted-graph diagnostics for Agent18.
Run with Python 3.8+; only the standard library is needed.
The all-m proof reduces the special gap to the small tables verified here.
"""
from functools import lru_cache
from itertools import combinations, product

R=9
Q=9
A=10
B=11
NEG=-10**9


def require(p, msg):
    if not p:
        raise RuntimeError(msg)


def empty(n):
    return [{} for _ in range(n)]


def edge(adj,u,v,b=0):
    adj[u][v]=adj[v][u]=max(adj[u].get(v,NEG),b)


def special(n):
    adj=empty(n)
    for i in range(R-1):
        edge(adj,i,i+1)
    edge(adj,A,0)
    edge(adj,B,R-1)
    edge(adj,Q,2)
    edge(adj,Q,3)
    for c in range(A,n):
        edge(adj,Q,c)
    return adj


def suffix_solver(adj,t,forbidden=0):
    @lru_cache(None)
    def suffix(mask,u):
        if u==t:
            return 0
        return max([b+1+suffix(mask|(1<<v),v)
                    for v,b in adj[u].items()
                    if not ((mask|forbidden)>>v&1)]+[NEG])
    return suffix


def small(kind,O,ab=False,xt=False):
    """O is the end of the component not containing the target."""
    T=B if O==A else A
    n=12+({'local':0,'boundary':1,'interior':2}[kind])
    adj=special(n)
    if ab:
        edge(adj,A,B)
    forbidden=0
    bonus=0
    if kind=='local':
        t=T
        forbidden=1<<O
    elif kind=='boundary':
        t=12
        edge(adj,T,t,100)
        bonus=100
    else:
        x,t=12,13
        edge(adj,O,x,100)
        edge(adj,T,t,100)
        if xt:
            edge(adj,x,T)
        bonus=200
    dp=suffix_solver(adj,t,forbidden)
    total=n+bonus-(kind=='local')
    out=tuple(total-(1+dp(1<<w,w)) for w in range(10))
    require(max(out)<100,('mandatory-edge feasibility',kind,O,ab,xt,out))
    return out


FA=(0,1,2,4,5,5,4,3,2,2)
FB=(5,6,7,5,4,3,2,1,0,5)
PLUS=(1,0,0,5,4,3,2,1,0,0)
MINUS0=(0,1,2,0,0,1,2,3,4,0)
MINUS1=(0,1,2,0,0,1,2,3,2,0)
MINUSB=(0,1,2,0,0,1,2,2,1,0)
OFFSET=(0,1,1,0,0,1,2,2,1,0)


def tables():
    require(small('local',A)==FA,'local A')
    require(small('local',B)==FB,'local B')
    require(all(x!=y for x,y in zip(FA,FB)),'A/B distinctness')
    require(all(7+z>max(x,y) for x,y,z in zip(FA,FB,OFFSET)),
            'separation from ordinary targets')
    for ab,xt in product(range(2),repeat=2):
        plus=small('interior',A,ab,xt)
        minus=small('interior',B,ab,xt)
        bp=small('boundary',A,ab)
        bm=small('boundary',B,ab)
        require(plus==bp==PLUS,('plus',ab,xt))
        require(minus==(MINUS1 if ab or xt else MINUS0),('minus',ab,xt))
        require(bm==MINUSB,('boundary minus',ab,xt))
        for left,right in product((minus,bm),(plus,bp)):
            require(tuple(min(x,y+1) for x,y in zip(left,right))==OFFSET,
                    ('offset',ab,xt,left,right))
    print('PASS: all local, interior and boundary certificate rows')


def ordinary(g,ab):
    adj=empty(g+2)
    a,b=g,g+1
    if g%2==0:
        k=g//2
        for x in [a]+list(range(k)):
            for y in [b]+list(range(k,g)):
                if (x,y)!=(a,b) or ab:
                    edge(adj,x,y)
    else:
        require(g>=7,'odd gap too small')
        for x in range(g):
            edge(adj,x,(x+1)%g)
        for x in range(g-2):
            edge(adj,x,a if x%2==0 else b)
        if ab:
            edge(adj,a,b)
    return adj


@lru_cache(None)
def local_prefixes(g,ab):
    """All feasible (terminal-set, last-terminal) prefix maxima, for each start."""
    adj=ordinary(g,ab)
    a,b=g,g+1
    out=[]
    for w in range(g):
        reach=[0]*(1<<(g+2))
        reach[1<<w]=1<<w
        opt={}
        for mask,ends in enumerate(reach):
            while ends:
                bit=ends & -ends
                ends-=bit
                u=bit.bit_length()-1
                if u>=g:
                    state=(mask>>g,u-g)
                    opt[state]=max(opt.get(state,NEG),bin(mask).count('1'))
                for v in adj[u]:
                    if not mask>>v&1:
                        reach[mask|1<<v]|=1<<v
        left=opt.get((1,0),NEG)
        right=opt.get((2,1),NEG)
        require(sorted((left,right))==[g,g+1],('G2',g,ab,w,left,right))
        out.append((left>right,opt))
    return out


def global_check(m,hmask):
    """Exact contraction: a traversed nonstarting gap uses all its internals.
    Starting ordinary gap is evaluated with the independent local prefix DP.
    This checks the all-m formulas on actual H, not just the tiny proof tables.
    """
    H=set(e for j,e in enumerate(combinations(range(m),2)) if hmask>>j&1)
    g={i:i+6 for i in range(1,m)}
    N=m+10+sum(g.values())
    def global_graph(skip=None):
        adj=special(m+10)
        for x,y in H:
            edge(adj,A+x,A+y)
        for i,k in g.items():
            if i!=skip:
                edge(adj,A+i,A+((i+1)%m),k)
        return adj
    adj=global_graph()
    solvers=[suffix_solver(adj,A+t) for t in range(m)]
    for w in range(10):
        got=[N-1-dp(1<<w,w) for dp in solvers]
        want=[FA[w],FB[w]]+[g[t-1]+OFFSET[w] for t in range(2,m)]
        require(got==want,('global special',m,hmask,w,got,want))
    for i,k in g.items():
        j=(i+1)%m
        ab=tuple(sorted((i,j))) in H
        adj=global_graph(i)
        solvers=[suffix_solver(adj,A+t) for t in range(m)]
        for w,(goodleft,opt) in enumerate(local_prefixes(k,ab)):
            got=[]
            for dp in solvers:
                best=NEG
                for (tm,last),v in opt.items():
                    mask=(1<<(A+i) if tm&1 else 0)|(1<<(A+j) if tm&2 else 0)
                    u=A+(i if last==0 else j)
                    best=max(best,v+dp(mask,u))
                got.append(N-best)
            want=[]
            for t in range(m):
                if t==i:
                    want.append(int(goodleft))
                elif t==j:
                    want.append(int(not goodleft))
                elif t==0:
                    want.append(2+int(not goodleft))
                elif t==1:
                    want.append(5+int(goodleft))
                else:
                    want.append(g[t-1]+int(goodleft))
            require(got==want,('global ordinary',m,hmask,i,w,got,want))


if __name__=='__main__':
    tables()
    # All graphs on 3 and 4 ordered vertices, plus fixed 5-vertex masks.
    count=0
    for m in (3,4,5):
        masks=range(1<<(m*(m-1)//2)) if m<5 else (0,1,31,341,682,1023)
        for hmask in masks:
            global_check(m,hmask)
            count+=1
    print('PASS: independent exact contraction on',count,'induced graphs')
