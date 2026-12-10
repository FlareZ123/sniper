#!/usr/bin/env python3
"""Exact left-response transducer + right free-palette grammar (Agent 38).
Normalized grounded-L: i<j edge iff j<=end[i] and height[i]<height[j].
Weights are nonnegative integers; zero encodes a forbidden color.
The reference compiler below uses the independent-left factor automaton of A28.
"""
from collections import defaultdict
from functools import lru_cache
import random
import itertools
import argparse

def graph(h,e):
    n=len(h)
    assert len(set(h))==n and len(e)==n and all(i<=e[i]<n for i in range(n))
    g=[set() for _ in h]
    for i in range(n):
        for j in range(i+1,e[i]+1):
            if h[i]<h[j]:
                g[i].add(j);g[j].add(i)
    return g

def brute(h,e,w,fixed=None):
    g=graph(h,e);n=len(h)
    allowed=[[c for c in range(3) if w[i][c] and (fixed is None or i not in fixed or fixed[i]==c)] for i in range(n)]
    order=sorted(range(n),key=lambda i:(len(allowed[i]),-len(g[i]),i))
    a=[-1]*n
    def rec(k):
        if k==n:return 1
        i=order[k];total=0
        for c in allowed[i]:
            if all(a[j]!=c for j in g[i]):
                a[i]=c;total+=w[i][c]*rec(k+1);a[i]=-1
        return total
    return rec(0)

def split(h,e,g):
    p=max(range(len(h)),key=h.__getitem__)
    X=sorted(g[p]);L=[i for i in range(p) if i not in g[p]];R=list(range(p+1,len(h)))
    assert all(x<p<=e[x] for x in X) and all(e[u]<p for u in L)
    assert all(not (g[u]&set(R)) for u in L)
    if any(g[u]&set(L) for u in L):return None
    side={};comp={};K=[[]]
    for x in X:
        if x in side:continue
        i=len(K);K.append([x]);side[x]=0;comp[x]=i
        for y in K[i]:
            for z in g[y]&set(X):
                if z not in side:
                    side[z]=side[y]^1;comp[z]=i;K[i].append(z)
                elif side[z]==side[y]:return p,L,R,X,None,None,None
        K[i].sort()
    assert [comp[x] for x in X]==sorted(comp[x] for x in X)
    assert all(min(h[x] for x in K[i])>max(h[x] for x in K[i+1]) for i in range(1,len(K)-1))
    return p,L,R,X,K,side,comp

def left_factor(g,w,L,K,side,comp,c):
    """Layered deterministic weighted automaton on component orientations.
    The two other colors have local indices 0,1. A28 interval-factor summary."""
    colors=tuple(t for t in range(3) if t!=c)
    s=len(K)-1;by_end=[[] for _ in range(s+1)]
    const=1
    prev_non=[0]*(s+1);last=0
    for i in range(1,s+1):
        prev_non[i]=last
        if len(K[i])>1:last=i
    for u in L:
        ns={i:{side[x] for x in K[i] if x in g[u]} for i in range(1,s+1)}
        nonempty=[i for i in range(1,s+1) if ns[i]]
        if not nonempty:
            const*=sum(w[u]);continue
        a,b=nonempty[0],nonempty[-1]
        assert nonempty==list(range(a,b+1))
        assert all(all(x in g[u] for x in K[i]) for i in range(a+1,b))
        if any(len(ns[i])==2 for i in nonempty):
            const*=w[u][c];continue
        # Every nonsingleton neighbor must be an endpoint, seen on one side.
        N=[(i,next(iter(ns[i]))) for i in nonempty if len(K[i])>1]
        assert len(N)<=2 and all(i in (a,b) for i,_ in N)
        assert all(i==b or i==prev_non[b] for i,_ in N)
        by_end[b].append((u,a,N))
    cw=[None]+[[prod(w[x][colors[side[x]^bit]] for x in K[i]) for bit in (0,1)] for i in range(1,s+1)]
    @lru_cache(None)
    def advance(i,state,bit):
        l0,l1,lastbit=state
        wt=cw[i][bit]
        if len(K[i])==1:
            t=side[K[i][0]]^bit
            if t==0:l0=i
            else:l1=i
        for u,a,N in by_end[i]:
            forbidden=set()
            if l0>=a:forbidden.add(colors[0])
            if l1>=a:forbidden.add(colors[1])
            for j,bip in N:
                forbidden.add(colors[bip^(bit if j==i else lastbit)])
            wt*=sum(w[u][t] for t in range(3) if t not in forbidden)
        if len(K[i])>1:lastbit=bit
        return (l0,l1,lastbit),wt
    return colors,const,advance

