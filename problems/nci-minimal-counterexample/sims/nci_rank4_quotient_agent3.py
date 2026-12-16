#!/usr/bin/env python3
"""Exact atom/minimal-coordinate quotient for two-layer one-zero lattices.
Run beside nci_multiplier_cut_agent3.py (standard library only).
"""
from collections import deque
from itertools import combinations
import random
from nci_multiplier_cut_agent3 import le, rowsort, coeff, columns, replay, inverse, all_closures, random_closure


def data(F):
    F=set(F); U=max(F,key=int.bit_count); P=F-{0,U}; c=coeff(F)
    if c[U] or any(not c[x] for x in P): return None
    B={x for x in P if not any(x!=y and le(x,y) for y in P)}; R=P-B
    V={x for x in R if not any(x!=y and le(y,x) for y in R)}; E=R-V
    if any(x!=y and le(x,y) for x in E for y in E): return None
    m=len(B); inc={x:{b for b in B if le(x,b)} for x in R}
    k={e:len(inc[e])-1 for e in E}; d={v:len(inc[v]) for v in V}
    w={v:1-d[v]+sum(k[e] for e in E if le(v,e)) for v in V}
    K=sum(k.values()); Kv={v:sum(k[e] for e in E if not le(v,e)) for v in V}; M={v:m-d[v] for v in V}
    assert K-sum(w.values())==m-1
    assert all(k[e]+k[f]<=m-1 for e,f in combinations(E,2))
    assert all(k[e]<=M[v] for v in V for e in E if not le(v,e))
    return U,B,V,E,inc,k,w,Kv,M


def quotient(F):
    U,B,V,E,inc,k,w,Kv,M=data(F); V=sorted(V); full=(1<<len(V))-1
    q=[0]; pred={0:None}; W={0:0}
    for mask in q:
        p=W[mask]
        for i,v in enumerate(V):
            positive=not(mask>>i&1); low=p if positive else p-w[v]
            if not -M[v]<=low<=Kv[v]: continue
            y=mask^(1<<i)
            if y not in pred:
                pred[y]=(mask,v,1 if positive else -1); W[y]=p+(w[v] if positive else -w[v]); q.append(y)
    if full not in pred: return set(q),None
    path=[]; x=full
    while x:
        x,v,sg=pred[x]; path.append((sg,v))
    return set(q),path[::-1]


def construct(F,path):
    F=set(F); U,B,V,E,inc,k,w,Kv,M=data(F); m=len(B); C=columns(F); c=coeff(F)
    idx={t:i for i,t in enumerate(rowsort(F-{0}))}; state=0; word=[]
    def present(s): return bool(state>>idx[s]&1)
    def t(): return sum(k[e] for e in E if present(e))-sum(w[v] for v in V if present(v))
    def move(sg,s):
        nonlocal state
        mask=C[s]; assert c[s] and state&mask==(0 if sg==1 else mask)
        state^=mask; word.append((sg,s))
        assert int(present(U))==sum(present(b) for b in B)-t()
    def prepare(sg,required):
        want=sg==-1; active={b for b in B if present(b)}
        if present(U)!=want:
            if want:
                f=min(B-active); move(1,f); active.add(f)
            else:
                f=min(active); move(-1,f); active.remove(f)
        assert len(active)>=len(required) if want else len(active)+len(required)<=m
        while True:
            bad=required-active if want else required&active
            if not bad: break
            x=min(bad)
            if want:
                y=min(active-required); move(-1,y); move(1,x); active.remove(y); active.add(x)
            else:
                y=min(B-active-required); move(1,y); move(-1,x); active.add(y); active.remove(x)
    def exchange(desired):
        current={e for e in E if present(e)}; rem=current-desired; add=desired-current
        while rem or add:
            p=t(); cand=[(-1,e) for e in rem if k[e]<=p]+[(1,e) for e in add if p+k[e]<=m-1]
            assert cand
            sg,e=min(cand)
            (rem if sg==-1 else add).remove(e); prepare(sg,inc[e]); move(sg,e)
    for sg,v in path:
        assert present(v)==(sg==-1)
        p=sum(w[a] for a in V if present(a))-(w[v] if sg==-1 else 0)
        assert -M[v]<=p<=Kv[v]
        desired=set(); z=0
        for e in sorted(E):
            if z>=max(0,p): break
            if not le(v,e): desired.add(e); z+=k[e]
        assert 0<=z-p<=M[v]
        if sg==-1: desired|={e for e in E if le(v,e)}
        exchange(desired); prepare(sg,inc[v]); move(sg,v)
    assert all(present(v) for v in V)
    exchange(E)
    assert t()==m-1
    if not present(U): move(1,min(B-{b for b in B if present(b)}))
    replay(F,word); return word


