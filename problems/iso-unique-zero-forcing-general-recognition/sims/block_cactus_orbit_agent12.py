"""Exact min-cost/orbit DP for clique-or-cycle block graphs; small literal oracle."""
from collections import defaultdict
from itertools import combinations
from math import comb, gcd
import random
import networkx as nx

def put(d,k,c,n):
    if n==0:return
    if k not in d or c<d[k][0]:d[k]=(c,n)
    elif c==d[k][0]:d[k]=(c,d[k][1]+n)

def fold(a,b,op):
    out={}
    for x,(c,n) in a.items():
        for y,(d,m) in b.items():put(out,op(x,y),c+d,n*m)
    return out

def mapped(a,fn):
    out={}
    for x,(c,n) in a.items():put(out,fn(x),c,n)
    return out

def cap(c):return min(2,c)

JID=frozenset(((0,0,0),(1,0,1)))
def join(a,b):
    return frozenset((t,cap(c+d),e|f) for t,c,e in a for u,d,f in b if t==u)

def allowed(t,c):return t==1 or c!=1

CID=tuple(frozenset(((0,0),)) for _ in range(3))
def clift(q):
    return tuple(frozenset((t,e) for t,c,e in q if allowed(t,cap(c+tau))) for tau in range(3))
def cjoin(a,b):
    return tuple(frozenset((cap(x+y),e|f) for x,e in p for y,f in q) for p,q in zip(a,b))
def cbound(a):
    return frozenset((t,c,e|t) for t in (0,1) for tau in range(3) for c,e in a[tau] if cap(t+c)==tau)
def cbad(a):return any((tau,1) in a[tau] for tau in range(3))

MID=frozenset((i,i,0) for i in range(4))
def mlift(q):
    return frozenset((2*a+b,2*b+d,e) for b,c,e in q for a in (0,1) for d in (0,1) if allowed(b,cap(c+a+d)))
def mul(a,b):
    return frozenset((x,z,e|f) for x,y,e in a for w,z,f in b if y==w)
def mbound(m):
    return frozenset((t,a+b,e|t) for t in (0,1) for a in (0,1) for b in (0,1) for e in (0,1) if (2*t+b,2*a+t,e) in m)
def mbad(m):return any(x==y and e for x,y,e in m)
def power(a,k,op,identity):
    p=identity
    for _ in range(k):p=op(p,a)
    return p

def multiset_groups(children,lift,op,identity):
    groups=defaultdict(list)
    for typ,dp in children:groups[typ].append(dp)
    out={identity:(0,1)}
    for copies in groups.values():
        assert all(q==copies[0] for q in copies)
        m=len(copies); d={(0,identity):(0,1)}
        for state,(cost,num) in copies[0].items():
            sig=lift(state); powers=[identity]
            for j in range(m):powers.append(op(powers[-1],sig))
            nxt={}
            for (used,a),(c,n) in d.items():
                for j in range(m-used+1):
                    put(nxt,(used+j,op(a,powers[j])),c+j*cost,n*comb(num+j-1,j))
            d=nxt
        group={a:v for (used,a),v in d.items() if used==m}
        out=fold(out,group,op)
    return out

def sequence_dp(children,repeat=1):
    out={MID:(0,1)}
    for _,q in children:
        d={}
        for state,(cost,num) in q.items():put(d,mlift(state),cost*repeat,num)
        out=fold(out,d,mul)
    return out

