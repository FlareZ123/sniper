"""Exact terminal-partition extremal constants (Agent108).
Standard library only.  one=True requires exactly one root per block;
one=False requires at least one.  The unweighted binary DP is exact at q=1.
The reduced root-core enumeration and weighted vertex DP work for 0<q<=1.
"""
from fractions import Fraction
from functools import lru_cache
from itertools import product
import argparse, heapq


def join(a,b,one=True):
    c,p,u=a; d,r,v=b
    extra=0 if one else u*v
    return (c*d+p*v+u*r+extra,
            p*d+c*r+p*r,
            u*d+c*v+u*r+p*v+extra)


def nondominated(states):
    kept={}
    for t in sorted(states,reverse=True):
        if not any(all(a>=b for a,b in zip(u,t)) for u in kept):
            kept[t]=states[t]
    return kept


@lru_cache(None)
def binary_states(x,y,one=True):
    """All nondominated (closed, exposed-rootless, exposed-rootful) states;
    values are witness rooted binary trees with X/Y leaves.
    """
    assert x>=0 and y>=0 and x+y>0
    if x+y==1:
        return {(0,1,0):'X'} if x else {(1,0,1):'Y'}
    out={}
    for i in range(x+1):
        for j in range(y+1):
            if i+j==0 or i+j==x+y or (i,j)>(x-i,y-j): continue
            for a,A in binary_states(i,j,one).items():
                for b,B in binary_states(x-i,y-j,one).items():
                    out.setdefault(join(a,b,one),(A,B))
    return nondominated(out)


def optimum_binary(x,y,one=True):
    assert y>=1
    S=binary_states(x,y,one); a=max(S)
    return a[0],S[a]


def weighted_node(kind,children,q,one=True):
    """C,P,Q with each open hull extended to current vertex.
    Children have one incident edge of weight q.  A selected open child
    contributes that edge once.  s[(k,r)]: k selected capped at 2,
    r=0/1 root condition in the joined open block.  All other blocks valid.
    """
    assert kind in ('X','Y','S')
    # The root vertex's terminal is part of the one block that uses it.
    s={(0,int(kind=='Y')):1}
    for c,p,u in children:
        t={}
        for (k,r),v in s.items():
            for k1,r1,w in ((0,0,c),(1,0,q*p),(1,1,q*u)):
                if one and r+r1>1: continue
                key=(min(2,k+k1),min(1,r+r1))
                t[key]=t.get(key,0)+v*w
        s=t
    if kind=='S':
        c=s.get((0,0),0)+s.get((2,1),0)
        p=s.get((1,0),0)+s.get((2,0),0)
        u=s.get((1,1),0)+s.get((2,1),0)
    elif kind=='X':
        p=sum(v for (k,r),v in s.items() if not r)
        u=sum(v for (k,r),v in s.items() if r)
        c=u
    else:
        c=u=sum(v for (k,r),v in s.items() if r); p=0
    return c,p,u


def tree_state(adj,types,q,one=True,root=0):
    def visit(v,parent):
        return weighted_node(types[v],[visit(u,v) for u in adj[v] if u!=parent],q,one)
    return visit(root,-1)


def from_prufer(seq,n):
    """Simple labeled tree adjacency. Handles n=1 separately."""
    adj=[[] for _ in range(n)]
    if n==1:return adj
    deg=[1]*n
    for v in seq:deg[v]+=1
    leaves=[v for v in range(n) if deg[v]==1];heapq.heapify(leaves)
    for u in seq:
        v=heapq.heappop(leaves);adj[u].append(v);adj[v].append(u);deg[u]-=1
        if deg[u]==1:heapq.heappush(leaves,u)
    u,v=leaves;adj[u].append(v);adj[v].append(u)
    return adj


def weak_compositions(n,k):
    if k==0:
        if n==0:yield ()
    elif k==1:yield (n,)
    else:
        for i in range(n+1):
            for t in weak_compositions(n-i,k-1):yield (i,)+t