def full_vertex_reach(F,V):
    C=columns(F); c=coeff(F); moves=[C[s] for s in C if c[s]]; idx={t:i for i,t in enumerate(rowsort(F-{0}))}; V=sorted(V)
    q=[0]; seen={0}; proj=set()
    for x in q:
        proj.add(sum(1<<j for j,v in enumerate(V) if x>>idx[v]&1))
        for m in moves:
            if x&m not in (0,m):continue
            y=x^m
            if y not in seen:seen.add(y);q.append(y)
    return proj,len(seen)


def pg_example():
    P={1<<(i-1) for i in range(1,16)}
    lines={sum(1<<(p-1) for p in (a,b,a^b)) for a,b in combinations(range(1,16),2)}
    planes={sum(1<<(p-1) for p in range(1,16) if not ((p&f).bit_count()%2)) for f in range(1,16)}
    G={1<<i for i in range(15,28)}; edges={a|b for a,b in combinations(sorted(G),2)}-{(1<<15)|(1<<16)}
    F={0,(1<<28)-1}|P|lines|planes|G|edges
    assert len(lines)==35 and len(planes)==15 and len(edges)==77
    U,B,V,E,inc,k,w,Kv,M=data(F)
    assert all(w[p]==8 and Kv[p]==56 and M[p]==85 for p in P)
    assert all(w[g] in (-10,-11) and Kv[g]==70 for g in G)
    # First eight points add legally, ninth is impossible without changing processed vertices.
    assert sum(w[p] for p in sorted(P)[:8])==64>56
    remP=sorted(P); remG=sorted(G); p=0; order=[]
    while remP or remG:
        v=(remP.pop(0) if remP and (p<=0 or not remG) else remG.pop(0))
        assert -M[v]<=p<=Kv[v]; p+=w[v]; order.append((1,v))
    word=construct(F,order)
    print('PG(3,2) + K13 minus edge: order',len(F),'projected vertices',len(V),'middle rows',len(E),'max buffers',len(B),'balanced-order literal word',len(word))


def main():
    rng=random.Random(741628); n=states=0; maxlen=0; arbitrary=0; loops=0
    families=[F for k in range(1,5) for F in all_closures(k)]
    families += [random_closure(rng.randrange(5,8),rng) for _ in range(1200)]
    for F in families:
        if len(F)>17: continue
        d=data(F)
        if d is None:continue
        U,B,V,E,inc,k,w,Kv,M=d
        Q,path=quotient(F); R,nr=full_vertex_reach(F,V); assert Q==R
        n+=1;states+=nr
        arbitrary+=all(sum(max(0,w[a]) for a in V-{v})<=Kv[v] for v in V)
        if path is not None:
            word=construct(F,path);maxlen=max(maxlen,len(word))
            if path:
                loop=path[:1]+inverse(path[:1])+path
                construct(F,loop); loops+=1
    print('exact full versus quotient comparisons:',n,'full states',states,'arbitrary order criterion',arbitrary,'max word',maxlen,'negative-vertex loop replays',loops)
    pg_example()
if __name__=='__main__':main()
