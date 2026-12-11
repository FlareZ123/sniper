#!/usr/bin/env python3
"""Exact weighted List-3 for a last maximum-height pivot, reset-width automaton.

Input heights distinct; endpoints inclusive. Weights (w0,w1,w2), zero forbids.
Reference sparse implementation of the analytic theorem; no external packages.
Run this file for deterministic brute comparisons and separation tests.
"""
from collections import defaultdict
from itertools import product
import random


def graph(h, e):
    n = len(h)
    assert len(set(h)) == n and all(i <= e[i] < n for i in range(n))
    g = [set() for _ in h]
    for i in range(n):
        for j in range(i+1, e[i]+1):
            if h[i] < h[j]:
                g[i].add(j); g[j].add(i)
    return g


def setup(h, e):
    g = graph(h, e); p = len(h)-1
    assert h[p] == max(h)
    X = g[p]; L = set(range(p)) - X
    Z = {v for v in L if not (g[v] & X)}
    K, sig, comp = [], {}, {}
    for x in sorted(X):
        if x in sig: continue
        sig[x] = 0; todo = [x]; k = []
        while todo:
            y = todo.pop(); k.append(y); comp[y] = len(K)
            for z in g[y] & X:
                if z not in sig:
                    sig[z] = 1-sig[y]; todo.append(z)
                elif sig[z] == sig[y]:
                    return None
        K.append(sorted(k))
    assert [v for k in K for v in k] == sorted(X)
    assert all(min(h[v] for v in a) > max(h[v] for v in b)
               for a,b in zip(K,K[1:]))
    H = [{u for u in g[v] & L if v in Z or u in Z} if v in L else set()
         for v in range(p)]
    F = [g[v] & (L-Z) if v in L-Z else set() for v in range(p)]
    last = [max([v]+list(H[v])) for v in range(p)]
    sides = [[-1,-1] for _ in K]; width = raw = 0
    for cut in range(p+1):
        if cut and cut-1 in X:
            v = cut-1; sides[comp[v]][sig[v]] = v
        alpha = max((min(a) for a in sides), default=-1)
        active = [v for v in range(cut) if last[v] >= cut]
        raw = max(raw, len(active))
        width = max(width, sum(v > alpha for v in active))
    return g,p,X,L,Z,K,sig,comp,H,F,last,width,raw


def add(a,b):
    """Max-score, sum weights on ties. None is additive zero."""
    if a is None: return b
    if b is None: return a
    if a[0] > b[0]: return a
    if b[0] > a[0]: return b
    return a[0], a[1]+b[1]


def m_add(A,B):
    C = A.copy()
    for k,x in B.items(): C[k] = add(C.get(k),x)
    return C


def m_mul(A,B):
    by = defaultdict(list)
    for (j,k),(s,w) in B.items(): by[j].append((k,s,w))
    C = {}
    for (i,j),(s,w) in A.items():
        for k,t,u in by.get(j,()):
            key = i,k; C[key] = add(C.get(key),(s+t,w*u))
    return C