def root_core_optimum(x,y,q,one=True):
    """Exact max over all reduced root cores. Enumeration exponential in y,
    polynomial in x for fixed y (weighted counting per tree is linear).
    Witness=(types, adjacency). Root vertices 0..y-1.
    """
    assert x>=0 and y>=1 and 0<q<=1
    if y==1:
        if x==0:return 1,(['Y'],[[]])
        # Every admissible hull contains all x+1 terminals, so a path is best.
        types=['Y']+['X']*x
        adj=[[] for _ in types]
        for i in range(x):adj[i].append(i+1);adj[i+1].append(i)
        return q**x,(types,adj)
    best=None; witness=None
    for b in range(y-1): # b non-Y branch vertices, all degree >=3
        n=y+b
        for seq in product(range(n),repeat=n-2):
            if any(seq.count(v)<2 for v in range(y,n)):continue
            core=from_prufer(seq,n)
            edges=[(u,v) for u in range(n) for v in core[u] if u<v]
            # Some non-Y branching vertices can themselves be X terminals.
            for flags in product(('X','S'),repeat=b):
                k=x-flags.count('X')
                if k<0:continue
                for allocation in weak_compositions(k,len(edges)):
                    types=['Y']*y+list(flags); adj=[[] for _ in types]
                    for (u,v),m in zip(edges,allocation):
                        p=u
                        for _ in range(m):
                            t=len(types);types.append('X');adj.append([p]);adj[p].append(t);p=t
                        adj[p].append(v);adj[v].append(p)
                    val=tree_state(adj,types,q,one)[0]
                    if best is None or val>best:best=val;witness=(types,adj)
    assert best is not None
    return best,witness


