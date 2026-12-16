#!/usr/bin/env python3
"""Exact 2-local graded module DP. No finite precision arithmetic.
Module axes carry (degree, order), where 0 means free over Z_(2).
Sparse columns store active multiplication maps; shifts are immaterial.
"""
from collections import defaultdict, Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
import sys

def div(a,b):
    if isinstance(a,int) and isinstance(b,int) and a%b==0:return a//b
    z=F(a)/F(b); assert z.denominator%2
    return z.numerator if z.denominator==1 else z

def v2(a):
    n=abs(a.numerator); assert a.denominator%2
    return (n&-n).bit_length()-1 if n else 10**9

def reduce(a,o):
    if o:return (a.numerator*pow(a.denominator,-1,o))%o
    return a

def add(v,i,c):
    a=v.get(i,0)+c
    if a:v[i]=a
    elif i in v:del v[i]

def axpy(v,w,c):
    for i,a in w.items():add(v,i,c*a)

def mv(A,v,axes=None):
    w={}
    for i,c in v.items():axpy(w,A[i],c)
    if axes is not None:w={i:r for i,a in w.items() if (r:=reduce(a,axes[i][1]))}
    return w

def make(axes,maps):
    perm=sorted(range(len(axes)),key=lambda i:axes[i]); inv={i:j for j,i in enumerate(perm)}
    d0=min((d for d,o in axes),default=0)
    newax=tuple((axes[i][0]-d0,axes[i][1]) for i in perm)
    newmaps=[]
    for A in maps:
        C=[]
        for i in perm:
            col=[]
            for j,a in A[i].items():
                d,o=axes[j];a=reduce(a,o)
                if not a:continue
                di,oi=axes[i];assert d==di+1 and (not oi or o and reduce(oi*a,o)==0)
                col.append((inv[j],a))
            C.append(tuple(sorted(col)))
        newmaps.append(tuple(C))
    return newax,tuple(newmaps)

def cols(M,k):return [dict(c) for c in M[1][k]]
def high(M):return any(o>=4 for d,o in M[0])
def pure(M):return all(o for d,o in M[0])

def interval(a,o=0):
    return make([(d,o) for d in range(a)],[[{i+1:1} if i+1<a else {} for i in range(a)]])
A=interval(4)

def tensor(M,N):
    x,y=M[0],N[0]; n=len(y);m=len(x)
    ax=[(d+e,min(o,p) if o and p else o or p) for d,o in x for e,p in y]
    maps=[]
    for k in range(len(M[1])):
        maps.append([{j*n+t:c for j,c in M[1][k][i]} for i in range(m) for t in range(n)])
    for k in range(len(N[1])):
        maps.append([{i*n+j:c for j,c in N[1][k][t]} for i in range(m) for t in range(n)])
    return make(ax,maps)

# Invertible row operations, applied in order. Retain the list rather than
# maintaining a second mutable inverse matrix.
def row(v,op,back=False):
    tag,i,j,c=op
    if tag=='s':
        a,b=v.pop(i,0),v.pop(j,0)
        if a:v[j]=a
        if b:v[i]=b
    elif tag=='m':
        if i in v:v[i]=v[i]*(div(1,c) if back else c)
    elif tag=='a':add(v,i,(-c if back else c)*v.get(j,0))
    else:raise AssertionError(op)

def transformed(v,ops,back=False):
    w=dict(v)
    for op in (reversed(ops) if back else ops):row(w,op,back)
    return w