def count_fixed(h,e,weights,data):
    """Pivot color 0; other colors 1,2. Does not charge pivot weight."""
    g,p,X,L,Z,K,sig,comp,H,F,last,width,raw = data
    q = len(K); singles = [i for i,k in enumerate(K) if len(k)==1]
    multi = [i for i,k in enumerate(K) if len(k)>1]
    maxK = {k[-1]:i for i,k in enumerate(K)}
    # Query preprocessing: (constant mixed) or (interval, touched nonsingleton sides).
    def descriptor(T):
        assert T
        S = defaultdict(set)
        for x in T: S[comp[x]].add(sig[x])
        if any(len(s)==2 for s in S.values()): return None
        a,b=min(S),max(S)
        assert set(S)==set(range(a,b+1))
        M=tuple((i,next(iter(S[i]))) for i in multi if a<=i<=b)
        assert len(M)<=4
        return a,b,M
    D = {v:descriptor(g[v]&X) for v in L-Z}
    DE = {(v,u):descriptor((g[v]|g[u])&X) for v in L-Z for u in F[v]}
    wK = [tuple(prod0(weights[x][1+(sig[x]^bit)] for x in k) for bit in (0,1)) for k in K]
    # State (l0,l1,r0,r1,previous nonsingleton bits,next bits,live nonpivot colors).
    # r's are guessed and verified, giving one complete summary path per word.
    init=[]
    for r0,r1 in product(singles+[q], repeat=2):
        if singles and (min(r0,r1)!=singles[0] or r0==r1): continue
        for fb in product((0,1), repeat=min(4,len(multi))):
            init.append((-1,-1,r0,r1,(),fb,()))
    states=[set(init)]; mats=[]; j=0
    for v in range(p):
        before=[i for i in multi if i<j][-4:]
        after=[i for i in multi if i>=j][:4]
        M0,M1={},{}; nxt=set()
        for st in states[-1]:
            l0,l1,r0,r1,pb,fb,live=st
            # The summary answers every bracketed query at this vertex.
            bits=dict(zip(before,pb)); bits.update(zip(after,fb))
            def query(desc):
                if desc is None: return {0,1}
                a,b,M=desc
                assert a<=j<=b+1
                out={t for t,(l,r) in enumerate(((l0,r0),(l1,r1))) if l>=a or r<=b}
                out.update(side^bits[i] for i,side in M)
                return out
            def emit(sel, st2, s, w):
                if not w: return
                nxt.add(st2); mat=M1 if sel else M0
                key=st,st2; mat[key]=add(mat.get(key),(s,w))
            if v in X:
                i=comp[v]; assert i==j
                if len(K[i])==1:
                    if (r0==i)==(r1==i): continue
                    bit=0 if r0==i else 1
                else:
                    bit=bits[i]
                t=1+(sig[v]^bit)
                live2=tuple((u,c) for u,c in live if c!=t and last[u]>v)
                if v not in maxK:
                    emit(0,(l0,l1,r0,r1,pb,fb,live2),0,1)
                elif len(K[i])==1:
                    for r in [a for a in singles if a>i]+[q]:
                        a,b=(r,r1) if bit==0 else (r0,r)
                        # Two colors cannot have the same finite next occurrence.
                        if a==b and a!=q: continue
                        emit(0,(i if bit==0 else l0,i if bit==1 else l1,a,b,pb,fb,live2),0,wK[i][bit])
                else:
                    extra=[(0,),(1,)] if sum(a>i for a in multi)>=4 else [()]
                    for z in extra:
                        emit(0,(l0,l1,r0,r1,(pb+(bit,))[-4:],fb[1:]+z,live2),0,wK[i][bit])
            else:
                if v in Z:
                    colors=(0,1,2); deg=outdeg=0
                else:
                    Q=query(D[v])
                    if not Q: continue # inconsistent guessed future; no accepting word
                    colors=(0,) if len(Q)==2 else (0,2-next(iter(Q)))
                    queries={u:query(DE[v,u]) for u in F[v]}
                    if any(not a for a in queries.values()): continue
                    relevant=[u for u in F[v] if len(queries[u])==1]
                    deg=len(relevant); outdeg=sum(u>v for u in relevant)
                for c in colors:
                    w=weights[v][c]
                    if not w: continue
                    if c and any(t==c and u in H[v] for u,t in live): continue
                    new=tuple((u,t) for u,t in live if last[u]>v)
                    if c and last[v]>v: new+=( (v,c), )
                    assert len(new)<=width
                    sel=int(c==0)
                    emit(sel,(l0,l1,r0,r1,pb,fb,new),sel*deg-outdeg,w)
        mats.append((M0,M1)); states.append(nxt)
        if v in maxK: j+=1
        if not nxt: return 0
    assert j==q
    final={st for st in states[-1] if st[2]==st[3]==q and not st[5] and not st[6]}
    if not final: return 0
    # Highest-selected-height independent-set grammar on all left anchor events.
    # X events have zero selected transitions and are never selected.
    table={}
    for a in range(p+1):
        table[a,a]={(st,st):(0,1) for st in states[a]}
        for b in range(a+1,p+1): table[a,b]=m_mul(table[a,b-1],mats[b-1][0])
    for v in sorted(L,key=lambda v:h[v]):
        new=table.copy()
        for a in range(v+1):
            A=m_mul(table[a,v],mats[v][1])
            if not A: continue
            for b in range(e[v]+1,p+1):
                new[a,b]=m_add(table[a,b],m_mul(A,table[v+1,b]))
        table=new
    answer=None
    for (a,b),value in table[0,p].items():
        if b in final: answer=add(answer,value) # initial layers only contain init
    assert answer is None or answer[0]<=0
    return answer[1] if answer is not None and answer[0]==0 else 0


def prod0(xs):
    r=1
    for x in xs: r*=x
    return r


def count(h,e,weights):
    data=setup(h,e)
    if data is None: return 0
    ans=0
    for c in range(3):
        if weights[-1][c]:
            order=[c]+[a for a in range(3) if a!=c]
            w=[tuple(row[a] for a in order) for row in weights]
            ans+=w[-1][0]*count_fixed(h,e,w,data)
    return ans


def brute(h,e,w):
    g=graph(h,e); n=len(h); col=[-1]*n
    order=sorted(range(n),key=lambda v:-len(g[v]))
    def go(i):
        if i==n: return 1
        v=order[i]; a=0
        for c in range(3):
            if w[v][c] and all(col[u]!=c for u in g[v]):
                col[v]=c; a+=w[v][c]*go(i+1); col[v]=-1
        return a
    return go(0)


def family(m,q):
    # X pairs then Z pairs, both in decreasing height bands. V is forced pivot.
    h=[]
    for i in range(m):
        b=10*(m-i); h.extend((b+6,b+7,b+2,b+3))
    h.extend(10*m+10+j for j in range(q)); h.append(10*m+10+q)
    p=len(h)-1
    e=[]
    for i in range(m): e.extend((p,p,p-1,p-1))
    e.extend(range(4*m,p+1))
    return h,e


def test():
    rng=random.Random(4920261211); comparisons=0; mixed=0; nonind=0
    for n in range(1,11):
        for _ in range(110):
            h=rng.sample(range(n-1),n-1)+[n-1]
            e=[rng.randrange(i,n) for i in range(n)]
            w=[tuple(rng.randrange(4) for _ in range(3)) for _ in h]
            a=count(h,e,w); b=brute(h,e,w)
            assert a==b,(h,e,w,a,b)
            d=setup(h,e)
            if d:
                g,p,X,L,Z,*_=d
                mixed+=bool(X and Z and L-Z)
                nonind+=any(g[v]&Z for v in Z)
            comparisons+=1
    for m in range(1,5):
        h,e=family(m,2); w=[(1,1,1)]*len(h); d=setup(h,e)
        assert d[-2:]==(2,2*m),d[-2:]
        a=count(h,e,w); expected=3*4**m
        assert a==expected,(m,a,expected)
        print('family',m,len(h),d[-2:],a,flush=True)
    print('PASS',comparisons,'weighted comparisons;',mixed,'mixed scope;',nonind,'nonindependent Z',flush=True)


if __name__=='__main__': test()
