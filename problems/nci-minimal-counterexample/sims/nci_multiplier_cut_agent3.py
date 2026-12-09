#!/usr/bin/env python3
"""Exact diagnostics for multiplier-upset cuts in finite NCI lattices.
No external dependencies. A row is a bit mask, ordered by subset.
The mathematical proof, not this finite diagnostic, establishes the theorem.
"""
from collections import deque
from itertools import combinations
import random


def le(a,b): return a & b == a

def rowsort(rows): return sorted(set(rows), key=lambda x:(x.bit_count(),x))

def coeff(rows):
    rows=rowsort(rows); assert rows[0]==0
    c={0:-1}
    for t in rows[1:]: c[t]=-sum(v for s,v in c.items() if le(s,t))
    return c

def expand(rows, state):
    a={}
    for t in rowsort(rows)[1:]:
        a[t]=int(t in state)-sum(v for s,v in a.items() if le(s,t))
    return a

def dependencies(rows):
    c=coeff(rows); V=rowsort(rows)[1:]; L=[s for s in V if c[s]]
    edges=[]
    for z in V:
        if c[z]: continue
        lam={}
        for s in reversed(L):
            v=int(le(s,z))-sum(w for t,w in lam.items() if le(s,t))
            if v: lam[s]=v
        assert sum(lam.values())==1
        for t in L:
            assert sum(v for s,v in lam.items() if le(t,s))==int(le(t,z))
        edges.extend((z,s) for s in lam)
    return c,edges

def components(rows, edges):
    V=rowsort(rows)[1:]; n=len(V); idx={v:i for i,v in enumerate(V)}
    reach=[sum(1<<j for j,t in enumerate(V) if le(s,t)) for s in V]
    for z,s in edges:
        reach[idx[z]] |= 1<<idx[s]
        reach[idx[s]] |= 1<<idx[z]
    for k in range(n):
        for i in range(n):
            if reach[i]>>k&1: reach[i]|=reach[k]
    C=[]; done=set()
    for i,s in enumerate(V):
        if s in done: continue
        P={t for j,t in enumerate(V) if reach[i]>>j&1 and reach[j]>>i&1}
        assert P and not(P&done); done|=P; C.append(P)
    return C

def cut(rows, edges):
    V=set(rows)-{0}; U=max(V,key=int.bit_count); C=components(rows,edges)
    T=next(P for P in C if U in P)
    if 2<=len(T)<len(V): return T
    if len(T)!=1 or len(C)<3: return None
    # maximal component below the unique sink
    for P in C:
        if P is T: continue
        W=T|P
        if all(t in W for s in W for t in V if le(s,t)):
            assert 2<=len(W)<len(V); return W
    raise AssertionError('missing maximal predecessor')

def compatible(rows,W,c=None):
    if c is None: c=coeff(rows)
    return all(not a or c[s] for s,a in expand(rows,W).items())

def valid_cut(rows,W,c=None):
    if c is None: c=coeff(rows)
    V=set(rows)-{0}
    if not 2<=len(W)<len(V): return False
    if any(t not in W for s in W for t in V if le(s,t)): return False
    if not compatible(rows,W,c): return False
    return all(compatible(rows,{t for t in W if le(s,t)},c)
               for s in V-W if c[s])

def all_upsets(rows):
    V=rowsort(rows)[1:]
    # Reverse topological construction: include s only if every strict upper is included.
    def go(i,W):
        if i<0:
            yield W; return
        s=V[i]
        yield from go(i-1,W)
        if all(t in W for t in V[i+1:] if le(s,t)):
            yield from go(i-1,W|{s})
    yield from go(len(V)-1,set())

def columns(rows):
    V=rowsort(rows)[1:]
    return {s:sum(1<<i for i,t in enumerate(V) if le(s,t)) for s in V}

def bfs(rows):
    C=columns(rows); c=coeff(rows); target=(1<<len(C))-1
    moves=[(s,m) for s,m in C.items() if c[s]]
    q=deque([0]); pred={0:None}
    while q:
        x=q.popleft()
        if x==target:
            out=[]
            while x:
                x0,s,sg=pred[x]; out.append((sg,s)); x=x0
            return out[::-1]
        for s,m in moves:
            y=x&m
            if y not in (0,m): continue
            z=x^m
            if z not in pred: pred[z]=(x,s,1 if y==0 else -1); q.append(z)
    return None

def inverse(w): return [(-sg,s) for sg,s in reversed(w)]

def replay(rows,w,target=None):
    C=columns(rows); c=coeff(rows); x=0
    for sg,s in w:
        assert c[s] and sg in (-1,1)
        m=C[s]; assert x&m==(0 if sg==1 else m)
        x^=m
    V=rowsort(rows)[1:]
    assert {t for i,t in enumerate(V) if x>>i&1} == (set(V) if target is None else target)