def prod(vals):
    a=1
    for x in vals:a*=x
    return a

def left_response(h,e,g,w,p,L,R,X,K,side,comp,c):
    """Return weighted NFA on decreasing R-anchor color word.
    Layers are dictionaries keyed by (state,color), with destination weight maps.
    All prefix (L+X) weights are charged exactly once by the orientation automaton.
    Query edges charge right weights exactly once. Pivot not charged here."""
    colors,const,advance=left_factor(g,w,L,K,side,comp,c)
    s=len(K)-1
    # state (min0,min1,automaton_state); -1 is absent
    start=(-1,-1,(0,0,0));initial={start:const} if const else {}
    first_active={}
    activations=defaultdict(list)
    for x in X:activations[e[x]].append(x)
    for a in activations.values():a.sort()
    def indices(m):return tuple(comp[x] if x!=-1 else 0 for x in m)
    def frontier(m):return max(0,min(indices(m))-1)
    def recover(m,i):
        assert i in first_active and i>frontier(m)
        I=indices(m)
        for t in (0,1):
            if I[t]==i:return side[m[t]]^t
        assert min(I)<i<max(I),(I,i,m)
        return side[first_active[i]]^(0 if I[0]>I[1] else 1)
    def emit(rows,F,F1,old,newcomp=None,newbit=None):
        # rows maps left automaton states to weights.
        for j in range(F+1,F1+1):
            opts=(newbit,) if j==newcomp else ((recover(old,j),) if j in first_active else (0,1))
            nxt=defaultdict(int)
            for a,z in rows.items():
                for bit in opts:
                    a1,q=advance(j,a,bit)
                    if q:nxt[a1]+=z*q
            rows=nxt
        return rows
    def activation(st,x):
        m=st[:2];a=st[2];i=comp[x];F=frontier(m)
        if i<=F:return {st:1}
        opts=(recover(m,i),) if i in first_active else (0,1)
        out=defaultdict(int)
        for b in opts:
            t=side[x]^b;mm=list(m)
            if mm[t]==-1 or h[x]<h[mm[t]]:mm[t]=x
            mm=tuple(mm);F1=frontier(mm)
            assert F1>=F
            for a1,z in emit({a:1},F,F1,m,i,b).items():
                if z:out[(mm[0],mm[1],a1)]+=z
        return out
    def activate_relation(rel,x):
        # global first_active describes old event set, not any specific history.
        cache={};out={}
        for origin,states in rel.items():
            dest=defaultdict(int)
            for st,z in states.items():
                if st not in cache:cache[st]=activation(st,x)
                for st1,q in cache[st].items():
                    dest[st1]+=z*q
            if dest:out[origin]=dest
        first_active.setdefault(comp[x],x)
        return out
    layers=[];states=set(initial)
    for y in reversed(R):
        rel={st:{st:1} for st in states}
        for x in activations[y]:rel=activate_relation(rel,x)
        T={};nextstates=set()
        for origin,dests in rel.items():
            for st,z in dests.items():
                forbidden={colors[t] for t in (0,1) if st[t]!=-1 and h[st[t]]<h[y]}
                for k in range(3):
                    if k not in forbidden and w[y][k]:
                        T.setdefault((origin,k),defaultdict(int))[st]+=z*w[y][k]
                        nextstates.add(st)
        layers.append(T);states=nextstates
    rel={st:{st:1} for st in states}
    for x in activations[p]:rel=activate_relation(rel,x)
    terminal={}
    for origin,dests in rel.items():
        total=0
        for st,z in dests.items():
            m=st[:2];F=frontier(m)
            assert len(first_active)==s
            total+=z*sum(emit({st[2]:1},F,s,m).values())
        if total:terminal[origin]=total
    return initial,layers,terminal