def diagonal(n,cs):
    """Sparse DVR elimination. Triangular pivot columns certify the full
    relation lattice, not just its reduction or determinant. U and V are
    exact inverse coordinate maps over Z_(2)."""
    cs=list({tuple(sorted(c.items())) for c in cs if c})
    cs.sort()
    rows=[{} for _ in range(n)]
    for j,c in enumerate(cs):
        for i,v in c:rows[i][j]=v
    U=[{i:1} for i in range(n)];V=[{i:1} for i in range(n)]
    piv=[];orders=[];used=set()
    for k in range(n):
        best=None
        for i in range(k,n):
            for j,a in rows[i].items():
                assert j not in used
                z=(v2(a),abs(a),len(rows[i]),i,j)
                if best is None or z<best:best=z
                if z[:2]==(0,1):break
            if best is not None and best[:2]==(0,1):break
        if best is None:break
        e,_,_,i,j=best;d=1<<e
        if i!=k:
            rows[i],rows[k]=rows[k],rows[i];U[i],U[k]=U[k],U[i];V[i],V[k]=V[k],V[i]
        u=div(d,rows[k][j]);assert v2(u)==0
        if u!=1:
            rows[k]={i:a*u for i,a in rows[k].items()};U[k]={i:a*u for i,a in U[k].items()};V[k]={i:div(a,u) for i,a in V[k].items()}
        for i in range(k+1,n):
            c=rows[i].get(j,0)
            if c:
                q=div(c,d);axpy(rows[i],rows[k],-q);axpy(U[i],U[k],-q);axpy(V[k],V[i],q)
                assert j not in rows[i]
        piv.append(j);orders.append(d);used.add(j)
    orders += [0]*(n-len(orders))
    # Full forward/inverse basis verification and both lattice inclusions.
    UC=[{} for _ in range(n)]
    for i,r in enumerate(U):
        for j,c in r.items():UC[j][i]=c
    for i,v in enumerate(V):assert mv(UC,v)=={i:1}
    for j,c in enumerate(cs):
        w=mv(UC,dict(c))
        assert all(rows[i].get(j)==a for i,a in w.items())
        assert all(orders[i] and v2(a)>=v2(orders[i]) for i,a in w.items())
    for i,j in enumerate(piv):
        w=mv(UC,dict(cs[j]));assert w.get(i)==orders[i] and all(k<=i for k in w)
    return orders,UC,V

def quotient(M,relations,keep=None):
    ax=M[0]; maps=[cols(M,k) for k in range(len(M[1]))]; keep=range(len(maps)) if keep is None else keep
    if not relations:return (M[0],tuple(M[1][k] for k in keep))
    by=defaultdict(list);rel=defaultdict(list)
    for i,(d,o) in enumerate(ax):
        by[d].append(i)
        if o:rel[d].append({i:o})
    for c in relations:
        if c:
            d=ax[next(iter(c))][0];assert all(ax[i][0]==d for i in c);rel[d].append(c)
    newax=[];newbasis=[];fwd={}
    for d,inds in sorted(by.items()):
        inv={i:j for j,i in enumerate(inds)}
        od,U,V=diagonal(len(inds),[{inv[i]:a for i,a in c.items()} for c in rel[d]])
        idx={i:len(newax)+j for j,i in enumerate(i for i,o in enumerate(od) if o!=1)}
        for i,o in enumerate(od):
            if o==1:continue
            v=V[i];assert mv(U,v)=={i:1}
            newax.append((d,o));newbasis.append({inds[j]:a for j,a in v.items()})
        for j,i in enumerate(inds):fwd[i]={idx[k]:a for k,a in U[j].items() if k in idx}
    newmaps=[]
    for k in keep:
        newmaps.append([mv(fwd,mv(maps[k],v,ax),newax) for v in newbasis])
    return make(newax,newmaps)

def poly(M,terms):
    ax=M[0];maps=[cols(M,k) for k in range(len(M[1]))]
    out=[]
    for i in range(len(ax)):
        w={}
        for c,p in terms:
            v={i:c}
            for k,e in p:
                for _ in range(e):v=mv(maps[k],v,ax)
                if not v:break
            axpy(w,v,1)
        w={j:r for j,a in w.items() if (r:=reduce(a,ax[j][1]))}
        if w:out.append(w)
    return out

def edgepoly(M,i,j):return poly(M,[(1,[(i,k),(j,3-k)]) for k in range(4)])

@lru_cache(1024)
def fuse(M,N):
    if M==A:return N
    if N==A:return M
    T=tensor(M,N);return quotient(T,poly(T,[(1,[(0,1)]),(-1,[(1,1)])]),[0])

@lru_cache(1024)
def bridge(M):
    T=tensor(A,M);return quotient(T,edgepoly(T,0,1),[0])

def components(M):
    """Components of simultaneous support of all retained maps."""
    n=len(M[0]);par=list(range(n))
    def root(i):
        while par[i]!=i:par[i]=par[par[i]];i=par[i]
        return i
    for A in M[1]:
        for i,c in enumerate(A):
            for j,a in c:par[root(j)]=root(i)
    groups=defaultdict(list)
    for i in range(n):groups[root(i)].append(i)
    for p in groups.values():
        inv={i:j for j,i in enumerate(p)}
        yield make([M[0][i] for i in p],[[{inv[j]:a for j,a in A[i]} for i in p] for A in M[1]])