def join(rows,a,b):
    upper=[t for t in rows if le(a|b,t)]
    assert upper
    z=min(upper,key=int.bit_count)
    assert all(le(z,t) for t in upper)
    return z

def join_family(rows,W):
    minimal=[t for t in W if not any(s!=t and le(s,t) for s in W)]
    J={0}
    for s in minimal: J|={join(rows,t,s) for t in J}
    assert (J-{0})<=W
    return J

def lifted_word(rows,W):
    if not W: return []
    J=join_family(rows,W); c=coeff(rows)
    assert all(not v or c[t] for t,v in coeff(J).items() if t)
    w=bfs(J); assert w is not None
    replay(rows,w,W)
    return w

def cut_word(rows,W):
    V=set(rows)-{0}; U=max(V,key=int.bit_count); outside=V-W
    G=outside|{0,U}; g=bfs(G); assert g is not None
    helper={s:lifted_word(rows,{t for t in W if le(s,t)}) for sg,s in g if s!=U}
    word=[]
    for sg,s in g:
        if s==U: continue
        h=helper[s]
        word += [(1,s)]+inverse(h) if sg==1 else h+[(-1,s)]
    word+=lifted_word(rows,W)
    replay(rows,word); return word

def all_closures(k):
    U=(1<<k)-1; mandatory={0,U}|{1<<i for i in range(k)}
    optional=[i for i in range(U+1) if i not in mandatory]
    for bits in range(1<<len(optional)):
        F=mandatory|{s for j,s in enumerate(optional) if bits>>j&1}
        if all((s&t) in F for s,t in combinations(F,2)): yield F

def random_closure(k,rng):
    U=(1<<k)-1; F={0,U}|{1<<i for i in range(k)}
    for _ in range(rng.randrange(1,11)):
        s=rng.randrange(U+1); F|={s&t for t in F}
    return F

def loose_cycle(m):
    b=1<<(2*m); A=b-1; U=A|b
    single=[1<<i for i in range(2*m)]
    E=[(1<<i)|(1<<((i+1)%m))|(1<<(m+i)) for i in range(m)]
    G={0,*single,*E}
    F=G|{s|b for s in G}|{U}
    assert all((s&t) in F for s,t in combinations(F,2))
    c,e=dependencies(F); assert c[U]==0 and coeff(G|{A})[A]==1
    # Literal projected winner for G: clear all previously present incident edges before adding an atom.
    active=set(); w=[]
    for a in single:
        for t in E:
            if t in active and le(a,t): w.append((-1,t)); active.remove(t)
        w.append((1,a)); active|={t for t in E if le(a,t)}
    paired=[]
    for sg,s in w:
        assert c[s] and c[s|b]
        paired += [(1,s),(-1,s|b)] if sg==1 else [(1,s|b),(-1,s)]
    paired.append((1,b)); replay(F,paired)
    W={s for s in F if le(b,s)}; assert valid_cut(F,W,c)
    assert all(not (U^(1<<i)) in F for i in range(2*m+1))
    for a in single: assert any(le(a,t) and (t^a) not in F for t in E)
    assert cut(F,e) is not None
    return len(F),len(paired)

def main():
    families=upsets=cuts=words=0; maxlen=0
    for k in range(1,5):
        for F in all_closures(k):
            families+=1; c,e=dependencies(F); W0=cut(F,e); found=False
            for W in all_upsets(F):
                upsets+=1
                brute=valid_cut(F,W,c)
                pred=2<=len(W)<len(F)-1 and all((z in W)==(s in W) for z,s in e)
                assert brute==pred
                found|=brute
            assert found==(W0 is not None)
            if W0 is not None:
                cuts+=1; w=cut_word(F,W0); words+=1; maxlen=max(maxlen,len(w))
    print('exhaustive families, upsets, cut families, guard replays, max word:',families,upsets,cuts,words,maxlen)
    rng=random.Random(20261205); n=0; cutn=0; replayn=0
    for k in range(5,8):
        for _ in range(200):
            F=random_closure(k,rng); c,e=dependencies(F); W=cut(F,e); n+=1
            if W is not None:
                assert valid_cut(F,W,c); cutn+=1
                if len(F)<=19: cut_word(F,W); replayn+=1
    print('seeded larger families, detected cuts, guard replays:',n,cutn,replayn)
    print('loose-cycle witnesses (m, order, word length):',[(m,*loose_cycle(m)) for m in range(3,13)])

if __name__=='__main__': main()