def nfa_word(nfa,word):
    initial,layers,terminal=nfa
    assert len(layers)==len(word)
    states=initial
    for T,c in zip(layers,word):
        nxt=defaultdict(int)
        for a,z in states.items():
            for b,q in T.get((a,c),{}).items():nxt[b]+=z*q
        states=nxt
    return sum(z*terminal.get(a,0) for a,z in states.items())

def reversed_product(nfa,g,w,R,free):
    """Reverse response NFA and intersect with the nonfree forward-union automaton.
    No width bound is assumed by the code; the theorem uses the actual reachable width."""
    initial,layers,terminal=nfa
    other=tuple(t for t in range(3) if t!=free)
    start={(a,0,0):z for a,z in terminal.items() if z}
    states=set(start);layer_states=[states];matrices=[]
    for y,T in zip(R,reversed(layers)):
        rev={}
        for (a,c),dests in T.items():
            for b,z in dests.items():rev.setdefault((b,c),{})[a]=z
        masks={c:sum(1<<j for j in g[y] if j>y and w[j][c]) for c in other}
        mats=[{} for _ in range(3)];nxt=set()
        for a in states:
            st=a[0];forbid=a[1:]
            for c in range(3):
                if c==free:fnew=forbid
                else:
                    t=other.index(c)
                    if forbid[t]>>y&1:continue
                    fnew=tuple(((forbid[k]|masks[c]) if k==t else forbid[k]) & ~((1<<(y+1))-1) for k in (0,1))
                if c==free:fnew=tuple(x & ~((1<<(y+1))-1) for x in fnew)
                for b,z in rev.get((st,c),{}).items():
                    b1=(b,*fnew);nxt.add(b1)
                    mats[c].setdefault(a,defaultdict(int))[b1]+=z
        matrices.append(mats);states=nxt;layer_states.append(states)
    final={a:initial[a[0]] for a in states if a[0] in initial}
    return start,matrices,final,layer_states

def mat_add(A,B):
    C={a:dict(ds) for a,ds in A.items()}
    for a,ds in B.items():
        row=C.setdefault(a,{})
        for b,z in ds.items():row[b]=row.get(b,0)+z
    return C

def mat_mul(A,B):
    C={}
    for a,ds in A.items():
        row=defaultdict(int)
        for b,z in ds.items():
            for c,q in B.get(b,{}).items():row[c]+=z*q
        if row:C[a]=row
    return C

def grammar_count(h,g,w,R,free,product_nfa):
    initial,matrices,terminal,layers=product_nfa
    m=len(R);pos={v:i for i,v in enumerate(R)}
    eligible=[i for i,v in enumerate(R) if w[v][free]]
    order=sorted(eligible,key=lambda i:h[R[i]])
    last={i:max([i]+[pos[j] for j in g[R[i]] if j in pos and pos[j]>i and w[j][free]]) for i in eligible}
    nonfree=[mat_add(*[M[c] for c in range(3) if c!=free]) for M in matrices]
    @lru_cache(None)
    def base(a,b):
        if a==b:return {x:{x:1} for x in layers[a]}
        return mat_mul(base(a,b-1),nonfree[b-1])
    @lru_cache(None)
    def F(k,a,b):
        if a==b or k==0:return base(a,b)
        v=order[k-1]
        if not a<=v<b or last[v]>=b:return F(k-1,a,b)
        return mat_add(F(k-1,a,b),
                       mat_mul(mat_mul(F(k-1,a,v),matrices[v][free]),F(k-1,v+1,b)))
    M=F(len(order),0,m)
    return sum(z*q*terminal.get(b,0) for a,z in initial.items() for b,q in M.get(a,{}).items())

def solve(h,e,w,free=0,pivot_color=None,stats=None):
    if not h:return 1
    g=graph(h,e);sp=split(h,e,g)
    if sp is None:return None
    p,L,R,X,K,side,comp=sp
    if K is None:return 0
    total=0
    for c in range(3):
        if not w[p][c] or (pivot_color is not None and pivot_color!=c):continue
        nfa=left_response(h,e,g,w,p,L,R,X,K,side,comp,c)
        P=reversed_product(nfa,g,w,R,free)
        if stats is not None:
            stats.append((c,max(map(len,P[3])),sum(len(T) for T in nfa[1])))
        total+=w[p][c]*grammar_count(h,g,w,R,free,P)
    return total