@lru_cache(1024)
def raw_cycle(children):
    """Construct an actual saturated cycle, splitting only literal
    support components before closing (all actions are retained)."""
    P={A}
    for M in children:
        Q=set()
        for T in P:
            S=tensor(T,M);j=len(S[1])-1;S=quotient(S,edgepoly(S,j-1,j))
            Q.update(components(S))
        P=Q
    Q=set()
    for T in P:
        j=len(T[1])-1;T=quotient(T,edgepoly(T,j,0))
        if j%2==0:
            terms=[(1,[(0,3)])]
            for i in range(0,j,2):
                terms=[(c,p+[(i,a),(i+1,b),(i+2,2-a-b)]) for c,p in terms for a in range(3) for b in range(3-a)]
            T=quotient(T,poly(T,terms),[0])
        else:T=(T[0],T[1][:1])
        Q.update(split(T))
    return tuple(sorted(Q,key=repr))

@lru_cache(1024)
def fparts(M,N):return tuple(split(fuse(M,N)))
@lru_cache(1024)
def eparts(M):return tuple(split(bridge(M)))

def combine(P,Q):return {T for M in P for N in Q for T in fparts(M,N)}

@lru_cache(1024)
def cyc(children):
    """Use exact integral path direct sums for free intermediate vertices.
    For paths of length 1 only B occurs. For length >=2, a free
    A tensor_R A term and the parity residual occur. Shifts/multiplicities
    do not affect existence of a primary elementary divisor."""
    # root is retained even though its module is A
    n=len(children)+1;M=(A,)+children
    terminals=[0]+[i for i in range(1,n) if M[i]!=A]
    if len(terminals)==1:return (A,interval(3)) if n%2 else (A,)
    if len(terminals)==n:return raw_cycle(children)
    gaps=[(terminals[(i+1)%len(terminals)]-v)%n for i,v in enumerate(terminals)]
    k=len(terminals);out=set()
    for choices in product(*[('B',) if d==1 else ('F','B' if d%2 else 'D') for d in gaps]):
        par=list(range(k))
        def root(i):
            while par[i]!=i:par[i]=par[par[i]];i=par[i]
            return i
        for i,c in enumerate(choices):
            if c=='D':par[root(i)]=root((i+1)%k)
        vertices={root(i) for i in range(k)};mods={v:{A} for v in vertices}
        for i,j in enumerate(terminals):mods[root(i)]=combine(mods[root(i)],{M[j]})
        r=root(0);edges=[(root(i),root((i+1)%k)) for i,c in enumerate(choices) if c=='B']
        if 'F' not in choices:
            if len(edges)==0:
                assert len(vertices)==1;out.update(mods[r]);continue
            if len(edges)==1:
                assert len(vertices)==1 and n%2;out.update(combine(mods[r],{interval(3)}));continue
            # The residual all-B cyclic block. With two parallel edges
            # there is only one relation; otherwise choose cyclic order.
            if len(edges)==2:
                assert len(vertices)==2
                v=next(v for v in vertices if v!=r);out.update(combine(mods[r],{T for N in mods[v] for T in eparts(N)}));continue
            order=[]
            for i,j in edges:
                order.append(i)
            assert len(set(order))==len(order)==len(vertices)
            q=order.index(r);order=order[q:]+order[:q]
            for cs in product(*(mods[v] for v in order[1:])):
                out.update(combine(mods[r],set(raw_cycle(cs))))
            continue
        # Cutting one or more paths yields a forest, possibly disconnected.
        adj={v:set() for v in vertices}
        for i,j in edges:
            assert i!=j and j not in adj[i];adj[i].add(j);adj[j].add(i)
        seen=set()
        def tree(v,p):
            assert v not in seen;seen.add(v);P=mods[v]
            for w in sorted(adj[v]-{p}):P=combine(P,{T for N in tree(w,v) for T in eparts(N)})
            return P
        P=tree(r,-1);detached=[]
        for v in sorted(vertices):
            if v not in seen:detached.append(tree(v,-1))
        # A detached module contributes only its additive axes (as shifts).
        # For a precise existence test tensor with each possible cyclic order.
        for Q in detached:
            orders={o for N in Q for d,o in N[0]};P={T for S in P for o in orders for T in (S,) if o==0}|{T for S in P for o in orders if o for T in components(tensor_scalar(S,o))}
        out.update(P)
    return tuple(sorted(out,key=repr))

def tensor_scalar(S,o):
    return make([(d,min(p,o) if p else o) for d,p in S[0]],[cols(S,k) for k in range(len(S[1]))])