def palindrome_dp(children):
    k=len(children); out={MID:(0,1)}
    if k%2:out=sequence_dp(children[k//2:k//2+1])
    for i in range(k//2-1,-1,-1):
        assert children[i]==children[k-1-i]
        d={}
        for st,(cost,num) in children[i][1].items():
            m=mlift(st)
            for p,(c,n) in out.items():put(d,mul(mul(m,p),m),2*cost+c,num*n)
        out=d
    return out

def cycle_dp(children,rooted):
    k=len(children); types=[x[0] for x in children]
    output=mbound if rooted else mbad
    ident=mapped(sequence_dp(children),output)
    fixed={s:n for s,(c,n) in ident.items()}; group=1
    def accrue(d):
        nonlocal group
        group+=1
        for s,(c,n) in mapped(d,output).items():
            if s in ident and c==ident[s][0]:fixed[s]+=n
    if rooted:
        if types==types[::-1]:accrue(palindrome_dp(children))
    else:
        for r in range(1,k):
            if all(types[i]==types[(i+r)%k] for i in range(k)):
                d=gcd(k,r); q=sequence_dp(children[:d],k//d)
                accrue(mapped(q,lambda m:power(m,k//d,mul,MID)))
        for r in range(k):
            if not all(types[i]==types[(r-i)%k] for i in range(k)):continue
            j=next((j for j in range(k) if (r-2*j)%k==k-1),None)
            if j is not None:
                rot=children[j:]+children[:j];accrue(palindrome_dp(rot))
            else:
                j=next(j for j in range(k) if (r-2*j)%k==0)
                rot=children[j:]+children[:j]
                accrue(fold(sequence_dp(rot[:1]),palindrome_dp(rot[1:]),mul))
    assert all(n%group==0 for n in fixed.values())
    return {s:(c,fixed[s]//group) for s,(c,n) in ident.items()}

def block_kind(g,vs):
    h=g.subgraph(vs); k=len(vs)
    if h.number_of_edges()==k*(k-1)//2:return 1
    if k>=4 and all(h.degree(v)==2 for v in vs):return 2
    return 0

def connected_dp(g):
    blocks=list(nx.biconnected_components(g))
    kinds=[block_kind(g,b) for b in blocks]
    if not all(kinds):raise ValueError('not clique-or-cycle blocks')
    T=nx.Graph();T.add_nodes_from((0,v) for v in g)
    for i,b in enumerate(blocks):
        for v in b:T.add_edge((1,i),(0,v))
    root=min(nx.center(T)) # two centers have distinct node kinds; vertex preferred
    def vertex(v,p):
        children=[block(w[1],v) for w in T[0,v] if w!=p]
        typ=(0,tuple(sorted(t for t,d in children)))
        agg=multiset_groups(children,lambda x:x,join,JID); out={}
        for q,(cost,num) in agg.items():
            put(out,q,cost,num)
            put(out,frozenset(z for z in q if z[0]==0),cost+1,num)
        return typ,out
    def block(i,p):
        vs=blocks[i]; k=kinds[i]
        if k==1:
            children=[vertex(v,(1,i)) for v in vs if v!=p]
            typ=(1,tuple(sorted(t for t,d in children)))
            agg=multiset_groups(children,clift,cjoin,CID)
            return typ,mapped(agg,cbound if p is not None else cbad)
        h=g.subgraph(vs); start=p if p is not None else min(vs)
        order=[start,next(iter(h[start]))]
        while True:
            w=next(w for w in h[order[-1]] if w!=order[-2])
            if w==start:break
            order.append(w)
        if p is not None:order=order[1:]
        children=[vertex(v,(1,i)) for v in order]; seq=tuple(t for t,d in children)
        if p is not None:canon=min(seq,seq[::-1])
        else:canon=min(s[j:]+s[:j] for s in (seq,seq[::-1]) for j in range(len(s)))
        return (2,canon),cycle_dp(children,p is not None)
    if root[0]==0:
        typ,d=vertex(root[1],None)
        d=mapped(d,lambda q:any(e and allowed(t,c) for t,c,e in q))
    else:typ,d=block(root[1],None)
    return typ,d[False]

def dp(g):
    groups=defaultdict(list)
    for cc in nx.connected_components(g):
        typ,pair=connected_dp(g.subgraph(cc));groups[typ].append(pair)
    cost=0;count=1
    for copies in groups.values():
        assert all(x==copies[0] for x in copies)
        c,n=copies[0];m=len(copies);cost+=c*m;count*=comb(n+m-1,m)
    return cost,count

def forces(g,s):
    b=set(s)
    while True:
        nxt=set()
        for v in b:
            w=set(g[v])-b
            if len(w)==1:nxt.update(w)
        if not nxt:return len(b)==len(g)
        b.update(nxt)

def literal(g):
    for k in range(len(g)+1):
        reps=[]
        for s in combinations(g,k):
            if not forces(g,s):continue
            h=g.copy();nx.set_node_attributes(h,{v:v in s for v in h},'blue')
            if not any(nx.is_isomorphic(h,r,node_match=lambda a,b:a['blue']==b['blue']) for r in reps):reps.append(h)
        if reps:return k,len(reps)

def random_graph(rng,n):
    g=nx.empty_graph(1)
    while len(g)<n:
        r=rng.choice(list(g));m=rng.randint(1,min(5,n-len(g)));vs=[r]+list(range(len(g),len(g)+m));g.add_nodes_from(vs)
        if m>=3 and rng.randrange(2):g.add_edges_from(zip(vs,vs[1:]+vs[:1]))
        else:g.add_edges_from(combinations(vs,2))
    return g

def check():
    atlas=0; by_kind=defaultdict(int)
    for g in nx.graph_atlas_g():
        if not all(block_kind(g,b) for b in nx.biconnected_components(g)):continue
        a=dp(g);b=literal(g);assert a==b,(g.edges,a,b)
        atlas+=1;by_kind[len(g)]+=1
    rng=random.Random(9217)
    for i in range(250):
        g=random_graph(rng,rng.randint(2,11));a=dp(g);b=literal(g);assert a==b,(g.edges,a,b)
    print('PASS atlas',atlas,dict(by_kind),'random',250)
    for n in [10,20,50]:
        for g in [nx.cycle_graph(n),nx.complete_graph(n),nx.star_graph(n-1)]:
            print('structured',len(g),g.number_of_edges(),dp(g))
if __name__=='__main__':check()