def family(m,q=1):
    """f=0,d=1,e=2. X/A nested matching chains in opposite pivot sides."""
    names=[('H',i) for i in range(q)]+[('X',i) for i in range(m,0,-1)]+[('p',0)]+[('A',i) for i in range(m,0,-1)]+list(itertools.chain.from_iterable((('W',i),('T',i)) for i in range(1,m+1)))+[('B',i) for i in range(1,m+1)]
    ix={a:i for i,a in enumerate(names)}
    h=[];e=[];w=[]
    for typ,i in names:
        here=ix[typ,i]
        if typ=='H':h.append(-i);e.append(ix['X',1]);w.append([1,1,1])
        elif typ=='X':h.append(4*i);e.append(ix['W',i]);w.append([0,1,1])
        elif typ=='p':h.append(8*m+10);e.append(here);w.append([1,1,1])
        elif typ=='A':h.append(4*m+4*i+4);e.append(ix['B',i]);w.append([1,1,0])
        elif typ=='W':h.append(4*i+1);e.append(ix['T',i]);w.append([0,1,1])
        elif typ=='T':h.append(4*i+2);e.append(here);w.append([0,1,1])
        elif typ=='B':h.append(4*m+4*i+5);e.append(here);w.append([1,0,1])
    expected=set()
    def edge(a,b):expected.add(tuple(sorted((ix[a],ix[b]))))
    for i in range(1,m+1):
        edge(('p',0),('X',i));edge(('X',i),('W',i));edge(('W',i),('T',i));edge(('A',i),('B',i))
        for j in range(1,m+1):edge(('X',i),('A',j))
        for j in range(q):edge(('H',j),('X',i))
    g=graph(h,e)
    assert expected=={(i,j) for i in range(len(h)) for j in g[i] if i<j}
    return h,e,w,names

def test(seed=3804042,cases=600):
    rng=random.Random(seed);passed=0;words=0;nontrivial=0
    for k in range(cases):
        n=rng.randrange(1,11);h=list(range(n));rng.shuffle(h)
        e=[rng.randrange(i,n) for i in range(n)];g=graph(h,e)
        w=[[rng.randrange(4) for _ in range(3)] for i in range(n)]
        sp=split(h,e,g)
        if sp is None:continue
        p,L,R,X,K,side,comp=sp
        f=rng.randrange(3)
        exact=solve(h,e,w,f)
        assert exact==brute(h,e,w),(h,e,w,f,exact,brute(h,e,w))
        passed+=1
        if K is not None and L and X and R and any(g[i]&set(R) for i in R):nontrivial+=1
        if K is None or len(R)>4:continue
        c=rng.randrange(3)
        # Compare response word-by-word against direct brute force with R-R edges omitted.
        nfa=left_response(h,e,g,w,p,L,R,X,K,side,comp,c)
        colors=tuple(t for t in range(3) if t!=c)
        for rw in itertools.product(range(3),repeat=len(R)):
            fixed=dict(zip(reversed(R),rw));total=0
            for bits in itertools.product((0,1),repeat=len(K)-1):
                a={x:colors[side[x]^bits[comp[x]-1]] for x in X}
                if any(a[x]==fixed[y] for x in X for y in g[x] if y in fixed):continue
                total+=prod(w[x][a[x]] for x in X)*prod(sum(w[u][t] for t in range(3) if all(a[x]!=t for x in g[u]&set(X))) for u in L)
            total*=prod(w[y][fixed[y]] for y in R)
            assert nfa_word(nfa,rw)==total,(h,e,w,c,rw,nfa_word(nfa,rw),total)
            words+=1
    print("random weighted complete-count comparisons",passed,"nontrivial",nontrivial,"response-word comparisons",words,flush=True)
    for m in (1,2,3,4,5,8,12,16,24):
        q=1;h,e,w,names=family(m,q);stats=[]
        exact=solve(h,e,w,0,stats=stats)
        target=2**(q+1)*(1+3**m)+2**m-2
        assert exact==target,(m,exact,target)
        if m<=3:assert exact==brute(h,e,w)
        print("family",m,"n",len(h),"count",exact,"max product width",max(x[1] for x in stats),flush=True)
    print("ALL PASS",flush=True)

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--cases",type=int,default=600);ap.add_argument("--seed",type=int,default=3804042)
    a=ap.parse_args();test(a.seed,a.cases)
