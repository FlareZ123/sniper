#!/usr/bin/env python3
"""Exact affine chamber comparison of special-root bearing decks of odd cacti.
Works for fixed cycle rank and number of true leaves (subcubic, rank >= 2).
No length cutoff. Python standard library only (optional witness search uses scipy).
"""
from collections import Counter, defaultdict
from itertools import product, permutations
from functools import lru_cache
from dataclasses import dataclass
from math import gcd
import argparse, time, json

# Integer affine rows: final coordinate is constant. Equalities are unoriented;
# inequalities always mean row >= 0, and may only be scaled positively.
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def sub(a,b):return add(a,mul(-1,b))
def con(d,k):return (0,)*d+(k,)
def var(d,i):return tuple(int(i==j) for j in range(d+1))
def su(xs,d):
    a=con(d,0)
    for b in xs:a=add(a,b)
    return a
def piv(a):return next(i for i,x in enumerate(a) if x)
def norm(a,eq=False):
    g=gcd(*a)
    if not g:return a
    if eq and a[piv(a)]<0:g=-g
    return tuple(x//g for x in a)
def eliminate(a,b,i,eq=False):
    if not a[i]:return a
    g=gcd(a[i],b[i]);assert b[i]>0
    return norm(sub(mul(b[i]//g,a),mul(a[i]//g,b)),eq)
@lru_cache(300000)
def extend(B,a):
    a=norm(a,True)
    for b in B:a=eliminate(a,b,piv(b),True)
    if not any(a):return B
    i=piv(a)
    if i==len(a)-1:return None
    return tuple(sorted([eliminate(b,a,i,True) for b in B]+[a],key=piv))
def extendmany(B,rows):
    for a in rows:
        B=extend(B,a)
        if B is None:return None
    return B
def reduce(B,a,eq=False):
    for b in B:a=eliminate(a,b,piv(b),eq)
    return a
@lru_cache(100000)
def fm(rows):
    S=set(rows)
    if any(not any(a[:-1]) and a[-1]<0 for a in S):return False
    S={a for a in S if any(a[:-1])}
    while S:
        d=len(next(iter(S)))-1
        def cost(i):
            p=sum(a[i]>0 for a in S);n=sum(a[i]<0 for a in S)
            return (p*n,p+n,i) if p+n else (10**100,0,i)
        i=min(range(d),key=cost)
        P=[a for a in S if a[i]>0];N=[a for a in S if a[i]<0]
        T={a for a in S if not a[i]}
        for a,b in product(P,N):
            g=gcd(a[i],b[i]);r=norm(add(mul(-b[i]//g,a),mul(a[i]//g,b)))
            if any(r[:-1]):T.add(r)
            elif r[-1]<0:return False
        S=T
    return True

def feasible(B,I,full=False):
    if B is None:return False
    R={reduce(B,a) for a in I}
    if any(not any(a[:-1]) and a[-1]<0 for a in R):return False
    return fm(tuple(sorted(R))) if full else True

def L(a):return a[:-1]+(0,)*(len(a)-1)+a[-1:]
def R(a):return (0,)*(len(a)-1)+a

def edge(u,v):return (min(u,v),max(u,v))
@dataclass(frozen=True)
class Top:
    cycles: tuple
    bridges: tuple
    n: int
    def cadj(self):return {v:i for i,C in enumerate(self.cycles) for v in C}
    def badj(self):
        A=[[] for i in range(self.n)]
        for u,v in self.bridges:A[u].append(v);A[v].append(u)
        return A
    def edges(self):
        return tuple(sorted(self.bridges+tuple(edge(u,C[(i+1)%len(C)]) for C in self.cycles for i,u in enumerate(C))))

def decompose(E):
    n=1+max(max(e) for e in E);B=[];cy=[]
    # Test bridges by deleting exactly one edge instance, not all parallel copies.
    for i,(u,v) in enumerate(E):
        S={u};Q=[u]
        while Q:
            x=Q.pop()
            for j,(a,b) in enumerate(E):
                if i==j:continue
                y=b if a==x else a if b==x else -1
                if y>=0 and y not in S:S.add(y);Q.append(y)
        (cy if v in S else B).append((u,v))
    A=defaultdict(list)
    for i,(u,v) in enumerate(cy):A[u].append((v,i));A[v].append((u,i))
    assert all(len(a)==2 for a in A.values())
    C=[];remaining=set(A)
    while remaining:
        u=min(remaining);c=[u];v,j=A[u][0]
        while v!=u:
            c.append(v);v,j=next((x,k) for x,k in A[v] if k!=j)
        remaining.difference_update(c);C.append(tuple(c))
    return Top(tuple(C),tuple(sorted(B)),n)

def topcode(T):
    C=T.cadj();B=T.badj()
    def branch(v,p):
        if v in C:
            a=T.cycles[C[v]];i=a.index(v)
            w=tuple(branch(B[a[(i+j)%len(a)]][0],a[(i+j)%len(a)]) for j in range(1,len(a)))
            return ('c',min(w,w[::-1]))
        return ('t',tuple(sorted(branch(u,v) for u in B[v] if u!=p)))
    words=[]
    for a in T.cycles:
        w=tuple(branch(B[v][0],v) for v in a)
        words.append(min(w[i:]+w[:i] for w in (w,w[::-1]) for i in range(len(a))))
    return min(words)

def topologies(rank,leaves):
    # rank=2 base has two loop vertices joined by a bridge. For rank>2,
    # attach a new cycle by subdividing any edge and joining a loop vertex.
    E=((0,0),(0,1),(1,1));tops=[decompose(E)]
    for k in range(2,rank):
        new={}
        for T in tops:
            E=list(T.edges());q=T.n;w=q+1
            for i,(u,v) in enumerate(E):
                F=E[:i]+E[i+1:]+[edge(u,q),edge(v,q),edge(q,w),(w,w)]
                U=decompose(tuple(sorted(F)));new.setdefault(topcode(U),U)
        tops=list(new.values())
    for k in range(leaves):
        new={}
        for T in tops:
            E=list(T.edges());q=T.n;w=q+1
            for i,(u,v) in enumerate(E):
                F=E[:i]+E[i+1:]+[edge(u,q),edge(v,q),edge(q,w)]
                U=decompose(tuple(sorted(F)));new.setdefault(topcode(U),U)
        tops=list(new.values())
    return tops

@lru_cache(None)
def topo_isos(A,B):
    if topcode(A)!=topcode(B):return ()
    ca,cb=A.cadj(),B.cadj();ba,bb=A.badj(),B.badj()
    def merge(local,children):
        for ms in product(*children):
            m=dict(local)
            for x in ms:m.update(x)
            yield m
    def walk(u,p,v,q):
        if (u in ca)!=(v in cb):return
        if u in ca:
            a=A.cycles[ca[u]];b=B.cycles[cb[v]];m=len(a)
            if m!=len(b):return
            i=a.index(u);j=b.index(v)
            for dr in (1,-1):
                local=tuple((a[(i+s)%m],b[(j+dr*s)%m]) for s in range(m))
                children=[tuple(walk(ba[x][0],x,bb[y][0],y)) for x,y in local[1:]]
                yield from merge(local,children)
        else:
            x=[a for a in ba[u] if a!=p];y=[a for a in bb[v] if a!=q]
            if len(x)!=len(y):return
            for yy in permutations(y):
                yield from merge(((u,v),),[tuple(walk(a,u,b,v)) for a,b in zip(x,yy)])
    a=A.cycles[0];m=len(a);out=set()
    for b in B.cycles:
        if len(b)!=m:continue
        for i in range(m):
            for dr in (1,-1):
                local=tuple((a[s],b[(i+dr*s)%m]) for s in range(m))
                children=[tuple(walk(ba[x][0],x,bb[y][0],y)) for x,y in local]
                for M in merge(local,children):
                    p=tuple(M[i] for i in range(A.n));assert len(set(p))==A.n
                    assert tuple(sorted(edge(p[u],p[v]) for u,v in A.edges()))==B.edges()
                    out.add(p)
    return tuple(sorted(out))

@dataclass(frozen=True)
class Cy:
    vs: tuple
    h: tuple
    arcs: tuple
    sts: tuple # matrix indexed by sites, clockwise directed intervals
@dataclass(frozen=True)
class Case:
    T: Top
    cy: tuple
    br: tuple
    eq: tuple
    iq: tuple
    cards: tuple
    id: int

comp={-1:2,0:1,1:0,2:-1}
def chamber(vs,d,offset):
    m=len(vs);h=var(d,offset);one=con(d,1)
    arcs=tuple(var(d,offset+i) for i in range(1,m))
    arcs=arcs+(sub(add(mul(2,h),one),su(arcs,d)),)
    base=(sub(h,one),)+tuple(sub(a,one) for a in arcs)
    pairs=[(i,j,sub(su(arcs[i:j],d),h)) for i in range(m) for j in range(i+1,m)]
    def dfs(k,sts,E,I,B):
        if k==len(pairs):
            S=[[None]*m for i in range(m)]
            for (i,j,_),s in zip(pairs,sts):S[i][j]=s;S[j][i]=comp[s]
            yield Cy(vs,h,arcs,tuple(map(tuple,S))),E,I
            return
        i,j,a=pairs[k]
        for s in ((-1,0) if m==2 else (-1,0,1,2)):
            e=() if s not in (0,1) else (sub(a,con(d,s)),)
            q=(sub(mul(-1,a),one),) if s==-1 else (sub(a,con(d,2)),) if s==2 else ()
            F=extendmany(B,e)
            if feasible(F,I+q,True):yield from dfs(k+1,sts+(s,),E+e,I+q,F)
    yield from dfs(0,(),(),base,())

def make_cards(T,cy,br,d):
    ca=T.cadj();ba=T.badj();N=T.n
    qadj=defaultdict(list)
    for u,v,l in br:
        a=N+ca[u] if u in ca else u;b=N+ca[v] if v in ca else v
        qadj[a].append((b,v));qadj[b].append((a,u))
    def entry(root,ci):
        if root in cy[ci].vs:return root
        def visit(u,p):
            for v,w in qadj[u]:
                if v==p:continue
                if v==N+ci:return w
                z=visit(v,u)
                if z is not None:return z
        return visit(N+ca[root] if root in ca else root,-1)
    cards=[]
    for root in range(N):
        A=defaultdict(list)
        def ed(u,v,l):A[u].append((v,l));A[v].append((u,l))
        for u,v,l in br:ed(u,v,l)
        nxt=N
        for ci,C in enumerate(cy):
            i=C.vs.index(entry(root,ci));m=len(C.vs)
            for dr in (1,-1):
                j=i;acc=con(d,0);s=-1
                for _ in range(m-1):
                    k=(j+dr)%m;s=C.sts[i][k] if dr==1 else C.sts[k][i]
                    if s>0:break
                    l=C.arcs[j if dr==1 else k];ed(C.vs[j],C.vs[k],l);acc=add(acc,l);j=k
                    if s==0:break
                if s!=0:ed(C.vs[j],nxt,sub(C.h,acc));nxt+=1
        assert sum(len(a) for a in A.values())==2*(len(A)-1)
        assert len(A[root])==len(ba[root])+2*int(root in ca)
        def tree(u,p):
            out=[]
            for v,l in A[u]:
                if v==p:continue
                w=u
                while len(A[v])==2:
                    z,k=next((z,k) for z,k in A[v] if z!=w);w,v=v,z;l=add(l,k)
                out.append((l,tree(v,w)))
            return tuple(out)
        cards.append(tree(root,-1))
    return tuple(cards)

def cases(Ts):
    out=[]
    for T in Ts:
        d=len(T.edges());k=0;C=[]
        for vs in T.cycles:C.append(tuple(chamber(vs,d,k)));k+=len(vs)
        br=tuple((u,v,var(d,k+i)) for i,(u,v) in enumerate(T.bridges));assert k+len(br)==d
        for ch in product(*C):
            cy=tuple(c[0] for c in ch);E=tuple(e for c in ch for e in c[1]);I=tuple(e for c in ch for e in c[2])+tuple(sub(l,con(d,1)) for u,v,l in br)
            out.append(Case(T,cy,br,E,I,make_cards(T,cy,br,d),len(out)))
    return out

@lru_cache(None)
def shape(t):return tuple(sorted(shape(s) for l,s in t))
@lru_cache(100000)
def matches(t,u):
    if shape(t)!=shape(u):return ()
    if not t:return ((),)
    out=set()
    for p in permutations(range(len(u))):
        rec=[matches(t[i][1],u[j][1]) for i,j in enumerate(p)]
        if any(not x for x in rec):continue
        E=[norm(sub(L(t[i][0]),R(u[j][0])),True) for i,j in enumerate(p)]
        for x in product(*rec):out.add(tuple(sorted(set(E+[a for q in x for a in q]))))
    return tuple(sorted(out))

def iso_templates(A,B):
    out=set();bbr={edge(u,v):l for u,v,l in B.br}
    for p in topo_isos(A.T,B.T):
        E=[sub(L(l),R(bbr[edge(p[u],p[v])])) for u,v,l in A.br]
        for C in A.cy:
            D=next(D for D in B.cy if set(D.vs)=={p[u] for u in C.vs});m=len(C.vs)
            E.append(sub(L(C.h),R(D.h)))
            if m==2:E.append(sub(L(C.arcs[0]),R(D.arcs[0])))
            if m>2:
                db={edge(u,D.vs[(i+1)%m]):D.arcs[i] for i,u in enumerate(D.vs)}
                for i,u in enumerate(C.vs):E.append(sub(L(C.arcs[i]),R(db[edge(p[u],p[C.vs[(i+1)%m]])])))
        out.add(tuple(sorted(set(norm(a,True) for a in E))))
    return tuple(sorted(out))

def compare(A,B,stats,term):
    I=tuple(map(L,A.iq))+tuple(map(R,B.iq));E=extendmany((),tuple(map(L,A.eq))+tuple(map(R,B.eq)));assert feasible(E,I)
    iso=iso_templates(A,B);n=A.T.n
    M=[[matches(t,u) for u in B.cards] for t in A.cards];memo=set()
    def dfs(X,Y,E):
        key=(X,Y,E)
        if key in memo:return
        memo.add(key);stats['states']+=1
        if any(all(not any(reduce(E,a,True)) for a in P) for P in iso):stats['iso']+=1;return
        if not X:
            if feasible(E,I,True):stats['terminal']+=1;term(A,B,E,I,iso)
            else:stats['infeasible_terminal']+=1
            return
        x=min(X,key=lambda x:sum(len(M[x][y]) for y in Y));X1=tuple(z for z in X if z!=x)
        for y in Y:
            for rows in M[x][y]:
                stats['matches']+=1;F=extendmany(E,rows)
                if F is None:stats['inconsistent']+=1;continue
                if not feasible(F,I):stats['negative_constant']+=1;continue
                dfs(X1,tuple(z for z in Y if z!=y),F)
    dfs(tuple(range(n)),tuple(range(n)),E)

def ev(a,x):return sum(u*v for u,v in zip(a,tuple(x)+(1,)))
def weighted_tree(t,x):return tuple(sorted((ev(l,x),weighted_tree(s,x)) for l,s in t))
def expand(A,x):
    # Literal graph expansion, used only for validation or witnesses.
    G=[set() for i in range(A.T.n)]
    def e(u,v):assert u!=v and v not in G[u];G[u].add(v);G[v].add(u)
    def path(u,v,l):
        assert l>=1
        for i in range(l-1):
            w=len(G);G.append(set());e(u,w);u=w
        e(u,v)
    for C in A.cy:
        for i,u in enumerate(C.vs):path(u,C.vs[(i+1)%len(C.vs)],ev(C.arcs[i],x))
    for u,v,l in A.br:path(u,v,ev(l,x))
    return G

def bfs_card(G,r,weighted=False):
    D={r:0};Q=[r];A=defaultdict(list);p={r:None}
    for u in Q:
        for v in G[u]:
            if v not in D:D[v]=D[u]+1;Q.append(v);p[v]=u;A[u].append(v)
            elif D[v]==D[u]+1:assert p[v]==u
    assert len(D)==len(G)
    def f(u):
        ans=[]
        for v in A[u]:
            l=1
            if weighted:
                while len(A[v])==1:v=A[v][0];l+=1
            ans.append((l,f(v)))
        return tuple(sorted(ans))
    return f(r)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--rank',type=int,default=2);ap.add_argument('--leaves',type=int,default=2);ap.add_argument('--json');args=ap.parse_args()
    t=time.time();T=topologies(args.rank,args.leaves);print('topologies',len(T),flush=True)
    C=cases(T);print('chambers',len(C),'sec',round(time.time()-t,3),flush=True)
    groups=defaultdict(list)
    for A in C:groups[tuple(sorted(map(shape,A.cards)))].append(A)
    print('shape groups',len(groups),'pairs',sum(len(g)*(len(g)+1)//2 for g in groups.values()),flush=True)
    stats=Counter();res=[]
    def term(A,B,E,I,iso):
        res.append((A.id,B.id,E,I,iso));print('terminal',A.id,B.id,'rank',len(E),'number',len(res),flush=True)
    for g in groups.values():
        for i,A in enumerate(g):
            for B in g[i:]:compare(A,B,stats,term)
    print('DONE',dict(stats),'sec',round(time.time()-t,3),flush=True)
    if args.json:
        with open(args.json,'w') as f:json.dump(res,f)
if __name__=='__main__':main()