def powers(M):
    ax=M[0];X=cols(M,0);P=[[{i:1} for i in range(len(ax))]]
    for _ in range(4):P.append([mv(X,v,ax) for v in P[-1]])
    assert not any(P[4]);return P

@lru_cache(1024)
def split(M):
    ax=M[0];X=cols(M,0);n=len(ax)
    if n==0:return ()
    adj=[set() for _ in ax]
    for i,c in enumerate(X):
        for j in c:adj[i].add(j);adj[j].add(i)
    seen=set();parts=[]
    for i in range(n):
        if i in seen:continue
        todo=[i];seen.add(i);part=[]
        while todo:
            j=todo.pop();part.append(j)
            for k in adj[j]-seen:seen.add(k);todo.append(k)
        parts.append(sorted(part))
    if len(parts)>1:
        out=[]
        for p in parts:
            inv={i:j for j,i in enumerate(p)}
            out.extend(split(make([ax[i] for i in p],[[{inv[j]:a for j,a in X[i].items()} for i in p]])))
        return tuple(out)
    P=powers(M)
    for l in range(4,0,-1):
        for i,(s,o) in enumerate(ax):
            if P[l][i]:continue
            for j,c in P[l-1][i].items():
                if ax[j]!=(s+l-1,o) or v2(c)!=0:continue
                if any(reduce(P[l][k].get(j,0),o) for k,(d,_) in enumerate(ax) if d==s-1):continue
                I=interval(l,o)
                if n==l:return (I,)
                N=quotient(M,[P[k][i] for k in range(l)])
                assert Counter(p for d,p in ax)==Counter(p for d,p in I[0])+Counter(p for d,p in N[0])
                return (I,)+split(N)
    return (M,)

# Vertex-minimal ordinary cacti: b odd blocks, e=sum(extra vertices).
# Allowed primitives for e<=2: triangle (1,0), bridge (0,1), pentagon (1,2).
# Store each state at Pareto-minimal (b,e) costs, never conflate them.
class Found(Exception):pass
class DP:
    def __init__(self):self.st=defaultdict(dict);self.costs=defaultdict(set);self.count=Counter()
    def insert(self,M,b,e,expr):
        if high(M):
            print('INFLATION',b,e,'expr',repr(expr),'profile',Counter(M[0]),flush=True);raise Found
        if pure(M):return
        for N in split(M):
            if high(N):raise AssertionError('high in split')
            if pure(N):continue
            if any(i<=b and j<=e for i,j in self.costs[N]):continue
            self.st[b,e][N]=expr;self.costs[N].add((b,e))
    def states(self,b,e):
        return list(self.st[b,e].items())
    def tuples(self,n,b,e):
        if n==0:
            if b==e==0:yield ()
            return
        for i in range(b+1):
            for j in range(e+1):
                for M,x in self.states(i,j):
                    for tail in self.tuples(n-1,b-i,e-j):yield ((M,x,i,j),)+tail
    def run(self,B=8,E=2):
        self.insert(A,0,0,('v',))
        for b in range(B+1):
            for e in range(E+1):
                if b==e==0:continue
                for i in range(b+1):
                    for j in range(e+1):
                        k,l=b-i,e-j
                        if not (i+j and k+l) or (i,j)>(k,l):continue
                        for M,x in self.states(i,j):
                            for N,y in self.states(k,l):
                                if (i,j)==(k,l) and repr(M)>repr(N):continue
                                self.count[b,e,'fuse']+=1;self.insert(fuse(M,N),b,e,('f',x,y))
                if e:
                    for M,x in self.states(b,e-1):
                        self.count[b,e,'bridge']+=1;self.insert(bridge(M),b,e,('b',x))
                if b:
                    for n,t in [(2,0),(4,2)]:
                        if e<t:continue
                        for ts in self.tuples(n,b-1,e-t):
                            ms=tuple(z[0] for z in ts);xs=tuple(z[1] for z in ts)
                            if repr(ms)>repr(ms[::-1]):continue
                            self.count[b,e,'cycle'+str(n+1)]+=1
                            for M in cyc(ms):self.insert(M,b,e,('c',*xs))
                print('budget',b,e,'new',len(self.st[b,e]),'tests',{k:self.count[b,e,k] for k in ('fuse','bridge','cycle3','cycle5')},flush=True)
        print('NO INFLATION',B,E,flush=True)

if __name__=='__main__':
    try:DP().run(int(sys.argv[2]) if len(sys.argv)>2 else 8,int(sys.argv[1]) if len(sys.argv)>1 else 2)
    except Found:pass