def exact_three(x,q,one=True):
    """Closed form (max of path, marked and unmarked tripods), y=3."""
    a=x//2;b=x-a
    if one:
        scores=[q**x*(a+1)*(b+1),q**x*(1+q*(2*x+x*x//3))]
        if x:scores.append(q**x*(2*x+1+(x-1)**2//3))
    else:
        scores=[q**x*(a+1+q)*(b+1+q),q**x*(1+q*(2*x+x*x//3)+(x+3)*q*q+q**3)]
        if x:scores.append(q**x*(q*q+(x+2)*q+2*x+1+(x-1)**2//3))
    return max(scores)


def exact_four_critical(x,one=True):
    """At q=1, unique binary four-root skeleton. Optimize 1 central count."""
    best=0
    for e in range(x+1):
        s=x-e;u=s//2;v=s-u
        ab=u*u//4;cd=v*v//4
        if one:
            val=3*u*v+3*s+1+ab*(v+2)+cd*(u+2)+e*(u+2)*(v+2)-int(e>0)
        else:
            val=4*u*v+8*s+13+ab*(v+3)+cd*(u+3)+e*(u+3)*(v+3)-int(e>0)
        best=max(best,val)
    return best


# Independent semantic checker. No calls to the state recurrence inside
# direct_score: enumerate set partitions and take minimal subtree hulls.
@lru_cache(None)
def partitions(n):
    if n==0:return ((),)
    out=[]
    for p in partitions(n-1):
        out.append(p+((n-1,),))
        for k in range(len(p)):out.append(p[:k]+(p[k]+(n-1,),)+p[k+1:])
    return tuple(out)


def direct_score(adj,types,q,one=True,root=0):
    term=[i for i,t in enumerate(types) if t!='S']; roots=set(i for i,t in enumerate(types) if t=='Y')
    paths={}
    for v in range(len(adj)):
        def visit(u,p,mask):
            paths[v,u]=mask
            for t in adj[u]:
                if t!=p:visit(t,u,mask|(1<<t))
        visit(v,-1,1<<v)
    C=P=Q=0
    for part in partitions(len(term)):
        blocks=[tuple(term[i] for i in B) for B in part]
        nr=[sum(v in roots for v in B) for B in blocks]
        if sum(k==0 for k in nr)>1 or (one and any(k>1 for k in nr)):continue
        hulls=[]; edges=0; used=0;good=True
        for B in blocks:
            h=0
            for v in B:h|=paths[B[0],v]
            if h&used:good=False;break
            hulls.append(h);used|=h;edges+=h.bit_count()-1
        if not good:continue
        if all(nr):C+=q**edges
        for i,B in enumerate(blocks):
            if not all(nr[j] for j in range(len(nr)) if i!=j):continue
            ext=hulls[i]|paths[B[0],root]
            if ext&(used^hulls[i]):continue
            weight=q**(edges+(ext^hulls[i]).bit_count())
            if nr[i]:Q+=weight
            else:P+=weight
    return C,P,Q


@lru_cache(None)
def shapes(x,y):
    if x+y==1:return ('X' if x else 'Y',)
    out=set()
    for i in range(x+1):
        for j in range(y+1):
            if i+j==0 or i+j==x+y or (i,j)>(x-i,y-j):continue
            for a in shapes(i,j):
                for b in shapes(x-i,y-j):out.add(tuple(sorted((a,b),key=repr)))
    return tuple(sorted(out,key=repr))


def binary_graph(t):
    adj=[];types=[]
    def visit(t,p):
        v=len(types);types.append(t if isinstance(t,str) else 'S');adj.append([])
        if p>=0:adj[p].append(v);adj[v].append(p)
        if isinstance(t,tuple):
            for a in t:visit(a,v)
    visit(t,-1)
    return adj,types


def binary_count(t,one=True):
    if t=='X':return (0,1,0)
    if t=='Y':return (1,0,1)
    return join(*(binary_count(a,one) for a in t),one)


def selftest():
    nchecked=0
    for n in range(1,8):
        for x in range(n+1):
            for t in shapes(x,n-x):
                adj,types=binary_graph(t)
                for one in (True,False):
                    assert binary_count(t,one)==direct_score(adj,types,1,one)==tree_state(adj,types,1,one)
                    if n<=5:
                        q=Fraction(2,3)
                        assert direct_score(adj,types,q,one)==tree_state(adj,types,q,one)
                nchecked+=1
            if n-x:
                for one in (True,False):
                    assert optimum_binary(x,n-x,one)[0]==max(binary_count(t,one)[0] for t in shapes(x,n-x))
    print('PASS direct partition/hull checks for',nchecked,'colored binary shapes (both modes)')
    for x in range(11):
        for one in (True,False):
            assert optimum_binary(x,3,one)[0]==exact_three(x,1,one)
            assert optimum_binary(x,4,one)[0]==exact_four_critical(x,one)
    print('PASS critical y=3,4 closed forms versus exact binary DP for x=0..10')
    for x in range(7):
        for q in (Fraction(1,3),Fraction(2,3),Fraction(9,10),Fraction(1)):
            for one in (True,False):
                val,(types,adj)=root_core_optimum(x,3,q,one)
                assert val==exact_three(x,q,one)==direct_score(adj,types,q,one)[0]
                val2,_=root_core_optimum(x,2,q,one)
                assert val2==q**x*(x+1+(0 if one else q))
    print('PASS weighted reduced core enumeration, direct optimal witness hulls, y=2,3 x=0..6')
    for one in (True,False):
        for x in range(6):
            assert root_core_optimum(x,4,1,one)[0]==exact_four_critical(x,one)
    print('PASS four-root critical formula versus reduced root-core enumeration x=0..5')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--test',action='store_true')
    parser.add_argument('--x',type=int,default=5)
    parser.add_argument('--y',type=int,default=3)
    parser.add_argument('--q',type=Fraction,default=Fraction(1))
    parser.add_argument('--some',action='store_true')
    args=parser.parse_args()
    if args.test:selftest()
    else:
        one=not args.some
        if args.q==1:print(optimum_binary(args.x,args.y,one))
        else:print(root_core_optimum(args.x,args.y,args.q,one))
